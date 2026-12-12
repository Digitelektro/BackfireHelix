# Complete 1.7 GHz antenna assembly and reception

[Overview](../README.md) · [Helix and matching](../1-discovery_dish_lhcp_backfire_helix_1_7Ghz_3D/README.md) · [Adapter V0.7](../2-discovery_dish_sawbird_extension_adapter_3D/README.md)

This installation combines Digitelektro's 1.7 GHz LHCP Backfire Helix and reflector PCB, Brumi-2021's custom V0.7 extension adapter, and a Nooelec SAWbird+ GOES LNA on the KrakenRF Discovery Dish.

## Mounting

The helix attaches to the adapter with three M3 fasteners and brass heat-set inserts. Its SMA male PCB feed connects directly to the SAWbird+ GOES input. The adapter fits over the Discovery Dish central feed support tube, measured at approximately 20.0–20.1 mm outer diameter, through its nominal Ø20.3 mm opening. The Discovery Dish's existing clamping mechanism secures the central support tube and allows axial adjustment; it does not directly secure the red adapter. The adapter has no lateral clamping screws, so its mechanical engagement with the support tube must be checked separately for adequate retention.

<a href="pictures/assembled_antenna_1.jpg">
  <img src="pictures/assembled_antenna_1.jpg" alt="Complete red ASA feed and extension assembly" width="600">
</a>

<a href="pictures/assembled_antenna2.jpg">
  <img src="pictures/assembled_antenna2.jpg" alt="Red ASA Backfire Helix installed at the Discovery Dish focus" width="600">
</a>

<a href="pictures/assembled_antenna3.jpg">
  <img src="pictures/assembled_antenna3.jpg" alt="Black ASA Backfire Helix installation" width="600">
</a>

<a href="pictures/assembled_helix_lna.jpg">
  <img src="pictures/assembled_helix_lna.jpg" alt="SAWbird+ GOES installation behind the helix reflector" width="650">
</a>

The following photographs show the central feed support and its existing mechanical clamps, together with the measured tube diameter. Preserve the existing dish hardware and check the final feed position before fine-tuning the match.

### Feed Axial Position (Z-Axis) Adjustment

Optimize the Backfire Helix feed position along the Discovery Dish's central support tube experimentally during initial installation. For Elektro-L3 reception, the satellite's reference carrier (tone), transmitted before or after image transmissions, provides a convenient signal for this adjustment. Move the feed gradually along the dish's Z-axis while monitoring the received reference carrier. Select the position that maximizes the measured signal-to-noise ratio (SNR), keeping receiver gain and other SDR settings unchanged.

In this installation, the best position corresponded to approximately **7.5 cm**, as illustrated by the ruler in the photograph below. This measurement is specific to this installation and the ruler reference shown; it is not a universal focal distance or general Discovery Dish specification. The exact physical measurement endpoints are not documented.

<a href="pictures/assembled_antenna4.jpg">
  <img src="pictures/assembled_antenna4.jpg" alt="Installation-specific axial position indicated by the ruler" width="650">
</a>

Once the optimum position is found, secure the Discovery Dish's existing support-tube clamp and verify alignment. Check the adapter-to-tube retention independently.

<a href="pictures/assembled_antenna5.jpg">
  <img src="pictures/assembled_antenna5.jpg" alt="Discovery Dish central feed support and existing clamping hardware" width="650">
</a>

<a href="pictures/diameter_lna_extensor_tube.jpg">
  <img src="pictures/diameter_lna_extensor_tube.jpg" alt="Central tube diameter measurement" width="650">
</a>

## Elektro-L3 LRIT Reception Test

The following results are Brumi-2021's practical reception observations, not a controlled antenna-gain characterization.

| Test item | Configuration or observation |
| --- | --- |
| Receiver | Airspy Mini |
| LNA power | External DC bias injector |
| Software | SatDump v1.2.2 |
| Reception frequency | 1691 MHz |
| Average demodulator SNR | Approximately 7.7 dB |
| Decoder status | Successful Viterbi and deframer synchronization |

<a href="pictures/satdump_real_rececption_test.jpg">
  <img src="pictures/satdump_real_rececption_test.jpg" alt="SatDump Elektro-L3 LRIT reception test" width="800">
</a>

Similar practical LRIT sensitivity was observed with the Airspy Mini and an **RTL-SDR Blog V4**. The RTL-SDR Blog V4's integrated bias-T supplied DC power to the Nooelec SAWbird+ GOES LNA through the coaxial cable, eliminating the separate external DC bias injector used in the Airspy Mini test setup. This observation is not a calibrated receiver noise-figure comparison.

For this reception configuration, the optional Sysmocom L-band filter and approximately 40 cm pre-LNA coaxial cable were removed. The SAWbird+ GOES was connected directly to the antenna SMA feed. The V0.7 adapter should not be assumed to accommodate the complete Sysmocom filter through its approximately Ø45 mm opening.

An estimated **approximately 3 dB received-SNR improvement** was observed compared with the original linearly polarized KrakenRF Discovery Dish L-band feed. This is a practical system comparison, **not a calibrated measurement of antenna gain**. Polarization, matching, feed position, pre-LNA losses, and reception conditions can all affect the result; the observation does not isolate their individual contributions.

## Attribution

Original helix and reflector PCB: [Digitelektro / BackfireHelix](https://github.com/Digitelektro/BackfireHelix). Adapter design reference: [DominiqueAu91's independent parametric project](https://github.com/DominiqueAu91/Parametric-Backfire-Helix-Feed-for-the-Discovery-Dish). V0.7 adaptation, prototype assembly, and reception testing: Brumi-2021. See the [credits and licensing](../README.md#credits-and-licensing).
