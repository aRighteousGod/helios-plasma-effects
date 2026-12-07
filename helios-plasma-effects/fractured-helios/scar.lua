-- Staged data-stage factory. Pass the containing graphics directory, including its trailing slash.
-- Extend the returned prototypes and append on_impact to the paired explosion's effects.
return function(graphics, suffix)
    local name="ei-plasma-fractured-helios-scar"..(suffix or "")
    local cold=table.deepcopy(data.raw.corpse["huge-scorchmark-tintable"])
    cold.name=name.."-cold"
    cold.use_tile_color_for_ground_patch_tint=false
    cold.ground_patch={{filename=graphics.."fractured-helios-cold.png", width=1760,height=1760,scale=0.5,frame_count=1}}
    cold.ground_patch_higher=nil
    cold.ground_patch_decay=nil
    local handoff={
        -- The native start trigger gives the cooling animation 120 four-tick poses.
        type="delayed-active-trigger",name=name.."-handoff",delay=480,
        action={type="direct",action_delivery={type="instant",source_effects={
            {type="create-entity",entity_name=cold.name,check_buildability=true}
        }}}
    }
    local hot={
        type="explosion",name=name,flags={"not-on-map"},hidden=true,render_layer="ground-patch-higher2",
        -- The settled ground patch has zero elevation. Explosion prototypes default to one tile.
        height=0,
        scale=1,scale_initial=1,scale_end=1,scale_animation_speed=false,
        animations={{layers={
        {
            width=550, height=550, scale=1.6, shift={0.0, 0.0},
            line_length=4, lines_per_file=2, frame_count=120, animation_speed=0.25,
            run_mode="forward", repeat_count=1, draw_as_glow=false,
            filenames={
                graphics .. "fractured-helios-scar-glass-01.png",
                graphics .. "fractured-helios-scar-glass-02.png",
                graphics .. "fractured-helios-scar-glass-03.png",
                graphics .. "fractured-helios-scar-glass-04.png",
                graphics .. "fractured-helios-scar-glass-05.png",
                graphics .. "fractured-helios-scar-glass-06.png",
                graphics .. "fractured-helios-scar-glass-07.png",
                graphics .. "fractured-helios-scar-glass-08.png",
                graphics .. "fractured-helios-scar-glass-09.png",
                graphics .. "fractured-helios-scar-glass-10.png",
                graphics .. "fractured-helios-scar-glass-11.png",
                graphics .. "fractured-helios-scar-glass-12.png",
                graphics .. "fractured-helios-scar-glass-13.png",
                graphics .. "fractured-helios-scar-glass-14.png",
                graphics .. "fractured-helios-scar-glass-15.png"
            }
        },
        {
            width=330, height=330, scale=2.666666666666667, shift={0.0, 0.0},
            line_length=4, lines_per_file=2, frame_count=120, animation_speed=0.25,
            run_mode="forward", repeat_count=1, draw_as_glow=true,
            filenames={
                graphics .. "fractured-helios-scar-glow-01.png",
                graphics .. "fractured-helios-scar-glow-02.png",
                graphics .. "fractured-helios-scar-glow-03.png",
                graphics .. "fractured-helios-scar-glow-04.png",
                graphics .. "fractured-helios-scar-glow-05.png",
                graphics .. "fractured-helios-scar-glow-06.png",
                graphics .. "fractured-helios-scar-glow-07.png",
                graphics .. "fractured-helios-scar-glow-08.png",
                graphics .. "fractured-helios-scar-glow-09.png",
                graphics .. "fractured-helios-scar-glow-10.png",
                graphics .. "fractured-helios-scar-glow-11.png",
                graphics .. "fractured-helios-scar-glow-12.png",
                graphics .. "fractured-helios-scar-glow-13.png",
                graphics .. "fractured-helios-scar-glow-14.png",
                graphics .. "fractured-helios-scar-glow-15.png"
            }
        }
        }}},
        created_effect={type="direct",action_delivery={type="delayed",delayed_trigger=handoff.name}}
    }
    return require("__helios-plasma-effects__.lib.scar_handoff")(cold,handoff,hot)
end
