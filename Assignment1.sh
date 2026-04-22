# =========================
# Step 1 – Antibody fragment (8JYR) interface setup
# (Original “first code” version)
# =========================

reinitialize

# Load structure
fetch 8jyr, async=0
remove solvent

# Clean view
bg_color white
hide everything, all
show cartoon, all
util.cbc

# ---- IMPORTANT ----
# Run this once to see chain IDs in the PyMOL log:
# get_chains
#
# Then set these two lines based on your output:
# Example: antibody heavy+light might be H+L, and antigen might be A
select Ab, chain H+L
select Ag, chain A

# Surface on antigen (HER2)
show surface, Ag
set transparency, 0.35, Ag

# Interface residues (within 4 Å)
select Ab_iface, byres (Ab within 4 of Ag)
select Ag_iface, byres (Ag within 4 of Ab)

# Show interface residues as sticks
show sticks, Ab_iface or Ag_iface
set stick_radius, 0.18, Ab_iface or Ag_iface
color yellow, Ab_iface
color orange, Ag_iface

# Optional: make everything else a bit muted
color gray70, (all and not (Ab_iface or Ag_iface)) and name C*

# Nice measurement visuals (you'll pick the atom pairs manually)
set dash_width, 3
set dash_gap, 0.25
set label_size, 18

# Helpful camera positioning
orient Ag
zoom (Ab_iface or Ag_iface), 10

# Ray-trace & save images (two views)
set ray_opaque_background, off
ray 1600,1200
png 8JYR_interface_view1.png, dpi=300

turn y, 90
ray 1600,1200
png 8JYR_interface_view2.png, dpi=300

# Save session
save 8JYR_step1_session.pse
