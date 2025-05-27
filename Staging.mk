workers ?= 1
env ?= .env

install: use
	cd py/agentic_flow && poetry install

use:
	cd py/agentic_flow && poetry env use 3.10

run:
	cd py/agentic_flow && poetry run uvicorn \
		--factory studio.main:create_app \
		--host 0.0.0.0 \
		--port 7860 \
		$(if $(filter-out 1,$(workers)),, --reload) \
		--env-file $(env) \
		--loop asyncio \
		$(if $(workers),--workers $(workers),)

install-langflow-frontend:
	cd src/frontend && npm install > /dev/null 2>&1

build-langflow-frontend:
	@echo '==== Starting frontend build ===='
	@echo 'Current directory: $$(pwd)'
	@echo 'Checking if src/frontend exists...'
	@ls -la src/frontend || true
	@echo 'Building frontend static files...'
	@cd src/frontend && CI='' npm run build 2>&1 || { echo "\nBuild failed! Error output above ☝️"; exit 1; }
	@echo 'Clearing destination directory...'
	$(call CLEAR_DIRS,src/backend/base/langflow/frontend)
	@echo 'Copying build files...'
	@cp -r src/frontend/build/. src/backend/base/langflow/frontend
	@echo '==== Frontend build complete ===='

run-langflow-frontend:
	cd src/frontend && npm start $(if $(FRONTEND_START_FLAGS),-- $(FRONTEND_START_FLAGS))
