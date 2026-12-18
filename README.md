# training-deck-app

A calisthenics workout built on a standard deck of playing cards. The iOS app
shuffles a 52-card deck and shows it one card at a time, so you can train
without carrying a physical deck. Each card tells you which exercise to do and
how many reps. Swipe the card away when you're done to reveal the next one.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/setup.png" width="200" alt="Setup screen"><br><sub>Choose an exercise for each suit and face card</sub></td>
    <td align="center"><img src="docs/screenshots/number-card.png" width="200" alt="Number card"><br><sub>Number card: the suit's exercise, the number is the reps</sub></td>
    <td align="center"><img src="docs/screenshots/face-card.png" width="200" alt="Face card"><br><sub>Face card: your special movement, fixed reps</sub></td>
    <td align="center"><img src="docs/screenshots/timed-exercise.png" width="200" alt="Timed exercise"><br><sub>Timed exercise: the number is seconds, with a timer</sub></td>
  </tr>
</table>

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
5. Keep going until the deck is finished. A recap screen then shows the total
   time and what you did per exercise, with a **Share** button that sends a
   plain-text summary.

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
- Suits, ranks and pip layouts are drawn in code with SwiftUI. A semi-transparent
  paper texture sits on top of each card face.
- A dark rubber gym floor texture is the background of every screen, with
  overlays and dark boxes behind small text so it stays readable.
- Shows your position in the deck (for example 12 / 52) and a haptic on each swipe.
- Built with SwiftUI for iOS 18.6 and later. The app always uses the dark appearance.

### Project layout

| File | Purpose |
| ---- | ------- |
| `Card.swift`, `Deck.swift` | Suits, ranks, the shuffled 52-card deck |
| `CardView.swift` | Draws a card face: indices, pips, face-card art, paper texture |
| `Exercise.swift` | Exercise groups, the exercise catalog and special movements |
| `WorkoutConfig.swift` | Your saved choices and the rules that turn a card into a task |
| `SetupView.swift` | Setup screen with a picker per suit and face card |
| `WorkoutView.swift` | The deck, swipe gesture and exercise prompt |
| `RecapView.swift`, `WorkoutSummary.swift` | End-of-workout recap and the totals behind it |
| `ExerciseTimerView.swift` | Countdown for timed exercises |
| `GymBackground.swift` | The rubber floor background |

### Textures

The two textures in `Assets.xcassets` (`GymFloor` and `CardPaper`) were generated
with Gemini and are tiled at 3x. They can be swapped for any seamless image.

## Running it

Open `training-deck.xcodeproj` in Xcode, choose a simulator or your device, and
press Run. To run on a device you need a signing team set under Signing &
Capabilities.

## Contributing

Changes go through a branch and a pull request. Nothing is pushed directly to
`main`.
