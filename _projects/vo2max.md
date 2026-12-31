---
title: "VO2Max"
date: 2026-12-26
excerpt_text: "Run or ride real routes indoors, race a ghost of your best lap and keep your training data. For Android and FTMS treadmills and bikes."
teaser: /assets/images/projects/vo2max-ride.webp
permalink: /projects/vo2max/
source_url: https://github.com/ganeshapp/VO2Max
download_url: https://github.com/ganeshapp/VO2Max/releases/latest
---

A smart trainer can make a bike ride in the living room feel like a climb up a familiar hill. A treadmill can reproduce the incline. Many of these machines already communicate with a phone using **FTMS**, a common Bluetooth standard for fitness equipment.

That's the appeal of virtual training. Half an hour is a long time to watch a clock count down. A route gives a runner a climb to get over and a bridge marking the halfway point. There's still one thing missing on a solo run. Someone just ahead to catch.

## The price of a virtual ride

I didn't want a Zwift subscription to ride my own bike. MyWhoosh is free, but I found the memory requirements and frequent updates excessive for what I needed. If there's half an hour to spare for a ride, losing the first ten minutes to an update is a very good reason to skip it.

There are other limitations. The road a runner wants to practise may never make it into a virtual world. Neither my Egojin bike nor my treadmill appears on [MyWhoosh's recommended equipment list](https://mywhoosh.com/docs/which-smart-equipment-works-with-mywhoosh/). That leaves me guessing which features will work. And after a year of training, changing apps should be possible without leaving a year's worth of runs and rides behind.

I built **VO2Max** for Android to make use of the equipment I already own. I wanted a lightweight app that could follow real roads, give me someone to race even when I'm offline and leave me with a copy of every workout.

## A route without the scenery

A map and an elevation profile are enough to show how steep a climb is, how much of it is left and what comes immediately afterwards. I left out the 3D scenery to keep the app light enough to run on a phone.

![Ride setup for the 10.05 km Han River Ttuksseum segment, showing the route and elevation profile](/assets/images/projects/vo2max-route.webp) ![A simulated ride in Preview, showing position on the route, power, speed, heart rate and distance to the next lap](/assets/images/projects/vo2max-ride.webp)
{: .project-shots}

The two biggest climbs on this Han River course are towards the end. That's useful to know before deciding how hard to push in the first few kilometres. During a ride, a dot on each chart shows the current position. The current power, speed and heart rate sit directly above their averages so a rider can judge the effort at a glance.

## A ghost runner or rider

A personal best of 50 minutes for 10 km works out to five minutes a kilometre. On a hilly course that average can be quite misleading.

A runner who reaches the top of a climb at the 3 km mark in 15 minutes 30 seconds looks half a minute behind schedule. But on the day they set that personal best, it took them 16 minutes to reach the same spot. **They're actually half a minute ahead.**

I wanted to race my own best effort, slow climb, fast finish and all. So VO2Max records how the pace varied over the fastest complete lap. The next time around, a **ghost runner or rider** retraces that lap on the map, slowing down and speeding up in the same places.

The gap in metres shows how far ahead or behind the ghost is right now. The gap in seconds compares the two efforts at the same spot on the course. Even on a day when a personal best is out of reach, there's still the smaller challenge of closing the gap before the next bend.

## Practising a specific race route

Leaving out the 3D scenery makes it practical to add a road using just its shape and elevation. A runner training for a race can practise a difficult climb at the eighth kilometre **after running the seven kilometres leading up to it**.

I built [VO2Max Studio](https://github.com/ganeshapp/VO2Max-assets) to turn a GPS recording of a run or ride into a course. It takes a GPX file and works out the gradients for each direction of travel.

VO2Max comes with routes and workouts that work offline. Adding a custom course takes a little more work. Studio runs on an Apple Silicon Mac and publishes routes to a public library on GitHub. Keeping the library separate means the phone can pick up a new route without an app update.

## Making a steady climb feel steady

A one-metre error in elevation over ten metres of road can make a flat stretch look like a 10% climb. On a graph that's barely a blip. If the machine followed every one of those blips, the treadmill would keep changing its incline and the bike's resistance would keep surging and easing off. It would be difficult to settle into a rhythm even on a perfectly steady climb.

So I made [Studio estimate the slope](https://github.com/ganeshapp/VO2Max-assets/blob/main/Sources/Routes.swift) over a longer stretch of road. It gives each section of roughly 60 metres a single gradient and limits the change between sections. At 10 km/h that's about 22 seconds at the same incline. On a long, steady slope it can stay the same for several sections.

I used a gentler profile for treadmills. Downhill stretches level out, while on a bike the resistance can ease off. The trade-off is that a few short, sharp rises get smoothed out along with the GPS errors. I thought that was worth it for a climb that feels like a climb.

## A 10 km route and a 13 km run

The best time to decide whether to run an extra kilometre is often at the end of the planned ten. I didn't want a runner who felt good to have to stop, save the run and start another workout to keep going.

With **Repeat laps**, a loop continues straight into another lap. A point-to-point course reverses at the end. A runner who stops at 13 km on a 10 km loop gets one activity with a full lap and the extra 3 km.

This is also why I based the ghost on a complete lap. An 11 km run and a 13 km run have very different finish times, but both contain a full 10 km lap worth racing next time.

The fastest ride down a hill would make a fairly ridiculous target on the way up. VO2Max keeps separate ghosts for each direction, for running and cycling, and for each structured workout on that route.

## When the workout and the road disagree

On an ordinary ride the bike should get harder to pedal as the road climbs. During intervals the rider may be due three minutes of recovery at precisely that point.

I gave the workout priority. In one of the cycling workouts, a rider with a threshold power of 200 watts alternates between three minutes at 236 watts and three minutes at 100 watts. If the climb starts during recovery, the target stays at 100 watts until the next effort. The course still shows progress and repeats for as long as the workout requires.

## Working with the machine that's available

A treadmill might report speed and distance over Bluetooth and still refuse to let an app change the incline. I wanted a machine like that to be useful too.

VO2Max checks readings and controls separately. A runner can follow a course and adjust the incline by hand. On compatible equipment the app can request changes to bike resistance or treadmill incline. Treadmill targets are opt-in and the runner starts the belt at the console.

## Keeping the training history

An interruption forty minutes into a run shouldn't cost forty minutes of training data. VO2Max saves progress locally so the recorded part can be kept or the session resumed. Recovery starts paused with automatic control off.

Completed activities stay on the phone. **FIT and TCX exports** preserve pauses, full laps and partial laps. That extra 3 km goes with the runner to whichever training service they choose, and nothing gets uploaded automatically.
