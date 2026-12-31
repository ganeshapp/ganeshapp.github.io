---
title: "Glickr"
date: 2026-08-19
excerpt_text: "A photo and video album manager for GitHub Pages on Android, macOS and Linux."
teaser: /assets/images/projects/glickr-library.webp
teaser_y: 12
permalink: /projects/glickr/
source_url: https://github.com/ganeshapp/glickr
download_url: https://github.com/ganeshapp/glickr/releases/latest
---

On Flickr or Google Photos, publishing an album takes a few minutes. The photos and videos are already on the phone. All that's left is to pick the ones worth sharing, add captions and send a link.

I like hosting [my albums on GitHub Pages](/albums/) for the same reasons I keep my blog there. The albums live on my domain, fit the design of the website and can move with it.

## Why the photographs rarely make it onto the website

Publishing those same thirty photographs on a personal website can take an evening.

First there's the media itself. Phone cameras produce files large enough to eat into the site's storage allowance very quickly. A video that plays perfectly on the phone may need converting before it'll play in a browser.

The best picture of a trip might be the last one taken. On a site that sorts by filename, putting it first means renaming files and making sure the captions still match. Adding a few pictures a week later means working out where the last batch ended.

And that's before uploading anything. If the connection drops halfway through, somebody has to work out which files made it, what's still missing and what a visitor can see in the meantime. It's much easier to send a Google Photos link and leave the website for another day.

I built **Glickr** for Android, macOS and Linux to take care of that work. I wanted to spend my time deciding which pictures to include, in what order and what to say about them.

## Starting with the albums already online

A photo picker was the obvious choice for the first screen. But on the third day of a trip, the most useful thing to see is where yesterday's album ended. The camera roll has no way of telling which of those photographs are already on the website.

![Glickr showing the albums on this website](/assets/images/projects/glickr-library.webp) ![The Climbing album in Glickr with its introduction, photos and videos](/assets/images/projects/glickr-climbing.webp)
{: .project-shots}

So Glickr opens on the albums in the public GitHub repository. It shows locally saved copies first, even without a connection. Publishing a blog post changes the version of the entire website. Glickr recognises a picture by its contents, so changing a paragraph on the blog doesn't trigger a fresh download of all the thumbnails.

## Keeping photos, videos and captions together

A photograph of someone about to jump into a lake, a video of the jump and a photograph of them coming out belong together, in that order. A gallery that groups all the videos at the end loses the sequence.

On Android, Glickr numbers each item as it's selected. The three files become `0001.jpg`, `0002.mp4` and `0003.jpg`. A site that simply sorts files alphabetically now shows the sequence correctly. The compromise is that the order needs to be decided during selection. There's no manual rearranging afterwards.

On a computer the selection often already exists in a folder. The Mac and Linux apps accept photos and videos dragged together onto an album, with a chance to review them before uploading.

The first photograph doubles as the cover. Picking another one swaps the two photographs along with their captions. A separate cover file would mean storing the same picture twice and then having to hide one copy from the gallery.

## How much space an album takes

The [climbing album](/albums/climbing/) on this site has 42 photographs and two short videos. The photographs together take up about 9.7 MB. **The two videos alone take up another 11.7 MB.**

The [published site has to fit in 1 GB](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits). So I wanted control over the quality of the copies going online. The same quality setting that makes sense for fifty holiday snaps may be a poor choice for a portfolio of landscape photographs.

Glickr prepares JPEGs and MP4s on the device at the chosen quality. Even a folder full of photos and phone videos can go straight into the app. On a Mac it uses Apple's video encoder. On Ubuntu the installer brings in FFmpeg. There's no separate video conversion step and the originals stay untouched.

The storage meter estimates the size of the current files. Removing a picture makes room on the next build of the site, but earlier copies can remain in the public Git history. That's also why Glickr removes the camera's location data before the first upload.

## Thirty files, one update

The simplest way to upload thirty photographs to GitHub would give the site thirty separate updates to build. A connection dropping after the nineteenth could leave half an album online.

I used GitHub's Git Data API to separate **transferring the files** from **publishing the album**. Glickr remembers each successful transfer. When the app reopens, it can resume without sending those nineteen photographs again. One commit puts the finished batch on the site. Until then visitors see the previous album.

Correcting ten captions shouldn't require uploading ten photographs again. Captions can be written while swiping through the album, with each photograph in view. Glickr keeps unfinished edits even after the app closes. Saving them together changes one small text file.

## A gallery that belongs to the website

I wanted to be able to redesign the gallery once and have every old album pick up the change. So each album is simply a folder of media, a file of captions and an optional introduction. The website decides how to display them.

That involves some one-time work. On this site a [Jekyll plugin](https://github.com/ganeshapp/ganeshapp.github.io/blob/main/_plugins/albums.rb) reads the folders and an [album layout](https://github.com/ganeshapp/ganeshapp.github.io/blob/main/_layouts/album.html) turns them into [pages like this one](/albums/kayaking/). Another site needs the same arrangement or its equivalent. After that, adding a new album requires no changes to the website code.

## Why Glickr?

I took the G from **GitHub** and replaced the F in **Flickr**. That was the whole idea behind the app. Publishing an album on GitHub Pages should be as easy as putting one on Flickr.
