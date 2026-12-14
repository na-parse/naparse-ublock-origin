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

## Original Credit

Originated as a copy paste of `gijsdev`'s repository: `https://github.com/gijsdev/ublock-hide-yt-shorts`

