---
title: "All-In · Poker Dojo"
date: 2026-07-01
excerpt_text: "An offline Texas Hold’em trainer for Android where the other players are figuring me out too."
teaser: /assets/images/projects/all-in-table.webp
teaser_y: 20
permalink: /projects/poker/
source_url: https://github.com/ganeshapp/all-in-app
download_url: https://github.com/ganeshapp/all-in-app/releases/latest
---

I figured out [how to beat my own poker app](/blog/all-in-poker-app/).

Raise almost every hand. If somebody raises you back, fold unless you have a really good hand. You lose a little every time you fold, but you pick up enough pots along the way to more than make up for it.

Now imagine doing this fifteen times in a row with a bunch of friends. How long before somebody decides to call, just to see what rubbish you are playing with?

That's the bit I wanted in **All-In**.

## The other five players have an opinion of me

Some players at the table will call with almost anything. Others will happily sit out a dozen hands. That's easy enough to model. The interesting bit is what happens when *I* change the way I play.

Each bot keeps track of how often the rest of us raise, call or fold, and the cards we eventually show. It uses Bayes' rule to revise its guess about the hands we might be playing. A raise from someone who has folded the last ten hands means something quite different from a raise from me.

The bots also have to figure out if their own bluffs are working. Suppose I get away with nine bluffs, pick up a small pot each time and lose my entire stack on the tenth. A 90% success rate sounds fantastic. I'd be broke.

I borrowed an idea from the **multi-armed bandit** problem for this. Each bot experiments a little. Should it bluff less often? Should it save its bluffs for hands where, if somebody calls, another heart might still give it a flush? The chips it makes or loses on those hands influence what it tries next.

## Was that a good call?

![A six-handed game on Android with the queen and ten of hearts and two more hearts on the flop](/assets/images/projects/all-in-table.webp) ![The coach explains the pre-flop call and compares the estimated 49% chance of winning with the 27% needed](/assets/images/projects/all-in-coach.webp)
{: .project-shots}

Take the hand above. I'm holding the queen and ten of hearts. It cost me another 1.5 big blinds to see the flop, bringing the pot to 5.5. At that price I need to win a little over one time in four. The coach reckons it's closer to a coin toss. So calling made sense.

Two more hearts turned up. Lovely. But the call would have been just as reasonable had three spades turned up.

I can make a guess about what the other fellow is holding, finish the hand and see everybody's cards, including the ones they folded. I can even go back and replay it. Try getting your friends to do that after every hand.

The whole thing runs offline on my Android phone. The chips are imaginary.
