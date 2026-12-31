# Personal uBlock Origin Filters

This is a repo to track and publish my personal uBlock Origin filter configuration.  Primarily derived around making the forsaken dumpster fire that is YouTube more useful.

## Notable Filter Objectives
- No YouTube Shorts
- Legacy Style Thumbnail Grid layout (4+ per row)
- No "Mix", "Podcast", etc auto-generated playlists
- No "Station" automated multi-video "live" playlists
- Remove the overlay in-thumbnail buttons
- No miniplayer (only hides it, can still cause interactivity issues)
- No like/comment/share/Gemini button row over fullscreen videos
- No AI "Ask" or Transcript sections in the video description
- Did I mention no shorts?!
- Removes Auto-Dubbed videos from home, suggestions, etc
  - YT keeps changing the div class names for the auto-dub badges, trying to stay on top of it but they keep coming back.

### What it looks like...

The home page:
![The youtube homepage without all the dumb shorts and other annoying garbage](youtube-homepage-with-filters.png)

... The subscription page looks like that too, just with your subscriptions.

## Additionals

### Google

- Block the "sign in with Google" pop up.

Sign in with google still works, just less unnecessary modal overlays getting
in your way.

### Amazon

Fuck that Rufus garbage.  For real.  Doing my best to keep it out of the browser.

## Deploying (Windows / Firefox)

```
powershell -ExecutionPolicy Bypass -File deploy\update-firefox-win.ps1
```

Pushes `my_filter.txt` into uBO's "My filters" via a Firefox managed storage
manifest (per-user registry key, no admin needed), then restart Firefox. It
applies to every Firefox profile with uBO installed for the current Windows
user; Firefox can't scope this to a single profile. Rerun
after editing `my_filter.txt`. While deployed, uBO resets My filters to the
file's content on every launch, so dashboard edits won't stick. Remove with
`-Uninstall`.

## Original Credit

Originated as a copy paste of `gijsdev`'s repository: `https://github.com/gijsdev/ublock-hide-yt-shorts`

