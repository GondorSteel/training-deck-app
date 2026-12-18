# training-deck-app

A calisthenics workout built on a standard deck of playing cards. The iOS app
shuffles a 52-card deck and shows it one card at a time, so you can train
without carrying a physical deck. Each card tells you which exercise to do and
how many reps. Swipe the card away when you're done to reveal the next one.

## How a workout works

1. **Assign an exercise to each suit.** Every suit belongs to an exercise group
   and you pick one exercise from that group:

   | Suit | Group | Example exercises                                    |
   | ---- | ----- | ---------------------------------------------------- |
   | ♠    | Pull  | pull-ups, ring rows, chin-ups, inverted rows         |
   | ♥    | Push  | push-ups, diamond push-ups, pike push-ups, dips      |
   | ♦    | Legs  | box jumps, air squats, lunges, step-ups, wall sit    |
   | ♣    | Core  | sit-ups, leg raises, hanging knee raises, plank      |

2. **Assign a special movement to each face card.** The jack, queen and king
   each get a movement chosen from the special movements list (burpees, squat
   jumps, mountain climbers, V-ups, plank jacks, jumping lunges).
3. **Draw a card.** The card tells you what to do:
   - **Number cards (2-10):** the suit's exercise, with the number as the reps.
     A 9 of hearts is 9 push-ups.
   - **Aces:** the suit's exercise, 1 rep.
   - **Face cards:** the special movement you assigned, with a fixed number of
     reps: **jack = 10, queen = 11, king = 12**.
4. **Do the work, then swipe the card to the right** to move to the next one.
5. Keep going until the deck is finished.

### Timed exercises

Some exercises are held rather than repeated (plank, handstand hold, wall sit).
For these, the card's number is **seconds** and the app shows a countdown timer
with a **Start** button. The timer never starts by itself, and you can reset it.

### Swiping

The deck only moves forward when you **swipe the card to the right** with your
finger. Tapping the card does nothing, so you can't skip a card by accident.
A short or leftward drag springs the card back.

## Exercises

Reps unless marked as timed (seconds).

| Group | Exercises |
| ----- | --------- |
| Pull (♠) | Pull-ups, Ring rows, Chin-ups, Inverted rows, Scapular pull-ups |
| Push (♥) | Push-ups, Diamond push-ups, Pike push-ups, Dips, Handstand hold (timed) |
| Legs (♦) | Box jumps, Air squats, Lunges (per leg), Step-ups (per leg), Calf raises, Glute bridges, Wall sit (timed) |
| Core (♣) | Sit-ups, Leg raises, Hanging knee raises, Plank (timed), Russian twists, Flutter kicks |

**Special movements (face cards):** Burpees, Squat jumps, Mountain climbers (per
leg), V-ups, Plank jacks, Jumping lunges (per leg).

Your choices are saved on the device and reused next time you open the app.

## The app

- Standard 52-card deck, shuffled every time you start a workout.
- Cards are drawn in SwiftUI with no image assets.
- Shows your position in the deck (for example 12 / 52) and a haptic on each swipe.
- Built with SwiftUI for iOS 18.6 and later.

## Running it

Open `training-deck.xcodeproj` in Xcode, choose a simulator or your device, and
press Run. To run on a device you need a signing team set under Signing &
Capabilities.

## Contributing

Changes go through a branch and a pull request. Nothing is pushed directly to
`main`.
