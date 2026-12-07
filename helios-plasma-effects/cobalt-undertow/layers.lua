return function(root)
local function single(light)
    return {
        filename=root .. (light and "cobalt-undertow-flight-glow.png" or "cobalt-undertow-flight.png"),
        width=128, height=128, line_length=16, frame_count=192,
        direction_count=1, animation_speed=1, scale=0.5, shift={0,0}, priority="high", draw_as_light=light,
    }
end
local function blast(light)
    local files={}
    for index=1,24 do
        files[index]=root .. "cobalt-undertow-impact-" .. string.format("%02d",index) .. (light and "-glow.png" or ".png")
    end
    return {
        filenames=files, width=light and 275 or 550, height=light and 275 or 550, lines_per_file=2, line_length=4,
        frame_count=192, animation_speed=1, scale=light and 3.2 or 1.6, shift={0,0},
        run_mode="forward", repeat_count=1, draw_as_light=light,
    }
end
return {flight={layers={single(false),single(true)}},explosion={animations={{layers={blast(false),blast(true)}}}, height=0,
    scale=1, scale_initial=1, scale_end=1, scale_deviation=0,
    scale_in_duration=0, scale_out_duration=0, scale_animation_speed=false}}
end
