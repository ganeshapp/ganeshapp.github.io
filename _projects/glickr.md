---
title: "Glickr"
date: 2026-08-19
excerpt_text: "How the photos and videos on my phone end up in the albums on this website."
teaser: /assets/images/projects/glickr-library.webp
teaser_y: 12
permalink: /projects/glickr/
source_url: https://github.com/ganeshapp/glickr
download_url: https://github.com/ganeshapp/glickr/releases/latest
---

If you go through my [climbing album](/albums/climbing/), you'll find a photograph of a public climbing wall under a bridge in Shanghai. In the [next photograph](/assets/albums/climbing/0030.jpg) you can see the entire wall. What impressed me the most was the foot of crash mat they had put all along the length of it.

I doubt I'd ever go looking for a photograph of a crash mat on my phone. But if I were showing you the wall, that would be the very next thing I'd point out.

Which is pretty much why I like making albums.

## When is an album finished?

I started climbing in Mysore in 2008. The Ultimate Frisbee gang introduced me to the boulders in Turahalli. Since then I've climbed in all sorts of places. All of these photographs belong in the same album. And the next time I go climbing, I might want to add one more.

With Glickr I can open that album on my Android phone and tap the photos and videos in the order I want you to see them. On my Mac or Linux machine I can drop the files straight into the album. I can change the cover, add a caption to a photograph or write a little about the album itself.

![Glickr showing the albums on this website](/assets/images/projects/glickr-library.webp) ![The Climbing album in Glickr with its introduction, photos and videos](/assets/images/projects/glickr-climbing.webp)
{: .project-shots}

For instance, the story of spending seven days island hopping in Pulau Seribu with a tent, a sleeping bag, a camping stove and fishing rods goes at the top of my [kayaking album](/albums/kayaking/). The bit about the crash mat belongs under exactly one photograph.

## Where are the photographs?

In the same GitHub repository as this blog. The [wall in Shanghai](/assets/albums/climbing/0029.jpg) is a JPEG in a folder called `climbing`. The captions are in a small file alongside it. Jekyll turns that folder into the album you see here.

Glickr makes smaller copies for the web and strips out the location metadata. The originals stay with me. If I select thirty photographs, Glickr publishes them together in one commit. If the connection drops halfway through, it can pick up where it left off.

I built [JekyllPress](/projects/jekyllpress/) so I could write on my own website from my phone. Glickr is what I use when I have thirty photographs and two sentences.
