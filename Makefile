.PHONY: generate clean

# The semantic OpenAPI spec is exposed by bmlt-server when the `semantic`
# l5-swagger documentation is configured. To bootstrap locally before that
# endpoint exists, drop a spec at ./openapi.json and `make generate` will
# use it (the curl step only runs if openapi.json is missing).
openapi.json:
	curl http://localhost:8000/main_server/api/v1/openapi-semantic.json > openapi.json

generate: openapi.json
	rm -rf src/resources/npm/api-client
	docker run --rm -v "$(shell pwd):/local" -w /local openapitools/openapi-generator-cli generate \
	    -i openapi.json \
	    -g typescript-fetch \
	    -t /local/templates \
	    -p npmName=bmlt-server-semantic-client \
	    -p npmVersion=1.0.0 \
	    -p supportsES6=true \
	    --git-repo-id=bmlt-server-semantic-typescript-client \
	    --git-user-id=bmlt-enabled \
	    -o .
	@# Patch runtime.ts so query params don't produce a double-`?` when the
	@# operation path already contains one (the semantic API keys each
	@# `switcher` operation by a path that embeds `?switcher=...`).
	@sed -i.bak "s|url += '?' + this.configuration.queryParamsStringify|url += (context.path.indexOf('?') >= 0 ? '\\&' : '?') + this.configuration.queryParamsStringify|" src/runtime.ts
	@rm -f src/runtime.ts.bak
	@grep -q "context.path.indexOf" src/runtime.ts || (echo "ERROR: runtime.ts sed patch did not match — openapi-generator template may have changed" && exit 1)
	@echo "runtime.ts patched for embedded query strings."

clean:
	rm -f openapi.json
	rm -rf src
