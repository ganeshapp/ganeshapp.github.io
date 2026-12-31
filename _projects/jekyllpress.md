---
title: "JekyllPress"
date: 2026-01-11
excerpt_text: "I wanted to write a post on my phone and have it turn up on my Jekyll blog, photos and all."
teaser: /assets/images/projects/jekyllpress-preview.webp
permalink: /projects/jekyllpress/
source_url: https://github.com/ganeshapp/JekyllPress
download_url: https://github.com/ganeshapp/JekyllPress/releases/latest
---

I wrote [the post introducing JekyllPress](/blog/jekyell-press/) on my phone using JekyllPress. I figured if I had to open my laptop to finish that post, there was very little point in making the app.

I quite like having my own little corner of the internet. My blog is a bunch of Markdown files and images in a GitHub repository. Jekyll converts them into this website. If I decide to move the blog tomorrow, I already have all my stuff.

This arrangement works very well till I want to write two paragraphs and add a photograph from my phone.

## How much work is one photograph?

The photograph is on the phone. So is the text. I still have to resize the photo, give it a name, upload it to the right folder and type the path to it in the post. And if I want to see how the photo looks between those two paragraphs, I need a preview.

With JekyllPress I put the cursor between the paragraphs and pick the photo. I can see how it looks there even if I'm offline. The app takes care of the resizing, removes the location information and puts the link in the Markdown. If I paste a YouTube Short, I get a vertical player.

![A sample kayaking post with a photo inserted in the JekyllPress editor](/assets/images/projects/jekyllpress-write.webp) ![The same draft in Preview with the kayaking photo in place](/assets/images/projects/jekyllpress-preview.webp)
{: .project-shots}

## Where does the post go?

Exactly where I'd have put it if I'd written it on my laptop. I tell JekyllPress which GitHub repository I use and where the posts and images go. It uses GitHub's API, so I don't need to download the entire history of my blog to my phone to add one file.

I can leave a draft on the phone, save it to Jekyll's drafts folder, or queue it for publishing when I get connectivity.

Once GitHub has the post, there's still the small matter of Jekyll building the site. With access to the GitHub Pages deployment status, I can follow the post from **Saved** to **Building** to **Live**, and open the build log if something goes wrong.

And of course, the best proofreading happens immediately after publishing. I can search for the post, fix the typo and publish it again. The filename and the custom fields in the post stay put.

JekyllPress runs on Android, macOS and Linux.
