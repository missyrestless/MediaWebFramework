all: clean
	AI/Scripts/Videos/updthumbs
	AI/Scripts/Videos/mkslides
	AI/Scripts/Pictures/mkslides
	AI/Scripts/mkmarkdown
	Scripts/Movies/updthumbs
	Scripts/Movies/mkslides
	Scripts/TV/updthumbs
	Scripts/TV/mkslides
	Scripts/Videos/updthumbs
	Scripts/Videos/mkslides
	Scripts/Pictures/mkslides
	Scripts/JP_Erotica/mkslides
	Scripts/KindGirls/mkslides
	Scripts/Wallhaven/mkslides
	Scripts/Femjoy/Videos/updthumbs
	Scripts/Femjoy/Videos/mkslides
	Scripts/X-Art/Pictures/mkslides
	Scripts/X-Art/Videos/updthumbs
	Scripts/X-Art/Videos/mkslides
	Scripts/mkmarkdown

ai:
	Scripts/SetupAI

real:
	Scripts/SetupReal

setup:
	Scripts/Setup

archive zip:
	Scripts/mkarchive

clean:
	Scripts/clean

clobber: clean
	Scripts/clobber

marp:
	Scripts/install-marp

mv:
	AI/Scripts/mvem

release:
	Scripts/mkrelease

sum:
	AI/Scripts/sumem

sync:
	AI/Scripts/SyncMedia
	Scripts/SyncMedia

thumbs:
	Scripts/Videos/mkthumbs

help:
	@echo ""
	@echo "make         - Generate markdown and html from media files"
	@echo "make marp    - Install Marp CLI"
	@echo "make sync    - Synchronize media folders with remote storage"
	@echo "make thumbs  - Generate thumbnails for all videos"
	@echo "make zip     - Create a zip archive of the media folders"
	@echo "make ai      - Delete media files, copy AI media, generate markdown and html"
	@echo "make real    - Delete media files, copy real media, generate markdown and html"
	@echo "make setup   - Delete media folders, symlink media folders"
	@echo "make mv      - Move downloaded media from Downloads folder and into model/artist folders"
	@echo "make sum     - Identify duplicate media files"
	@echo "make release - Generate a Github release from the current repository main branch"
	@echo "make help    - Display help on supported Makefile targets"

.PHONY : all ai real marp archive clean release sync thumbs zip
