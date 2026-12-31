---
title: "JekyllPress"
date: 2026-01-11
excerpt_text: "A publishing app for Jekyll blogs on GitHub Pages. Write on Android, macOS or Linux and let JekyllPress handle the files, media and commits."
teaser: /assets/images/projects/jekyllpress-preview.webp
permalink: /projects/jekyllpress/
source_url: https://github.com/ganeshapp/JekyllPress
download_url: https://github.com/ganeshapp/JekyllPress/releases/latest
---

A blog post might be written once, edited twice and read a thousand times. All thousand readers can be served the same HTML file. Jekyll builds that file from plain text when the author publishes a post. [GitHub Pages](https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/about-github-pages-and-jekyll) will host a public blog for free, even on a custom domain.

That's why I think static websites are the future of personal blogging. The author owns the files and there's no server or database to maintain.

## Why it's still easier to blog on WordPress

On WordPress, Blogspot or Bear Blog a writer starts with a blank page and finishes with a link to share. Everything in between happens in the same place.

With GitHub Pages, even after somebody has set up the site, the writer is still doing several jobs.

- **Writing on a phone.** WordPress has a visual editor. In a Markdown file a photograph between two paragraphs is a filename surrounded by brackets. Even typing those brackets on a phone is a pain. GitHub's mobile app treats a blog post much like any other file in a software project.
- **Adding media.** A picture can look fine in a local preview in VS Code and still be missing from the published post. It has to be resized, copied into the site, linked using the right address and uploaded along with the text. A video may need converting before a browser can play it. Then there's the HTML for the player.
- **Publishing an edit.** Correcting a typo from a new computer can start with downloading years of files and Git history. Then come commits, pushes and occasionally a merge. And a successful push still doesn't mean the page is live.

I built **JekyllPress** to give a Jekyll blog the same **New Post** and **Publish** buttons I'd expect on a blogging service. The whole job, including adding the photographs, should be possible from a phone.

## Adapting the editor to the blog

JekyllPress runs on Android, macOS and Linux. After signing in with GitHub, the author selects the repository containing the blog. Some sites keep posts in `_posts`. Others use `docs/_posts`. A blog might use a custom domain and a separate collection for book reviews. **Configure Your Blog** lets JekyllPress follow those conventions.

Jekyll expects a filename like `2026-01-11-my-first-post.md` and a block of settings above the article. The title and date are enough to generate both. When editing an old post, JekyllPress leaves its filename and custom settings intact. Correcting a typo shouldn't break a link.

## What deserves a button in a Markdown editor

![A sample kayaking post with a photo inserted in the JekyllPress editor](/assets/images/projects/jekyllpress-write.webp) ![The same draft in Preview with the kayaking photo in place](/assets/images/projects/jekyllpress-preview.webp)
{: .project-shots}

A full visual editor would have to understand everything a Jekyll author might already have in a post, including bits of HTML and custom formatting. I kept the Markdown file editable directly. A couple of hashes make a heading. There’s very little to be gained by hiding that. The trade-off is switching from **Write** to **Preview** to see the formatted article.

The line that puts the kayaks between the paragraphs is `![Two kayaks](/images/kayak.jpg)`. That's where a button earns its place. The photo button opens the camera or gallery on a phone and a file picker on a computer. JekyllPress names the file, uploads it to the blog's media folder and inserts the link at the cursor. Preview uses the local copy, so the picture appears before the upload finishes.

## One photograph can outweigh years of writing

When I checked, the Markdown for all 37 posts on this blog came to about 68 KB. **One 5 MB photo takes up over 70 times as much space as all that writing.** A phone can produce a 300 MB video in thirty seconds. GitHub [blocks files over 100 MiB](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github) and the [whole published site has to fit in 1 GB](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits).

JekyllPress makes a web copy on the device, leaving the original alone. Photos become JPEGs up to 1,600 pixels on the longer side. On Android and macOS the video button compresses clips to MP4 and adds the player. Both processes remove the location recorded by the camera.

I capped video at 25 MB after compression to keep memory use manageable during uploads. For longer clips, the YouTube button turns a link into a player on all three platforms. It gives Shorts a vertical player and lets the author adjust the shape, caption and starting time.

## A small copy of a large blog

That same difference in size is why I chose GitHub's REST API. JekyllPress downloads the posts and drafts without having to copy the entire media library or Git history onto the phone. Subsequent refreshes fetch the changed posts. Even offline, the author can search, write and queue a post for publication.

The compromise is that the app can't merge simultaneous edits the way Git can. For a single-author blog I was quite happy to give that up.

Local autosave protects work in progress. **Save as draft on GitHub** serves a different purpose. It puts a new post in Jekyll's drafts folder so a photograph and a few lines written on the phone can become a longer article on a laptop.

## Knowing when to share the link

Attachments start uploading while the author writes. That saves time, although in a public repository a photograph can be visible while the post is still a draft. Before publishing, the app checks for unfinished or failed uploads and offers to wait or retry.

JekyllPress then commits the post. Where deployment status is available, **Saved → Building → Live** distinguishes the moment GitHub receives the file from the moment the site is ready. If the build fails, the writing is safe and the app links to the build log.

## The first post is still the hardest

[WordPress.com lets a new user create a site from the mobile app](https://apps.wordpress.com/support/mobile/getting-started/). JekyllPress still needs someone to create a GitHub repository, put a Jekyll site in it and enable GitHub Pages. **Configure Your Blog** connects the editor to that site.

I'd like a first-time blogger to be able to sign in with GitHub, choose a name and a starter theme, and write the first post. JekyllPress could create the repository, set up Jekyll and enable Pages in the background. That would make **Start a blog** as straightforward as **New Post**.

## Why JekyllPress?

The name is a play on **Jekyll** and **WordPress**. I wanted to make publishing on Jekyll as accessible as publishing on WordPress.
