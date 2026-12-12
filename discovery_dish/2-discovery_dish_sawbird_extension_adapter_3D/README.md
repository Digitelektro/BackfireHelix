# Custom Discovery Dish extension adapter V0.7

[Overview](../README.md) · [Helix construction](../1-discovery_dish_lhcp_backfire_helix_1_7Ghz_3D/README.md) · [Complete installation](../3-discovery_dish_assembled_antenna/README.md)

This custom extension adapter connects Digitelektro's Backfire Helix to the KrakenRF Discovery Dish and provides space behind the reflector for the Nooelec SAWbird+ GOES LNA. V0.7 preserves the original Digitelektro three-point mounting pattern and adds reinforced heat-set insert bosses.

## Source and supplied print file

- [OpenSCAD source: backfire_extension_SAWbird_Sysmocom_1691_v07.scad](backfire_extension_SAWbird_Sysmocom_1691_v07.scad)
- [Supplied STL: backfire_extension_SAWbird_Sysmocom_1691_v07.stl](backfire_extension_SAWbird_Sysmocom_1691_v07.stl)

These are the definitive local V0.7 files, copied without alteration. The historical filename mentions Sysmocom; it does **not** establish compatibility with installing the complete filter. V0.5 and V0.6 files are not included.

Local verification with OpenSCAD 2025.05.01 rendered the SCAD to a temporary STL without replacing the supplied file. Both meshes contain 8,278 triangles. Matching triangles by centroid gives a one-to-one correspondence, with a maximum corresponding vertex difference below 0.00007 mm. The geometry is equivalent within 0.0001 mm; the STL files are not byte-identical.

| Feature | Nominal dimension |
| --- | --- |
| Overall length | 127 mm |
| Internal rectangular chamber | Approximately 55 × 50 mm |
| Nominal straight chamber length | 90 mm |
| Discovery Dish tube opening | Ø20.3 mm |
| Dish-side engagement section | 29 mm |
| Helix-side mounting flange / transition | 8 mm |
| PCB-side opening at mating face | Approximately Ø45 mm |
| Helix attachment | Three M3 points on a 51.5 mm pitch circle diameter (PCD) |
| Heat-set insert cavities | Ø4.8 mm × 5 mm deep, nominal |

The 29 mm dish-side section, 90 mm straight chamber, and 8 mm flange transition total 127 mm. The three inner reinforcement islands locally reduce clearance behind the Ø45 mm mouth, so that diameter does not describe an unobstructed cylindrical passage. The source also notes only approximately 0.85 mm nominal material between an insert cavity and the mouth at the mating face. Reinforcement improves deeper sections; verify insert installation and actual mating clearances on the print.

<a href="pictures/extensor_adapter_drawings.jpg">
  <img src="pictures/extensor_adapter_drawings.jpg" alt="CAD views of the extension adapter" width="650">
</a>

<a href="pictures/extensor_adapter_drawings2.jpg">
  <img src="pictures/extensor_adapter_drawings2.jpg" alt="Section drawing showing the chamber and axial dimensions" width="650">
</a>

## Printing and inserts

The prototype was manufactured in conventional **red ASA with 15% infill**, without conductive fillers. These are the prototype settings, not a guarantee of fit or strength for every printer.

Two M3 brass heat-set insert types were tested:

| Insert | Length | Nominal outside diameter | Practical result |
| --- | --- | --- | --- |
| M3-L4-OD5 | 4 mm | 5.0 mm | Tested |
| M3-L4-OD4.6 | 4 mm | 4.6 mm | Best installation result in the red ASA prototype |

Insert fit depends on actual insert geometry, knurl dimensions, and printing tolerances. The nominal Ø4.8 mm pocket should not be treated as a universal recommendation for every M3 insert. Verify fit on a sample and avoid distorting the thin interface region during heat setting.

<a href="pictures/Inserto_termico_M3.jpg">
  <img src="pictures/Inserto_termico_M3.jpg" alt="Installed brass heat-set insert in the red ASA prototype" width="650">
</a>

<a href="pictures/lna_extensor_detail1.jpg">
  <img src="pictures/lna_extensor_detail1.jpg" alt="Helix-side interface with three M3 mounting points" width="650">
</a>

<a href="pictures/lna_extensor_detail3.jpg">
  <img src="pictures/lna_extensor_detail3.jpg" alt="Red ASA extension prototype" width="600">
</a>

## Mechanical installation

The adapter fits over the Discovery Dish central feed support tube, whose measured outer diameter is approximately 20.0–20.1 mm, through the adapter's nominal Ø20.3 mm opening. The Discovery Dish's own tube-clamping mechanism secures the central support tube and allows adjustment of its axial position, as shown in the [assembly photographs](../3-discovery_dish_assembled_antenna/README.md#mounting); it does not directly secure the red adapter. The V0.7 adapter has **no separate lateral clamping screws**, so its mechanical engagement with the tube must be checked independently for adequate retention. The helix attaches to the adapter using three M3 fasteners engaging brass heat-set inserts. Check screw engagement and flange clearance before tightening.

V0.7 was developed with an enlarged chamber to investigate possible accommodation of the optional Sysmocom L-band filter. However, the approximately Ø45 mm opening and internal reinforcement geometry prevent straightforward insertion of the complete filter; the tapered throat, mounting tabs, and connector access impose further constraints. **V0.7 is not documented as fully compatible with mounting the Sysmocom filter.** Its name reflects the design study; the reception configuration used no such filter.

## SMA feed and LNA

A compatible **50 Ω SMA male PCB connector purchased from AliExpress** replaced the original SMA female connector. A mechanically similar commercial reference is the **Amphenol RF 901-9895-RFX, RS part 144-0930**. This is a comparison reference only: the purchased connector is not identified as the Amphenol part. Check actual PCB footprint, pin arrangement, and mechanical dimensions before choosing a substitute.

The SMA male feed permits direct attachment to the **Nooelec SAWbird+ GOES LNA**, avoiding an intervening pre-LNA coaxial cable. See the [assembled feed photograph](../3-discovery_dish_assembled_antenna/pictures/assembled_helix_lna.jpg).

## Credits and licensing

- [Digitelektro / BackfireHelix](https://github.com/Digitelektro/BackfireHelix): original helix, reflector PCB, and mounting pattern; the repository contains the [GNU GPL version 3 license](../../LICENSE).
- [DominiqueAu91 / Parametric Backfire Helix Feed for the Discovery Dish](https://github.com/DominiqueAu91/Parametric-Backfire-Helix-Feed-for-the-Discovery-Dish): independent extension-tube project used as an OpenSCAD design reference. The [reference source](https://github.com/DominiqueAu91/Parametric-Backfire-Helix-Feed-for-the-Discovery-Dish/blob/main/OpenSCAD/param_extension_tube_inserts_M3.scad) names “Cooperation between ChatGPT and Dominique F6EPY” and declares CC0; the project's README also identifies its OpenSCAD and documentation as CC0. No parametric helix from that project replaces Digitelektro's helix in this build.
- **Brumi-2021:** V0.7 adaptation and prototype testing. The supplied SCAD header dates the V0.7 reinforcement study to 2026-11-05.

### Licensing of this contribution

Brumi-2021's custom V0.7 OpenSCAD source and STL adaptation are released under the GNU General Public License version 3.0 (GPL-3.0).

All 21 original project photographs by Brumi-2021 are released under the Creative Commons Attribution 4.0 International License (CC BY 4.0):

[https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)

Photo attribution: Brumi-2021 — Backfire Helix / Discovery Dish project.

Digitelektro's original files retain their existing GPL-3.0 license. DominiqueAu91's reference project retains its CC0 licensing and attribution.

Existing source comments, original attribution, and upstream license files are preserved.
