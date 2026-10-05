# App icon

The icon is a **film tag**: a genre label cut from a strip of film. It puts the app's name, *movie* + *genre*, into one object, and that's what the app does: it labels a movie with its genres.

<p align="center"><img src="icon-sheet.png" alt="The icon on iOS and on Android's mask shapes, as a themed icon, at sizes from 180 down to 20 pixels, and the colour palette"></p>

## Files

| File | Use |
|---|---|
| `film-tag.svg` | The mark in Genre Purple, for light backgrounds |
| `film-tag-white.svg` | The mark for purple or dark backgrounds. It's very slightly thinner, because white on a dark colour looks heavier than it is |
| `film-tag-black.svg` | One colour |
| `film-tag-medium.svg` | Three holes per edge instead of four, for about 40 pixels |
| `film-tag-small.svg` | No holes, for 32 pixels and below, where holes turn into noise |
| `app-icon.svg` | The 1024 × 1024 tile. The iOS icons and the store icon are made from it (`app-icon-medium.svg` and `app-icon-small.svg` for the smallest iOS sizes) |
| `png/play-store-512.png` | The Google Play listing icon (Play adds the rounded corners) |
| `png/app-icon-rounded-512.png` | The icon with rounded corners, for the README, slides and the report |
| `png/film-tag*-512.png` | The marks as PNGs |
| `concepts/` | The three first-round concepts this was chosen from |

Where the app uses them:

- **Android 8 and later:** the adaptive icon in `app/android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`. Its foreground is the tag as a vector (`drawable/ic_launcher_foreground.xml`) and its background is `ic_launcher_background` in `values/colors.xml`. The same vector is the monochrome layer, so the icon follows the wallpaper colours when themed icons are on (Android 13 and later).
- **Android 7:** `mipmap-*/ic_launcher.png`.
- **iOS:** `app/ios/Runner/Assets.xcassets/AppIcon.appiconset/`. The PNGs have no alpha channel, because App Store Connect rejects icons that have one.
- **Web:** in `app/web/`.
  - `favicon.png` is `app-icon-small.svg` at 32 pixels, with rounded corners.
  - `icons/Icon-192.png` and `Icon-512.png` are the rounded tile, like `png/app-icon-rounded-512.png`.
  - `icons/Icon-maskable-*.png` are for browsers that cut the icon to their own shape. Every shape keeps at least a centred circle of radius 40% of the width, so the tile is full-bleed and the mark is 89% of its size on the rounded tile. Its farthest point then sits at 30/33 of that circle's radius, the same share as on Android. `Icon-maskable-512.png` is also the picture in link previews (`og:image` in `index.html`), because it has no transparent corners.
  - `icons/apple-touch-icon.png` is a copy of the 180-pixel iOS icon, for "Add to Home Screen" on iPhone.

## Colour

| Name | HEX | RGB | CMYK (approx.) | Use |
|---|---|---|---|---|
| Genre Purple | `#512DA8` | 81 45 168 | 52 73 0 34 | Icon background; the mark on light backgrounds |
| White | `#FFFFFF` | 255 255 255 | 0 0 0 0 | The mark on Genre Purple |

- Genre Purple is Material Deep Purple 700, the same hue as the app's theme seed (`Colors.deepPurple` in `app/lib/main.dart`). Material 3 builds a softer palette from the seed, so the app's buttons are a calmer tone of the same purple, and the icon and the app still read as one product.
- White on Genre Purple has a contrast ratio of 9.2 : 1.
- The CMYK values are a plain conversion. If the logo is ever printed, convert it with a colour-managed tool and check a proof.

## Using the mark

- **Clear space:** leave at least one eyelet's width of empty space on every side.
- **Size:** use the full mark above 48 pixels, `film-tag-medium.svg` from 33 to 48 pixels, and `film-tag-small.svg` at 32 pixels and below.
- **Backgrounds:** purple on white or light grey, white on Genre Purple or dark colours, black when there's only one colour. On a photo, use the purple tile (`app-icon.svg`).
- **Angle:** keep the tag at 45°, hanging from its eyelet at the top left.
- **Don't** stretch it, recolour it outside the palette, fill in the holes, or add shadows, outlines or gradients.

## How it's built

There's no font or bitmap in the artwork, only geometry, so it can be redrawn exactly:

- **Tag:** 232 × 112 units with a 90° point, rotated 45°.
- **Corners:** radius 16 at the point and the far end, 12 at the two shoulders.
- **Eyelet:** a circle of radius 14, 40 units from the point.
- **Perforations:** four per edge, 20 × 16 with radius 4. They're 12 units in from the edge, on a 40-unit pitch.
- **Centring:** the mark is centred on its visual weight, not its bounding box. The pointed end fills its corner of the box and the flat end doesn't, so a box-centred tag looks pushed up and to the left.
- **White version:** inset by 0.5 units, with holes 0.5 units larger.
- **On the icon:** the mark is 62% of the tile on iOS and 46 dp on Android's 108 dp layer. Its farthest point is 30 dp from the centre, inside the 33 dp circle that every launcher mask keeps.
