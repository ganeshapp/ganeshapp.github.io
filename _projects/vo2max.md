---
title: "VO2Max"
date: 2026-12-26
excerpt_text: "I can race my best ride along the Han River without taking the bike out of the house."
teaser: /assets/images/projects/vo2max-ride.webp
permalink: /projects/vo2max/
source_url: https://github.com/ganeshapp/VO2Max
download_url: https://github.com/ganeshapp/VO2Max/releases/latest
---

If you ask me how much further I have to run, “till that bridge” is a perfectly good answer. On a treadmill, the answer is usually something like 3.27 km. And if I look down after what feels like a fairly long time, it is 3.26 km.

If you look at my [training plan](/blog/races/), a fairly typical week has me doing intervals on the treadmill on Tuesday and forty-five minutes on the spinning bike on Wednesday. Both machines at home speak FTMS, short for Fitness Machine Service. Basically there's a standard way for my phone to talk to either of them over Bluetooth.

So I figured, if the bike can tell my phone how far I've ridden and the phone knows where the hills are, why can't the phone tell the bike when to make it harder to pedal?

That's how I ended up building **VO2Max**, an Android app for virtual runs and rides.

## How far to the bridge?

Take this stretch along the Han River at Ttukseom. It's just over 10 km. I can pick it for a run or a ride and keep going for another lap. If there's a route I've enjoyed outdoors, I can turn the GPX track into a course using [VO2Max Studio on my Mac](https://github.com/ganeshapp/VO2Max-assets).

![Ride setup for the 10.05 km Han River Ttuksseum segment, showing the route and elevation profile](/assets/images/projects/vo2max-route.webp) ![A simulated ride in Preview, showing position on the route, power, speed, heart rate and distance to the next lap](/assets/images/projects/vo2max-ride.webp)
{: .project-shots}

*That's the preview. You can try a route without pairing a machine or recording a workout.*

On a compatible bike, VO2Max can change the resistance as the road climbs. On the treadmill I can opt in to incline control. I still start the belt at the console.

Once I've done a full lap, I have somebody to race. Me.

VO2Max keeps a ghost of my best effort on that course. Say I get to the bridge twenty seconds quicker than I did on my best run. Did I get faster or did I just go out too fast? There's still the small matter of getting to the finish before the other fellow does.

## On the days I have a plan

If I'm doing one-kilometre repeats on the treadmill, I'd be quite annoyed if the road decided that my recovery was going to be uphill. So I can put a workout on the same route and let the intervals dictate the effort. The route still gives me somewhere to go.

The history stays on my phone. I can take the run or ride with me as a FIT or TCX file.
