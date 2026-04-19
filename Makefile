.PHONY: release

release:
	@tag="v$$(date +%y).$$((10#$$(date +%m))).$$((10#$$(date +%d)))"; \
	[ "$$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "not on main"; exit 1; }; \
	[ -z "$$(git status --porcelain)" ] || { echo "working tree dirty"; exit 1; }; \
	[ -z "$$(git tag --list "$$tag")" ] || { echo "$$tag already exists"; exit 1; }; \
	git tag -a "$$tag" -m "$${tag#v}"; \
	git push --follow-tags origin main; \
	echo "released $$tag"
