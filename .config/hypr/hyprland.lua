------------------
---- MONITORS ----
------------------

require("lua/monitor")
-- require("lua/monitor-mirror")

---------------------
---- MY PROGRAMS ----
---------------------

Progs = require("lua/programs")

-------------------
---- AUTOSTART ----
-------------------

require("lua/autostart")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("AQ_DRM_DEVICES", "/dev/dri/amd-igpu:/dev/dri/nvidia-dgpu")

-----------------------
---- LOOK AND FEEL ----
-----------------------

require("lua/visuals")

---------------
---- INPUT ----
---------------

require("lua/inputs")

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

require("lua/windowrules")

---------------------
---- KEYBINDINGS ----
---------------------

require("lua/keybinds")

-----------------
---- PLUGINS ----
-----------------
--
--
-- ------------
-- --- Avro ---
-- ------------
--
-- hl.env("XMODIFIERS", "@im=fcitx")


-- For Noctalia Color templates
require("noctalia").apply_theme()
