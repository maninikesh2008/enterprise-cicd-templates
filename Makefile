.RECIPEPREFIX := >
.PHONY: test lint validate deploy rollback cleanup

test:
>@echo "Run template smoke checks"

lint:
>@echo "Lint workflow YAML and Jenkinsfile syntax"

validate:
>act pull_request -W .github/workflows/ci.yml

deploy:
>@echo "Templates are consumed by downstream repositories"

rollback:
>@echo "Rollback by pinning previous template commit in consumer repositories"

cleanup:
>@echo "No runtime resources to clean"
