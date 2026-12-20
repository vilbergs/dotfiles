# Fjara for Slack

Slack's custom theme takes four colours: System navigation, Selected items,
Presence indication, Notifications. Slack picks its own text colours.
Preferences → Appearance → Custom theme → Import theme → "Paste your legacy
theme colors" → Apply. Then set Window gradient to solid colour and leave
Darker sidebars off. Colour mode Dark.

Fjara dark (black sand): paper for navigation, an ink fill for the selected item
(Fjara's one solid block), mosi for presence, eldur-600 for notifications: Slack sets white text on that colour, and the 400 step only reaches 2.4:1, so the badge takes the darker step that holds 4.5:1.

    #131516,#E8E9E7,#91A887,#AD3619

Quieter selected item, if the ink block is too loud in Slack's rendering (basalt-800, a `line` tone):

    #131516,#393D3E,#91A887,#AD3619

Ryð dark (burnt iron), to match the wallpaper's warmth:

    #1D1105,#F3E5D7,#79ACA0,#8E2D00

Legacy eight- and ten-colour strings still import; Slack keeps positions 1, 3, 7 and 8.
