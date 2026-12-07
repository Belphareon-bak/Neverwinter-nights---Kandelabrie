# Zdrojové textury Ereboru

Oba čtvercové atlasy vznikly vestavěným nástrojem ImageGen podle dodaných referencí interiéru. Stavba vybere materiály z příslušných kvadrantů, sjednotí jejich okraje pro opakování a vytvoří normálové a odleskové mapy. Modely registrují obě mapy přímo v uzlech `trimesh` a reagují na světla ve hře. [Příklad mapování v NWN:EE od vývojáře Beamdogu](https://forums.beamdog.com/discussion/68811/normal-maps-what-am-i-doing-wrong)

| Soubor | Materiály po řádcích |
|---|---|
| `kamen-a-drevo.png` | Tesané zdivo, dlažba, štípaná hornina, dubová prkna |
| `kov-a-latka.png` | Kované železo, bronz, tmavě červená vlna, len |

## Zadání pro materiály

**Kámen a dřevo**

Use case: product-mockup. Asset type: raster albedo atlas for real-time 3D surfaces in a dwarf mine, viewed from gameplay distances. Input images: the user’s nine interior pictures are material and palette references. Create one square photo-quality, perfectly orthographic color-only texture atlas, exactly 2 by 2 equal quadrants touching with no gaps or dividing lines. Fill each quadrant edge to edge with only one surface, every quadrant completely separate. Top left: dark warm-grey heavy ashlar wall masonry from the reference arches, 4 staggered courses of broad rectangular hand-cut stone blocks with subtly chipped edges and thin dark recessed mortar; muted brown-grey and grey tones, no volcanic-black blocks. Top right: the dark gray-brown worn flagstone floor in the references, 5 rows of large but irregularly proportioned mortared rectangular slate slabs with subdued patina and fine scratches, no cobbles. Bottom left: untreated dark ash-grey fractured bedrock with subangular diagonal cleavage and weathered grey veins, no large contrast holes. Bottom right: dark aged warm brown oak boards, 5 long vertical planks, narrow seams and believable directional grain, one or two weak knots. Extremely even neutral diffuse light for game engine relighting across all colors, no glow, no lamps, no specular reflections, no ambient composition, no vignette. No text, no frame, no diagrams, no symbols, no insets, no decoration. Photographic natural variation across each surface, four equally clear materials at the same sharpness.

**Kovy a látky**

Use case: product-mockup. Asset type: orthographic material albedo atlas for an original 3D dwarf mine interior. Primary request: four lifelike square surface samples, in a single square atlas, perfect 2x2 grid with no margins, separators, objects, shadows or gaps. Top left quadrant is hand-hammered dark forged iron, charcoal and warm brown iron oxides, subtle freckles and fine scratches over a dense metal grain; no shape, seams, rivets or studs. Top right quadrant is muted worn brown bronze, dark rich copper and traces of soot, soft rubbed corners only as microtexture, no green spots, no stripes, no bright yellow, no shading gradients. Bottom left quadrant is a close-up of coarse woven old red-brown wool, solid color with some very subtle darker cross weaving, suitable for curtains and bed throws, no stripes. Bottom right quadrant is undyed coarse natural warm flax linen, the irregular warp and weft subtle and soft, suitable for a bed and burlap sacks, unpatterned. Match the user's mine pictures in tone. All four surfaces are only the flat, evenly lit physical material. No specular reflection, no objects, no folds, no flash, no vignette, neutral diffuse light and constant color response across the frame. Photoreal texture detail, no text, no watermark.
