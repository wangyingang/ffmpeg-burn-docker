.PHONY: test check-docs check-docker ci install uninstall

test:
	bash -n scripts/ffmpeg-burn-docker

check-docs:
	scripts/check-markdown-links

check-docker:
	scripts/check-docker-health

ci: test check-docs check-docker

install: test
	cp scripts/ffmpeg-burn-docker ~/.local/bin/ffmpeg-burn-docker
	chmod +x ~/.local/bin/ffmpeg-burn-docker
	@echo "installed: ~/.local/bin/ffmpeg-burn-docker"

uninstall:
	rm -f ~/.local/bin/ffmpeg-burn-docker
	@echo "removed: ~/.local/bin/ffmpeg-burn-docker"
