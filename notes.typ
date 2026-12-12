#import "format.typ": conf

#show: conf

#align(center)[
  #text(size: 2em, weight: "bold")[Circuit Lab] \
  #v(8pt)
  #text(size: 1.5em, weight: "medium")[Sheldon Black Team] \
  #v(4pt)
  #text(size: 1em)[2026-2027] \
]

#outline(title: "Table of Contents", indent: 1.5em)

#pagebreak()

#let inp = "input"
#let out = "output"

= Amplifiers and Active Devices

== Electronic Circuits
Electronic circuits differ from standard electric circuits in that they allow some means of control over the flow of electric charges. This comes in the form of another electrical, either a _voltage_ or a _current_.
#grid(
  [=== Passive Devices
    Incapable of conrolling current by means of another electrical signal. This includes resistors, capacitors, inductors, transformers, and diodes.],
  [=== Active Devices
    A circuit component with the ability to electrically control electric charge flow. All electronic circuits have at least one active device],
)
Devices that utilize static voltage as a controlling signal are considered _voltage-controlled_ devices. Conversely, devices that utlize static currents are known as _current-controlled_. Transistors can be both.

== Conversation of Energy
#grid(
  align: horizon,
  [Due to the Law of Conversation of Energy, amplifiers require an external power source to modify and amplify their input. Like all machines, the efficiency of this conversion is limited to 100%, with most amplifiers losing vast quantities of energy to heat.],
  image("Images/AmplifierExternalPowerSource.webp"),
)

== Amplifier Gain
Amplifiers increase the magnitude of an input signal. Amplifier gain quantities this increase a ratio between the output and input signals.
#grid(
  align: center + horizon,
  columns: (1fr, 1fr, 1fr),
  $
    A_P & = P_out/ P_inp
  $,
  $
    P_out & = A_P P_inp
  $,
  $
    P_inp & = P_out/ A_P
  $,
)

=== Total Gain
#grid(
  columns: (1.5fr, 1fr),
  align: horizon,
  [The overall gain of consecutive amplifiers is equal to the product of their individual gains],
  $ A_"total" = product A_i $,
)

=== AC vs DC
Amplifiers operate differently depending on the type of the input signal (AC or DC). A summary of gain definitions is as follows:

#let gainFormula(unit, pre: "", post: "", fn: "") = {
  $ A_(unit post) = fn (pre unit_out) / (pre unit_inp) $
}

#table(
  columns: (auto, 1fr, 1fr),
  inset: 12pt,
  "", "DC gains", "AC gains",
  "Voltage", gainFormula($V$), gainFormula($V$, pre: $Δ$),
  "Current", gainFormula($I$), gainFormula($I$, pre: $Δ$),
  "Power",
  table.cell(colspan: 2, grid(
    columns: 1,
    grid(
      gainFormula($P$),
      $ A_P = (Δ V_out Δ I_out)/ (Δ V_inp Δ I_inp) $,
    ),
    $ A_P = A_V A_I $,
  )),
)

== Bels

#grid(
  columns: (1.1fr, 1fr),
  align: horizon,
  [While gain ratios are unitless, the bel can used to convenient means of representing power gain (or loss). Unlike most other units, the bel logarithmic],

  grid(
    gainFormula($P$, post: "(ratio)"),
    gainFormula($P$, post: "(Bel)", fn: $log$),
  ),
)

#let nums = range(3, -4, step: -1)
#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  [Gain Ratio], ..nums.map(n => $ #calc.pow(10, n) $),
  [Gain (Bels)], ..nums.map(n => $ #n B $),
)

=== Decibels
Because the bel is often too large of a unit to be used directly, electricians often opt for using the prefix _deci_ to indicate 1/10 increments. $1 B = 10 "dB"$


#let nums = range(3, -4, step: -1)
#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  [Gain Ratio], ..nums.map(n => $ #calc.pow(10, n) $),
  [Gain (Decibels)], ..nums.map(n => $ #(n * 10) "dB" $),
)

=== Gains
#grid(
  columns: (2fr, 1fr),
  align: horizon,
  [The overall gain of consecutive amplifiers (in Bels) is equal to the sum of their individual gains (in Bels)],
  $ A_"total(Bel)" = sum A_(i"(Bel)") $,
)

=== Converting between Bels and Ratios
#grid(
  align: horizon,
  $
    A_"P(Bel)" = log A_"P(ratio)" <==> A_"P(ratio)" = 10^(A_"P(Bel)")
  $,
  $
    A_"P(dB)" = log A_"P(ratio)" <==> A_"P(ratio)" = 10^(A_"P(dB)" / 10)
  $,
)

=== Converting Power Gain to Voltage/Current Gain
Because the bel is a unit of power gain or loss in a system, it doesn't translate directly to voltage or current gains and losses. To compensate for this difference, one must perform the calculations in terms of how much power gain their would be for that amount of voltage or current gain. Remember Joule's law:
#grid(
  align: horizon,
  $ P = E^2 / R $,
  $ P = I^2R $,
)

Converting yields the following equations for Bels
#grid(
  $
    A_"V(Bel)" = 2 log A_"V(ratio)" <==> A_"V(ratio)" 10^(A_"V(Bel)" / 2)
  $,
  $
    A_"I(Bel)" = 2 log A_"I(ratio)" <==> A_"I(ratio)" 10^(A_"I(Bel)" / 2)
  $,
)
and for decibles,
#grid(
  $
    A_"V(Bel)" = 20 log A_"V(ratio)" <==> A_"V(ratio)" 10^(A_"V(Bel)" / 20)
  $,
  $
    A_"I(Bel)" = 20 log A_"I(ratio)" <==> A_"I(ratio)" 10^(A_"I(Bel)" / 20)
  $,
)

== Attenuators

Attenuators are passive devices that wean or _attenuate_ the high level ouput of a signal generator to, for example, to provide a lower level signal for something like the antenna input of a sensitive radio receiver.

#image("Images/constant-impedance-attenuator.webp")

Constant impedance attenuator is matched to source impedance $Z_I$ and load impedance $Z_O$. For radio frequency equipment Z is 50 Ω.

In the case of a stand-alone attenuator, it must be placed in series between the signal source and the load by breaking open the signal path as shown in the figure above. In addition, it must match both the source impedance $Z_I$ and the load impedance $Z_O$, while providing a specified amount of attenuation. In this section we will only consider the special, and most common, case where the source and load impedances are equal.

#image("Images/t-section-and-Π-section-attenuators.webp")

T section and Π section attenuators are common forms.

=== Decibels
#grid(
  columns: (1fr, auto),
  align: horizon,
  [Like amplifiers, attenuators can be cascaded to further weaken signals. Unlike amplifiers, attenuators measure their ratios in terms of input signal over output signal.],
  $ K = V_inp / V_out $,
)

=== T-section Attenuator
#image("Images/t-section-attenuator-resistors-formula.webp")

=== Π-section Attenuator
#image("Images/Π-section-attenuator-resistors-formula.webp")

=== L-section Attenuator
#image("Images/l-section-attenuator-table.webp")

=== Bridged T Attenuator
#image("Images/bridged-t-attenuator-formula.webp")

= Bipolar Junction Transistors (BJT)

== Anatomy

=== Layers
A bipolar transistor consists of a three-layer “sandwich” of doped (extrinsic) semiconductor materials, (a and c) either P-N-P or N-P-N (b and c ). Each layer forming the transistor has a specific name, and each layer is provided with a wire contact for connection to a circuit. The difference between PNP and NPN transistors lays in the proper biasing (polarity) of their operational junctions.

#figure(
  image("Images/bjt-transistor-schematic-symbol.webp"),
  caption: [BJT transistor: (a) PNP schematic symbol, (b) layout, (c) NPN schematic symbol, and (d) layout.],
)

Bipolar transistors servers as current-controlled current _regulators_. They restrict the amount of current passed according to a smaller, controlling current.

The flow of these currents is as follows:

#figure(
  image(
    "Images/direction-of-the-small-and-large-controlled-current-for-pnp-and-npn-transistor.webp",
  ),
  caption: [The direction of the small, controlling current and the large controlled current for (a) a PNP and (b) an NPN transistor.],
)

#table(
  columns: (1fr, 1fr, 1fr),
  [], [NPN], [PNP],

  [Small, controlling current], [Base $-->$ Emitter], [Emitter $-->$ Base],

  [Large, controlled current],
  [Collector $-->$ Emitter],
  [Emitter $-->$ Collector],
)

=== Two Types of Semiconductor Material
Bipolar transistors are called bipolar because the the main flow of the current through them takes place in _two_ types of semiconductor material: P and N.

The controlling current and the controlled current always mesh together through the emitter wire, and their currents flow in the direction of the transistor’s arrow. Without this, the transistors does regulate current properly. The smaller current usually referred as the _base_ current and the larger, the _collector_ current. The emitter current is equal to the sum of the _base_ and _collector_ current, in accordance to Kirchoff's Current Law.

The lack of base current shuts the transistor off (like an open switch), preventing current from flowwing. The presence of a base current turns the transistor on (like an closed switch), allowing a proportional amount of current through the collector.

== BJTs as Switches

Bipolar junction transistors can be used as amplfiers, filters, rectifiers, oscillators, and even switches (Which we'll be focusing on here). This is because a transistor's collector current is proportionally limited by its base current.

To replace a regular switch with a transitor, one much position the collector and emitter where the two switch contacts would usually go. The emitter arrow symbol should also align with the flow of current as in indicated in the figure below (b) using an NPN transitor.

#figure(
  image("Images/03075.png"),
  caption: [(a) mechanical switch, (b) NPN transistor switch, (c) PNP transistor switch],
)

This can also be done using an PNP transistor, as indicated again in the figure above (c). Note that the polarity of the battery was flipped to account for this change. In cases such as these, the choice between NPN and PNP is arbitrary.

To make this circuit actually useful, one could attach a switch between the base and collector wires of the transistor (see figure (a)).

#figure(
  image("Images/03078.webp"),
  caption: [(a) cutoff, lamp off; (b) saturated, lamp on.],
)

=== Cutoff vs Saturated Transistors <Cutoff-Saturated>

If the switch is open as in figure (a), the base of the transistor will be left "floating" or "open", rendering the transistor _cutoff_.

If the switch is closed as in figure (b), current will be able to flow form the base to the emitter via the switch. This allows much greater current flow from the collector to the emitter, lighting up the lamp. This state of maximum current renders the transistor _saturated_.

=== Why Use a Transistor to Regulate Current?

When used in this manner, the switch only needs to handlw the little base current needed to turn the transistor one. This offsets most of the strain onto the transistor, which is typically rated-higher in terms current capacity. This allows even small switches to control massive loads.

What's more, the current-controlling behavior of the transistor allows the use of other components to turn the lamp on or off. The below figures illustrate how solar cells, thermocouples, and even microphones can be used in place of a regular switch.

#grid(
  columns: (1fr, 1fr, 1fr),
  image("Images/Solar Cell BJT.webp"),
  image("Images/Thermocouple BJT.webp"),
  image("Images/Microphone BJT.webp"),
)

As made evident, any sufficient source of DC current may be used to turn on a transitor, and that source of current may only need be but a fraction of the current needed to light up the lamp.
Here, the transistors serves as both a _switch_ and an _amplifier_.

== Active-mode Operation

BJTs don't have to be restricted to the extremes #link(<Cutoff-Saturated>)[*cutoff*] and #link(<Cutoff-Saturated>)[*saturated*]. When a base current enters the transistor, it "opens a gate" for a certain amount of current to travel through the transistor. If the this is between zero and the the maximum allowed by the power supply and load, the transistor will "throttle" the collector current in a mode between cutoff and saturation known as a _active-mode_ operation.

#image("Images/BJT Active-mode.webp")

To better visualize these differences, lets devise an example circuit. “Q” is the standard letter designation for a transistor in a schematic diagram, just as “R” is for a resistor and “C” is for a capacitor. In this circuit, we have an NPN transistor powered by a battery (V1) and controlled by the current through a current source (I1).

The following graph demonstrates the relationship between collector current and collect-emitter voltage for various base currents.

#image("Images/transistors-characteristic-curves.webp")

Notice how it is mostly the base current that determines the resultant collector current. The higher collector-to-emitter voltage points indicate _saturated_ operation, when the collector current is being limited by the base current. The short section where voltage plays a role in collector current (the sloped lines) indicates _active-mode_ operation.

#grid(
  columns: (1fr, auto),
  align: horizon,
  [Because transistors tend to act as current regulators, limiting collector current to a proportion set by the base current, it is useful to express these proportions as standard transistor performance measures. Specifically, the ratio of collector current is to base current is known as the _Beta ratio_.],
  $ β = I_"collector"/ I_"base" $,
)

This ratio is unitless and determined by the transistor's design. For actual transistors, this ration may fluctuate by a factor of 3 within its operating current limits. For theoretical purposes, it is safe to assume a constant β for any given transistor.

== Models

To gain a better idea of how the transistor functions, one can define it in terms of more familiar components.

=== Diode-Resistor Model

#grid(
  columns: (1.5fr, 1fr),
  align: horizon,
  [This model casts the transistor as a combination of diode and rheostat (variable resistor). Current through the base-emitter diode controls the resistance of the collector-emitter rheostat (as implied by the dashed line connecting the two components), thus controlling collector current. An NPN transistor is modeled in the figure shown, but a PNP transistor would be only slightly different (only the base-emitter diode would be reversed).],
  image("Images/elementary-diode-resistor-transistor-model.webp"),
)

This helps illustrates the concept of transistor amplification---how the base current can exert control over the collector current---but miscommuncates the properties of this process. Rather than flattening out after a their brief rise as the collect-emitter voltage increaes, the collector current would be directly proportional to the collect-emitter voltage, resulting in straight line rather than a cut-off (saturation).

=== Current Source Model

#grid(
  columns: (1.5fr, 1fr),
  align: horizon,
  [This model casts the transistor as a combination of a diode and current source, the output of the current source being set at a multiple (β ratio) of the base current. This model is far more accurate in depicting the true input/output characteristics of a transistor: base current establishes a certain amount of collector current, rather than a certain amount of collector-emitter resistance as the first model implies.],
  image("Images/current-source-model-of-transistor.webp"),
)

Due note that using a current source is bit misleading, for the transistor itself will never act as a _source_ of electrical energy, but rather a recipient of an external power supply (similar to an amplifier).

#pagebreak()

== Transistor Biasing Calculations

=== Base Bias Resistor

The simplest biasing applies a base-bias resistor between the base and a base battery VBB. It is convenient to use the existing VCC supply instead of a new bias supply.

#grid(
  columns: (1.5fr, 1fr),
  align: horizon,
  image("Images/base-bias.webp"),

  [Base-bias is not suitable for high emitter currents, as used in power amplifiers. The base-biased emitter current is not temperature stable.],
)
Thermal runaway is the result of high emitter current causing a temperature increase which causes an increase in emitter current, which further increases temperature.

=== Collector-Feedback Bias
#grid(
  columns: (1.5fr, 1fr),
  image("Images/collector-feedback-bias.webp"),
  [Variations in bias due to temperature and beta may be reduced by moving the VBB end of the base-bias resistor to the collector as in the figure below. If the emitter current were to increase, the voltage drop across RC increases, decreasing VC, decreasing IB fed back to the base. This, in turn, decreases the emitter current, correcting the original increase.],
)

=== Emitter-Bias
#grid(
  columns: (1.5fr, 1fr),
  image("Images/emitter-bias.webp"),
  [Inserting a resistor RE in the emitter circuit as in figure below causes degeneration, also known as negative feedback. This opposes a change in emitter current IE due to temperature changes, resistor tolerances, beta variation, or power supply tolerance.],
)

=== Summary

#image("Images/biasing-equations-summary.webp")
