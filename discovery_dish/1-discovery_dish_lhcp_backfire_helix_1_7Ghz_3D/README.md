# Helix construction and impedance matching

[Overview](../README.md) · [Adapter V0.7](../2-discovery_dish_sawbird_extension_adapter_3D/README.md) · [Complete installation](../3-discovery_dish_assembled_antenna/README.md)

## Construction

This build uses Digitelektro's original LHCP Backfire Helix for approximately 1.7 GHz. The [original L-band STL](../../stl/lhcp_backfire_helix_1_7Ghz.STL) was reused without modification, with the original circular reflector PCB design ([Gerbers](../../gerber/BackfireHelix1.7GhzReflector.zip)). Dish reflection reverses circular polarization, so the LHCP feed is used to receive RHCP satellite signals through the dish.

| Feature | Build specification |
| --- | --- |
| Turns | 6 |
| Pitch angle | 14° |
| Helix centerline diameter | Approximately 46.8 mm |
| Axial pitch per turn | Approximately 36.6 mm |
| Copper wire diameter | 1.25 mm |
| Circular PCB reflector diameter | 42.6 mm |

The pitch follows approximately `p = π × D × tan(14°)`. Two antennas were assembled and tested: one in black ASA and one in red ASA. The SMA female connector was replaced with a compatible 50 Ω SMA male PCB connector for direct attachment to the LNA. See the [connector notes](../2-discovery_dish_sawbird_extension_adapter_3D/README.md#sma-feed-and-lna).

<a href="pictures_VNA_VSWR_tuning_match_antenna/Printed_backfire_helix_1_7Ghz_part.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/Printed_backfire_helix_1_7Ghz_part.jpg" alt="Red ASA scaffold before wire installation" width="600">
</a>

<a href="pictures_VNA_VSWR_tuning_match_antenna/Printed_backfire_helix_1_7Ghz_part_with_wire.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/Printed_backfire_helix_1_7Ghz_part_with_wire.jpg" alt="Red ASA scaffold with copper helix installed" width="600">
</a>

<a href="pictures_VNA_VSWR_tuning_match_antenna/feed_antenna.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/feed_antenna.jpg" alt="Circular reflector PCB and SMA male feed" width="650">
</a>

For the mechanical dimensions and PCB hole pattern of a comparable SMA male connector, see the external [Amphenol RF 901-9895-RFX commercial datasheet](https://www.mouser.es/datasheet/3/59/5/C901_9895_RFX.pdf). The connector installed in this build was purchased from AliExpress and is not confirmed to be a genuine Amphenol part.

## Feed matching and measured impedance

Digitelektro's original arrangement uses a short copper strip together with the initial conductor section close to the PCB reflector. Strip dimensions, conductor spacing, and the surrounding geometry affect the input impedance. This is a **distributed reactive matching structure**: it should not automatically be described as a conventional quarter-wave transformer or reduced to a single lumped capacitor or inductor.

Both assembled antennas initially exhibited approximately 25–30 Ω resistance plus capacitive reactance before fine-tuning. One measurement was approximately:

```text
Zin = 27 - j25 Ω at 1690 MHz
```

At that frequency, the reactance corresponds to an equivalent series capacitance of approximately 3.8 pF, from `C = 1 / (2πf |X|)`. This is only a single-frequency equivalent of the measured reactive component, not a physical capacitor or a complete model of the matching structure.

**This is the input impedance of the assembled antenna and feed-matching geometry at the measurement reference plane, not the intrinsic impedance of the isolated helix.** The original project's general helix-impedance discussion should not be confused with these measurements of completed assemblies.

<a href="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_1.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_1.jpg" alt="Matching strip and initial conductor on the red assembly" width="650">
</a>

<a href="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_2.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_2.jpg" alt="Matching geometry on the black assembly" width="650">
</a>

<a href="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_3.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_3.jpg" alt="Photographic details of feed matching adjustments" width="650">
</a>

## VNA procedure and operating position

Rough matching can be performed on the workbench, adjusting the strip and the first conductor section in small steps. Final fine-tuning should be done with the antenna installed in its operating position at the parabolic dish focus: the dish, feed support, nearby conductors, and installed geometry can affect the result. Check the focal position as part of the complete installation.

Calibrate the VNA with suitable open, short, and load standards at the end of the measurement cable, as close as practical to the antenna SMA feed. Record the calibration reference plane, cable arrangement, and frequency. The LNA should be disconnected for passive antenna impedance measurements.

An additional coaxial cable inserted after calibration moves the effective reference plane. Even a lossless line transforms complex impedance according to its electrical length; loss also reduces the reflected signal and can make measured return loss or VSWR appear better. Added adapters and cable movement can introduce further error. Recalibrate at the new antenna connection, or use characterized cable de-embedding; a simple port extension corrects electrical delay but does not by itself remove every cable or connector error.

The following photographs document measurements with the antenna installed and a separate arrangement using approximately 4 m of cable. Compare them only with their reference planes and cable losses understood. No final verified VSWR value is asserted here.

<a href="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_placed_inside_parabolic_4.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_placed_inside_parabolic_4.jpg" alt="VNA display with the antenna installed in the dish" width="800">
</a>

<a href="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_placed_inside_parabolic_with_4m_cable_5.jpg">
  <img src="pictures_VNA_VSWR_tuning_match_antenna/match_antenna_placed_inside_parabolic_with_4m_cable_5.jpg" alt="VNA display with the installed antenna and approximately 4 m cable" width="800">
</a>

## Attribution

Helix scaffold, reflector PCB, and original matching arrangement: [Digitelektro / BackfireHelix](https://github.com/Digitelektro/BackfireHelix). Assemblies and practical testing: Brumi-2021. The original project files retain their [GPL-3.0 license](../../LICENSE). All 21 original project photographs by Brumi-2021 are released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Photo attribution: Brumi-2021 — Backfire Helix / Discovery Dish project. See the [credits and licensing](../README.md#credits-and-licensing).
