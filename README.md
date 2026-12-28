# Media Web Framework

This repository holds the framework used to generate HTML documents and
slideshows for a hierarchy of media files. The media are not contained in this
repository, only the Bash scripts, CSS, YAML, JavaScript, and example generated HTML.

Type 'make' to generate the readme's once the media files are in place.

<img alt="Emily_Maya_Rug_PG" src="https://github.com/user-attachments/assets/d7e4da1f-859e-4347-a36d-9dd04e4a26c6" />

## Setup and Usage

Clone this repository or download the latest release and extract the compressed tar archive.

Easily update with future enhancements by cloning the repository:

```bash
git clone https://github.com/missyrestless/MediaWebFramework
cd MediaWebFramework

# Future enhancements and bug fixes can be updated with:
git pull
make
```

Once the framework has been installed, add media files, install Marp, and generate markdown/slideshows.

- Add audio, video, and images to subfolders in the `Music`, `Videos`, and `Pictures` folders. For example:
  - Add video/mp4 media to `Videos/Model_Name_1/` and `Videos/Model_Name_2/` 
  - Add audio/mp4 and audio/mp3 media to `Music/Artist_Name_1/` and `Music/Artist_Name_2/` 
  - Add image/jpg media to `Pictures/Model_Name_1/` and `Pictures/Model_Name_2/` 
- Install [Marp CLI](https://marp.app/)
  - If you have `npm` or `Homebrew` installed the you can execute the provided [Scripts/install-marp](Scripts/install-marp) script
- Execute `make`
- Install and configure the [Markdown viewer extension](https://chromewebstore.google.com/detail/ckkdlimhmcjmikdlpkmbgfkaikojcbjk)
  - Allow access to file URLs
- Open [MEDIA.md](MEDIA.md) with a file URL in your browser

### Supported filename extensions

The supported file types and filename extensions:

- Audio  (`.mp3`, `.mp4`, `.wav`)
- Video  (`.mp4`)
- Images (`.gif`, `.jpg`, `.png`)

** [Note:] ** Video files with an `m4v` filename suffix can be renamed to `mp4` when included in this framework.

### Makefile targets

The standard Unix `make` facility is used to perform actions. Supported Makefile targets:

|  Command  |  Description  |
| --------- | ------------- |
| `make` | Generate markdown and html from media files        |
| `make archive` | Create a zip archive of the media folders  |
| `make sync` | Synchronize media folders with remote storage |
| `make thumbs` | Generate thumbnails for all videos          |
| `make ai` | Delete media files, copy AI media, generate markdown and html |
| `make real` | Delete media files, copy real media, generate markdown and html |
| `make marp` | Install Marp CLI |
| `make mv`   | Move downloaded media from Downloads folder and into model/artist folders |
| `make sum`  | Identify duplicate media files |
| `make release` | Generate a Github release from the current repository main branch |
| `make help` | Display help on supported Makefile targets |

## Implementation Details

### Auto play Marp slideshows

The default Marp slideshow does not auto play, manual clicks are required to move to the
next or previous slide. To add auto play to a Marp slideshow, a `<script>` is embedded
in the generated HTML. The script details can be found in [Enhancements.md](Enhancements.md).

### Individual slide duration of video slideshows

Slideshows of multiple videos are generated. Each slide in these video slideshows is configured
with its own custom duration. The `ffprobe` utility is used to determine the length of the video
and the slide duration set to that length if longer than 30 seconds. The JavaScript used
to configure video slide duration can be found in [Enhancements.md](Enhancements.md).

### Overlapping audio in video slideshows

In Marp HTML decks, all slides live in the same document, so embedded `<video>` tags
don't automatically pause or mute when you move to another slide — meaning autoplay
videos (or clips you started earlier) can overlap and keep playing audio in the background.

In order to avoid overlapping audio in video slideshows, a `<script>` is embedded in the
HTML to pause off-slide videos on navigation. When the hash/slide changes, videos outside
the currently visible slide are paused. The script details are in [Enhancements.md](Enhancements.md).

## Generated HTML and Slideshows

After following the setup procedure described above and running `make`,
HTML documents and slideshows will be generated using the media files
located in the `Audiobooks`, `Movies`, `Music`, `TV`, `Videos`, and `Pictures`
folders. The resulting file and folder structure will be suitable for local
access via `file:///` URLs or ready for upload to a website.

After loading media files and running `make`, the generated HTML/Slideshow
output from the Media Web Framework can be accessed at [MEDIA.md](MEDIA.md).

Content in the subfolders can be accessed at:

- [AI Generated Images in AI/Pictures/MEDIA.md](AI/Pictures/MEDIA.md)
- [AI Generated Videos in AI/Videos/MEDIA.md](AI/Videos/MEDIA.md)
- [AI Generated Music in AI/Music/MEDIA.md](AI/Music/MEDIA.md)
- [Images in Pictures/MEDIA.md](Pictures/MEDIA.md)
- [Videos in Videos/MEDIA.md](Videos/MEDIA.md)
- [Music in Music/MEDIA.md](Music/MEDIA.md)
- [Audiobooks in Audiobooks/MEDIA.md](Audiobooks/MEDIA.md)
- [Keynote presentations in Keynote/MEDIA.md](Keynote/MEDIA.md)
- [Movies in Movies/MEDIA.md](Movies/MEDIA.md)
- [TV in TV/MEDIA.md](TV/MEDIA.md)
