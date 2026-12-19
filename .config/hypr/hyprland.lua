mod="SUPER"
hl.monitor({
  output="DP-5",
  mode="3840x2160@120",
  position="1920x0",
  scale=1.5,
})
hl.monitor({
  output="DP-4",
  -- mode="2880x1620@120",
  -- mode="3200x1800@120",
  mode="1920x1080@260",
  position="0x0",
  scale=1,
})
hl.monitor({
  output="HDMI-A-1",
  mode="1920x1080@60",
  position="0x0",
  scale=1,
})
hl.on("hyprland.start", function ()
  hl.exec_cmd("mullvad connect")
  hl.exec_cmd("nmcli device disconnect wlan0")
  hl.exec_cmd("hyprctl setcursor Adwaita 22")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("qs")
  hl.exec_cmd("codium")
  hl.exec_cmd("kitty")
  hl.exec_cmd("pipewire")
  hl.exec_cmd("wireplumber")
  hl.exec_cmd("pipewire-pulse")
end)
hl.env("XCURSOR_SIZE","24")
hl.env("HYPRCURSOR_SIZE","24")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("NVD_BACKEND", "direct")
hl.env("__NV_DISABLE_EXPLICIT_SYNC", "0")
hl.config({
  animations = {
    enabled = false,
  },
  misc = {
    font_family = "JetBrainsMono Nerd Font",
  },
  general={
    gaps_in="0",
    gaps_out="1",
    border_size=3,
    -- V255Zid4IGtmYXR6d255aiB1end1cWp4IGZ3aiAyNDAzMzAg0LggNWgxZjVmLiDQutCw0YbQsNGAINC/0Y/RgtGMINC/0YDQsNCy0YvQuS4
    -- col={active_border={colors={"rgba(5c1a5aaa)","rgba(137a7faa)"},angle=45},inactive_border={colors={"rgba(595959aa)"}}},
    -- col={active_border={colors={"rgba(137a7faa)"}}},
    -- col={active_border={colors={"rgba(5c1a5aaa))"}}},
    -- col={active_border={colors={"rgba(240330aa)"}}},
    -- col={active_border={colors={"rgba(dd7878aa)"}}},
    col={active_border={colors={"rgba(ccd0daaa)"}}},
    layout = "dwindle",
  },
  input={
    kb_layout="gb,ru",
    kb_variant=",phonetic",
    kb_options="grp:win_space_toggle",
    accel_profile="flat",
    sensitivity=-0.25,
    repeat_delay=200,
    repeat_rate=60
  },
  xwayland={
   force_zero_scaling=true, 
   enabled = true
  },
  render={
    cm_auto_hdr = 0,
  },
})
for sp=1,9 do
	hl.bind(mod.."+SHIFT+"..sp,hl.dsp.focus({workspace=sp}))
end
hl.bind(mod.."+Q",hl.dsp.exec_cmd("kitty"))
hl.bind(mod.."+2",hl.dsp.exec_cmd("firefox"))
hl.bind(mod.."+C",hl.dsp.window.close())
hl.bind(mod.."+M",hl.dsp.exec_cmd("hyprshutdown >/dev/null 2>&1 && hyprshutdown||hyprctl dispatch exit"))
hl.bind(mod.."+E",hl.dsp.exec_cmd("thunar"))
hl.bind(mod.."+V",hl.dsp.window.float(), { mouse = true })
hl.bind(mod.."+1",hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mod.."+4",hl.dsp.exec_cmd("hyprshot -o ~/screenshots -m region --raw|wl-copy"))
hl.bind(mod.."+3",hl.dsp.exec_cmd("hyprshot -o ~/screenshots -m region"))
hl.bind("F7",hl.dsp.exec_cmd("notify-send \"Hyprshot\" \"wrote data on block device $(findmnt -n -o SOURCE -T /home) on filesystem at $HOME/screenshots/full/$(date +%F_%H-%M-%S)_hyprshot.png\" --expire-time=2000 && grim -o \"$(hyprctl monitors -j|jq -r '.[]|select(.focused)|.name\')\" \"/home/$USER/screenshots/full/$(date +%F_%H-%M-%S)_hyprshot.png\""))
hl.bind(mod.."+SHIFT+F",hl.dsp.window.move({workspace="special:space"}))
hl.bind(mod.."+SHIFT+S",hl.dsp.window.move({workspace="special:space3"}))
hl.bind(mod.."+SHIFT+A",hl.dsp.window.move({workspace="special:space2"}))
hl.bind(mod.."+F",hl.dsp.workspace.toggle_special("space"))
hl.bind(mod.."+S",hl.dsp.workspace.toggle_special("space3"))
hl.bind(mod.."+A",hl.dsp.workspace.toggle_special("space2"))
hl.bind(mod.."+H",hl.dsp.focus({direction="left"}))
hl.bind(mod.."+L",hl.dsp.focus({direction="right"}))
hl.bind(mod.."+K",hl.dsp.focus({direction="up"}))
hl.bind(mod.."+J",hl.dsp.focus({direction="down"}))
hl.bind(mod.."+mouse:272",hl.dsp.window.drag(), { mouse = true })
hl.bind(mod.."+mouse:273",hl.dsp.window.resize(), { mouse = true })
hl.bind(mod.."+SHIFT+P", hl.dsp.exec_cmd("hyprctl dispatch dpms on"))
hl.bind(mod.."+SHIFT+L", hl.dsp.exec_cmd("hyprctl dispatch dpms off"))
hl.bind("F11",hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("F12",hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +4%"))
hl.bind("F10",hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -4%"))
hl.bind("F12+F10",hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"))
hl.bind("F9",hl.dsp.exec_cmd("playerctl next"))
hl.bind("F8",hl.dsp.exec_cmd("playerctl previous"))
hl.curve("easeOutQuint",{type="bezier",points={{0.23, 1},{0.32, 1}}})
hl.curve("easeInOutCubic",{type="bezier",points={{0.65, 0.05},{0.36, 1}}})
hl.curve("linear",{type="bezier",points={{0, 0},{1, 1}}})
hl.curve("almostLinear",{type="bezier",points={{0.5, 0.5},{0.75, 1}}})
hl.curve("quick",{type="bezier",points={{0.15, 0},{0.1, 1}}})
hl.curve("easy",{type="spring",mass=1,stiffness=238.1191,dampening=24.21279333})
hl.animation({leaf="global",enabled=true,speed=10,bezier="default"})
hl.animation({leaf="border",enabled=false,speed=5.39,bezier="easeOutQuint"})
hl.animation({leaf="windows",enabled=true,speed=4.79,bezier="default"})
hl.animation({leaf="windowsIn",enabled=false,speed=4.1,spring="easy",style="popin 87%"})
hl.animation({leaf="windowsOut",enabled=false,speed=1.49,bezier="linear",style="popin 87%"})
hl.animation({leaf="fadeIn",enabled=true,speed=1.73,bezier="almostLinear"})
hl.animation({leaf="fadeOut",enabled=true,speed=1.46,bezier="almostLinear"})
hl.animation({leaf="fade",enabled=true,speed=3.03,bezier="quick"})
hl.animation({leaf="layers",enabled=true,speed=3.81,bezier="easeOutQuint"})
hl.animation({leaf="layersIn",enabled=true,speed=4,bezier="easeOutQuint",style="fade"})
hl.animation({leaf="layersOut",enabled=true,speed=1.5,bezier="linear",style="fade"})
hl.animation({leaf="fadeLayersIn",enabled=true,speed=1.79,bezier="almostLinear"})
hl.animation({leaf="fadeLayersOut",enabled=true,speed=1.39,bezier="almostLinear"})
hl.animation({leaf="workspaces",enabled=true,speed=1.94,bezier="almostLinear",style="fade"})
hl.animation({leaf="workspacesIn",enabled=true,speed=1.21,bezier="almostLinear",style="fade"})
hl.animation({leaf="workspacesOut",enabled=true,speed=1.94,bezier="almostLinear",style="fade"})
hl.animation({leaf="zoomFactor",enabled=true,speed=7,bezier="quick"}) 

