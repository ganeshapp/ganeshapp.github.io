---
title: "All-In · Poker Dojo"
date: 2026-07-01
excerpt_text: "An offline Android app for learning Texas Hold’em through practice games, rated puzzles and decisions from the player’s own hands."
teaser: /assets/images/projects/all-in-table.webp
teaser_y: 20
permalink: /projects/poker/
source_url: https://github.com/ganeshapp/all-in-app
download_url: https://github.com/ganeshapp/all-in-app/releases/latest
---

Free poker apps make it easy to sit down at a table and play a few hands without risking any money. For a complete beginner that seems like a good way to learn.

## What playing a hundred hands doesn't teach

Winning is a particularly poor way to judge a decision in poker. A terrible bet can win a lot of chips. A perfectly sensible one can lose them. If everybody folds, even the winner may never find out whether the bluff was necessary.

It's also possible to get very good at beating a predictable computer opponent. A strategy that works every time against a bot may only work twice against a human being paying attention.

Books and videos explain the theory, but the chance to apply it depends on the cards. A beginner who misunderstood a decision on Monday might not see anything like it again for a week.

I built **All-In**, a free offline Texas Hold'em trainer for Android, because I wanted to learn by playing. I wanted to see the hands that got folded, play against opponents who'd catch on to my tricks and get another go at a difficult decision while I could still remember why I'd made it.

## The hands nobody gets to see

A big bet can persuade somebody to throw away a better hand. It can also win a pot that was going to be won anyway. In a regular game the people who folded have no reason to show their cards.

I decided to break with that convention. By default, **All-In reveals everybody's hole cards**, the two cards each player was dealt face down. That includes players who folded on the very first bet.

![Two computer players are still in the hand. The shared cards are an eight, a two and an ace. Both players’ cards are hidden.](/assets/images/projects/all-in-predict.webp) ![The same hand after the bet. The results show all five opponents’ cards, including the king and seven that folded.](/assets/images/projects/all-in-reveal.webp)
{: .project-shots}

These are two stages of the same hand. The human player has already folded. Ivey, at the bottom right, passes up the chance to bet. Negreanu bets and Ivey folds. The reveal helps explain both decisions. The ace on the table gave Negreanu a pair of aces. Neither Ivey's king nor his seven matched anything.

There are two skills worth practising here. One is **estimating what somebody holds**. The little eye beside each player lets a learner record a guess before seeing the cards. All-In tracks how many hands the guess covered as well as how often it was right. Predicting two aces is a lot more precise than predicting any pair.

The other is **predicting what that player will do with those cards**. A learner might expect someone holding a pair to match a bet. The player raises instead. The cards turn over and there's the pair. The guess about the cards was right. The guess about the player was wrong.

That's why the game can advance one action at a time even after the learner has folded. There's time to predict the next move, inspect the reasoning behind it with **Explain last move** and replay the hand with everyone's cards visible.

## Opponents who form an opinion of the player

I could beat a predictable bot by raising practically every hand, collecting a lot of small wins and folding whenever it raised me back. I wanted an opponent who'd eventually realise I couldn't possibly be getting good cards that often.

A game theory solver is useful for studying optimal play. I was more interested in habits, how to exploit them and how quickly the other players learnt to exploit mine.

Some opponents in All-In play very few hands. Others will pay almost anything to see the next card. A bluff that works against two cautious players can still fail because a third fellow calls everything. The bots take that into account too.

Each opponent builds a separate impression of everyone else from the bets they see and the cards shown at genuine showdowns. **The extra information revealed to the learner stays hidden from the bots.** More recent decisions carry more weight, so a change in playing style can change their assessment over the course of a game.

I used an idea from the [multi-armed bandit problem](/blog/all-in-poker-app/) to let them experiment with bluffing. Five successful little bluffs can earn less than one failed bluff costs. So the bots learn from the chips won and lost. When bluffing gets expensive, they try it less often and favour hands that still have a chance of improving if somebody calls.

## Practising a decision without waiting for the cards

The first of 31 short lessons covers which hands beat which. But the most useful time for a lesson is often immediately after a mistake. I borrowed an idea from chess to bring the two together.

![The first All-In lesson shows poker hands in order, with examples of the cards in each](/assets/images/projects/all-in-lesson.webp) ![A rated practice puzzle with the king and nine of hearts, facing a raise](/assets/images/projects/all-in-puzzle.webp)
{: .project-shots}

In this puzzle the player has the king and nine of hearts and is facing a raise. The choices are to fold, match the bet or raise again. The explanation links back to the lesson. **Drill 5 similar** gives the learner five chances in a few minutes to practise a decision that might only come up once in a hundred hands.

Eight correct answers out of ten mean very little without knowing how difficult the questions were. I borrowed **Elo ratings** from chess puzzles to adjust the difficulty as the player improves. Mixed puzzles leave it to the player to recognise which idea applies, just as in a game.

## A good decision can still lose

![A six-handed game on Android with the queen and ten of hearts and two more hearts on the flop](/assets/images/projects/all-in-table.webp) ![The coach explains the pre-flop call and compares the estimated 49% chance of winning with the 27% needed](/assets/images/projects/all-in-coach.webp)
{: .project-shots}

Here the coach estimates that the call has about a 49% chance of winning. That sounds like a poor bet until the amount already in the pot is taken into account. Winning just over one time in four would be enough to justify the call.

This is where I deliberately hide information. The coach evaluates the decision without seeing the opponents' actual cards or what came next. It explains the reasoning in plain English first. The maths and the assumptions about likely hands are available for anyone who wants to question the advice.

A clear mistake in a game can come back as a puzzle with **the same cards, the same pot and the same amount to call**. Reviews don't affect the rating. Getting the decision right three times over several days retires the puzzle.

That's a much more useful measure of progress than the number of chips won that evening.
