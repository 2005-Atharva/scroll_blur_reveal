# scroll_blur_reveal

Progressive bottom blur and blur-in reveal animations for Flutter.

## Live demo

Try the interactive web demo:

<https://2005-Atharva.github.io/scroll_blur_reveal/>

## Installation

```yaml
dependencies:
  scroll_blur_reveal: ^0.1.1
```

```bash
flutter pub add scroll_blur_reveal
```

## Usage

```dart
BottomBlur(
  height: 80,
  sigma: 8,
  child: ListView(),
);

Text('Hello').blurReveal();

const BlurRevealText(
  'A long headline',
  stagger: Duration(milliseconds: 150),
);

BlurReveal(
  animate: true,
  duration: Duration(milliseconds: 700),
  child: const Card(),
);
```

## Limits

- `BottomBlur` blurs the bottom of its own box.
- Native views (maps, WebView, video platform views) are not supported by `BottomBlur`.
- `fade` also affects black, grey and white containers. Set `fade: 0` to turn it off.
- `BlurRevealText` takes plain text, not rich text.
- Lazy lists can replay the animation when an item is rebuilt.

## Performance

- Bottom blur bypasses shader work when `enabled: false`.
- The shader uses a bounded 25-sample kernel instead of high-cost full-resolution sampling.
- Reveal widgets use repaint boundaries to isolate animation frames.
- Individual reveal animations start only when they enter the viewport.
