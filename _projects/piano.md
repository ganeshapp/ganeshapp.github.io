---
title: "Piano Steps"
date: 2026-10-02
excerpt_text: "A free piano practice app for beginners, with short lessons, a library of pieces and feedback from a connected keyboard."
teaser: /assets/images/projects/piano-steps-first-keys.webp
permalink: /projects/piano/
project_url: /pianostep/
source_url: https://github.com/ganeshapp/pianostep
---

Digital pianos are quite affordable these days. Many connect to a laptop with a USB cable. A pair of headphones makes it possible to play at 11 pm without disturbing anybody.

For an adult with twenty minutes to spare at that hour, the difficult part is finding a lesson that fits.

## What makes it difficult to get started

A teacher can spot a mistake, slow down at the right place and decide what to teach next. Private lessons cost money and require a regular commitment. That's a big ask of someone who hasn't yet found out whether they enjoy playing.

YouTube solves the scheduling problem. But the learner has to keep looking from the screen to the keyboard and taking a hand off the keys to pause or rewind. The video carries on whether the learner played the right note or missed it altogether.

A structured course takes care of what to learn next. Many start with sheet music and theory. Even a simple tune then requires a beginner to read the music, locate the keys, pick the right fingers, keep time and get both hands to do different things at once. It's easy to lose interest before getting to play anything recognisable.

Even choosing a piece is difficult. A search for a familiar tune turns up dozens of arrangements, all slightly different. It takes a certain amount of experience to recognise which one a beginner can manage.

I built [Piano Steps](/pianostep/#/learn) to help someone get started at home, with whatever time is available. **Playing something in the first five minutes is a very good reason to spend another fifteen at the piano.** To make that possible I wanted to separate the things a beginner usually has to learn all at once.

## Finding the keys before reading music

The first few lessons use the groups of black keys as landmarks. The white key immediately to the left of a pair of black keys is C. That one observation is enough to find a C in several places on the keyboard.

![Piano Steps showing C4, D4 and E4 on the keyboard with the first key highlighted and finger numbers beside the notes](/assets/images/projects/piano-steps-first-keys.webp)
{: .project-shots}

I used names like **C4, D4 and E4** in place of sheet music. The 4 identifies which C to play, the little number in the circle identifies the finger and the picture shows where it goes. A short demonstration gives the learner an idea of what [the three-key exercise](/pianostep/#/learn/around-the-pair) should sound like.

## A lesson that waits at the difficult bit

Slowing down a video gives a learner more time for every note. Often it's just one awkward change that takes all the time.

With a MIDI connection, Piano Steps can read the keys being pressed. **Follow me** shows the expected key, marks a wrong one with a cross and waits. Even the notes of a chord can be worked out one finger at a time. As soon as the right keys are down, the exercise moves on. Both hands can stay on the piano.

Of course, it's possible to get every note right and still play an unrecognisable tune. So **Play along** keeps the beat and scores the notes and timing separately. Someone who finds all the right keys but comes in early after a pause now knows what to practise.

Without MIDI the demonstrations and practice plans still work. The learner can advance one step at a time or play along and assess the attempt by ear.

## Getting two hands to work independently

[This was the part I found particularly difficult](/blog/piano-and-what-not/). Even holding one low note with the left hand while the right hand plays four takes some getting used to. The temptation is to press the left key again every time the right hand moves.

![Two rows show four right-hand notes over a single left-hand key marked Hold for three beats.](/assets/images/projects/piano-steps-practice.webp)
{: .project-shots}

That's why each hand has a row of its own. In [Hold the lower note](/pianostep/#/learn/bass-anchor), the first column shows the two keys to press together. The next three explicitly tell the left hand to **hold**. Keeping a finger still is part of the exercise.

In a longer piece the difficulty might be confined to two bars. Restarting every time gives the beginning of the piece the most practice. So the learner can loop just those two bars, practise the right hand until it's comfortable, repeat the left hand over the same bars and finally put them together.

## Coming back tomorrow

One of the things that interests me about the piano is how the hands learn to reproduce what the ears hear. In a [study of neuroplasticity in young adults learning piano](https://pmc.ncbi.nlm.nih.gov/articles/PMC6866316/), researchers observed changes in connections between the brain regions involved in hearing and movement after 24 weeks of training.

For my own practice I'd much rather find twenty minutes on most days than set aside three hours on a Sunday. But if the first ten minutes go into deciding what to practise, that arrangement falls apart.

![Today's practice plan and the first five lessons in the Piano Steps learning path](/assets/images/projects/piano-steps-learn.webp)
{: .project-shots}

The [learning path](/pianostep/#/learn) draws on 50 short lessons to put together five, ten or fifteen minutes of practice. The browser remembers where the learner stopped, even halfway through the day's plan.

The aim is to get beyond playing an exercise correctly on the tenth attempt. The interesting question is whether it's still possible the following day.

So the exercise comes back after a day, then three days, a week and a fortnight as the learner gets comfortable. A difficult exercise comes back sooner. A familiar pattern can also turn up in a different position on the keyboard, so memorising a particular set of keys will only get a learner so far.

## Choosing a piece at the right level

![The Piano Steps library shows two beginner arrangements of Für Elise with their lengths, key ranges and difficulty labels.](/assets/images/projects/piano-steps-library.webp)
{: .project-shots}

The [curated library](/pianostep/#/) contains 64 arrangements. Even the two beginner versions of *Für Elise* above have different lengths and cover different parts of the keyboard. That's why I attached difficulty ratings to individual **arrangements**. The library shows where a rating came from and leaves a piece unrated when there's no reliable guide.

Someone who gets stuck in a piece may have no idea what to look up. **Related lessons** examines the selected bars for patterns such as a held bass note under a moving melody. It can suggest an exercise for that movement and take the learner straight back to the piece afterwards.

A MIDI keyboard can tell which key was pressed and when. It can't tell whether a wrist is tense or a fingering is awkward. There's still a great deal a good teacher can do. My aim is to get a complete beginner to the point of closing the laptop after twenty minutes and playing a little something on their own.
