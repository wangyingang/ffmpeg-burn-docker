.PHONY: test check-docs check-docker ci install uninstall

test:
	bash -n scripts/ffmpeg-burn-docker

check-docs:
	scripts/check-markdown-links

check-docker:
	scripts/check-docker-health

ci: test check-docs check-docker

install: test
	mkdir -p ~/bin
	cp scripts/ffmpeg-burn-docker ~/bin/ffmpeg-burn-docker
	chmod +x ~/bin/ffmpeg-burn-docker
	@echo "installed: ~/bin/ffmpeg-burn-docker"

uninstall:
	rm -f ~/bin/ffmpeg-burn-docker
	@echo "removed: ~/bin/ffmpeg-burn-docker"
