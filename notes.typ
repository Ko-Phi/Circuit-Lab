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
    "A"_"P" & = "P"_out/ "P"_inp
  $,
  $
    "P"_out & = "A"_"P" "P"_inp
  $,
  $
    "P"_inp & = "P"_out/ "A"_"P"
  $,
)

=== Total Gain
#grid(
  columns: (1.5fr, 1fr),
  align: horizon,
  [The overall gain of consecutive amplifiers is equal to the product of their individual gains],
  $ "A"_"total" = product "A"_i $,
)

=== AC vs DC
Amplifiers operate differently depending on the type of the input signal (AC or DC). A summary of gain definitions is as follows:

#let gainFormula(unit, pre: "", post: "", fn: "") = {
  $ "A"_(unit post) = fn (pre unit_out) / (pre unit_inp) $
}

#table(
  columns: (auto, 1fr, 1fr),
  inset: 12pt,
  "", "DC gains", "AC gains",
  "Voltage", gainFormula("V"), gainFormula($"V"$, pre: $Δ$),
  "Current", gainFormula("I"), gainFormula($"I"$, pre: $Δ$),
  "Power",
  table.cell(colspan: 2, grid(
    columns: 1,
    grid(
      gainFormula("P"),
      $ "A"_"P" = (Δ "V"_out Δ "I"_out)/ (Δ "V"_inp Δ "I"_inp) $,
    ),
    $ "A"_"P" = "A"_"V" "A"_"I" $,
  )),
)

== Bels

#grid(
  columns: (1.1fr, 1fr),
  align: horizon,
  [While gain ratios are unitless, the bel can used to convenient means of representing power gain (or loss). Unlike most other units, the bel logarithmic],

  grid(
    gainFormula("P", post: "(ratio)"),
    gainFormula("P", post: "(Bel)", fn: $log$),
  ),
)

#let nums = range(3, -4, step: -1)
#table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  [Gain Ratio], ..nums.map(n => $ #calc.pow(10, n) $),
  [Gain (Bels)], ..nums.map(n => $ #n "B" $),
)

=== Decibels
Because the bel is often too large of a unit to be used directly, electricians often opt for using the prefix _deci_ to indicate 1/10 increments. $1"B" = 10 "dB"$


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
  $ "A"_"total(Bel)" = sum "A"_(i"(Bel)") $,
)

=== Converting between Bels and Ratios
#grid(
  align: horizon,
  $
    "A"_"P(Bel)" = log "A"_"P(ratio)" <==> "A"_"P(ratio)" = 10^("A"_"P(Bel)")
  $,
  $
    "A"_"P(dB)" = log "A"_"P(ratio)" <==> "A"_"P(ratio)" = 10^("A"_"P(dB)" / 10)
  $,
)

=== Converting Power Gain to Voltage/Current Gain
Because the bel is a unit of power gain or loss in a system, it doesn't translate directly to voltage or current gains and losses. To compensate for this difference, one must perform the calculations in terms of how much power gain their would be for that amount of voltage or current gain. Remember Joule's law:
#grid(
  align: horizon,
  $ "P" = "E"^2 / "R" $,
  $ "P" = "I"^2"R" $,
)

Converting yields the following equations for Bels
#grid(
  $
    "A"_"V(Bel)" = 2 log "A"_"V(ratio)" <==> "A"_"V(ratio)" 10^("A"_"V(Bel)" / 2)
  $,
  $
    "A"_"I(Bel)" = 2 log "A"_"I(ratio)" <==> "A"_"I(ratio)" 10^("A"_"I(Bel)" / 2)
  $,
)
and for decibles,
#grid(
  $
    "A"_"V(Bel)" = 20 log "A"_"V(ratio)" <==> "A"_"V(ratio)" 10^("A"_"V(Bel)" / 20)
  $,
  $
    "A"_"I(Bel)" = 20 log "A"_"I(ratio)" <==> "A"_"I(ratio)" 10^("A"_"I(Bel)" / 20)
  $,
)

== Attenuators

Attenuators are passive devices that wean or _attenuate_ the high level ouput of a signal generator to, for example, to provide a lower level signal for something like the antenna input of a sensitive radio receiver.

#image("Images/constant-impedance-attenuator.webp")

Constant impedance attenuator is matched to source impedance $"Z"_"I"$ and load impedance $"Z"_"O"$. For radio frequency equipment Z is 50 Ω.

In the case of a stand-alone attenuator, it must be placed in series between the signal source and the load by breaking open the signal path as shown in the figure above. In addition, it must match both the source impedance $"Z"_"I"$ and the load impedance $"Z"_"O"$, while providing a specified amount of attenuation. In this section we will only consider the special, and most common, case where the source and load impedances are equal.

#image("Images/t-section-and-Π-section-attenuators.webp")

T section and Π section attenuators are common forms.

=== Decibels
#grid(
  columns: (1fr, auto),
  align: horizon,
  [Like amplifiers, attenuators can be cascaded to further weaken signals. Unlike amplifiers, attenuators measure their ratios in terms of input signal over output signal.],
  $ "K" = "V"_inp / "V"_out $,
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

#image("Images/bjt-transistor-schematic-symbol.webp")

Bipolar transistors servers as current-controlled current _regulators_. They restrict the amount of current passed according to a smaller, controlling current.

The flow of these currents is as follows:

#image(
  "Images/direction-of-the-small-and-large-controlled-current-for-pnp-and-npn-transistor.webp",
)

#table(
  columns: (1fr, 1fr, 1fr),
  [], [NPN], [PNP],
  [Large, controlled current],
  [Collector $-->$ Emitter],
  [Emitter $-->$ Collector],

  [Small, controlling current], [Base $-->$ Emitter], [Emitter $-->$ Base],
)

=== Two Types of Semiconductor Material
Bipolar transistors are called bipolar because the the main flow of the current through them takes place in _two_ types of semiconductor material: P and N.

The controlling current and the controlled current always mesh together through the emitter wire, and their currents flow in the direction of the transistor’s arrow. Without this, the transistors does regulate current properly. The smaller current usually referred as the _base_ current and the larger, the _collector_ current. The emitter current is equal to the sum of the _base_ and _collector_ current, in accordance to Kirchoff's Current Law.

The lack of base current shuts the transistor off (like an open switch), preventing current from flowwing. The presence of a base current turns the transistor on (like an closed switch), allowing a proportional amount of current through the collector.
