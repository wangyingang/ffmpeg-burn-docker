.PHONY: test install uninstall

test:
	bash -n bin/ffmpeg-smart

install: test
	mkdir -p ~/bin
	cp bin/ffmpeg-smart ~/bin/ffmpeg-smart
	chmod +x ~/bin/ffmpeg-smart
	@echo "installed: ~/bin/ffmpeg-smart"

uninstall:
	rm -f ~/bin/ffmpeg-smart
	@echo "removed: ~/bin/ffmpeg-smart"
