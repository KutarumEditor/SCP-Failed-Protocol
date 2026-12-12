CURRENT_TASKS = CURRENT_TASKS or {}

hook.Add( "FPHUD", "TasksHUD", function()
    if #CURRENT_TASKS == 0 then return end

    --draw.SimpleTextOutlined( "TASKS:", "HUDNormal", ScreenScale( 8 ), ScreenScale( 12 ), clr, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, 1, color_black )
    for i, v in ipairs( CURRENT_TASKS ) do
        local clr = Color( 230, 230, 230)
        if v.contract then
            clr = Color( 231, 174, 16)
        end

        draw.SimpleTextOutlined( "⬩ "..v.text, "HUDMedium", ScreenScale( 10 ), ScreenScale( 10 ) * i, clr, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, 1, color_black )
    end
end )

net.Receive( "FPSyncClassTasks", function()
    local tbl, new_tbl = net.ReadTable(), {}

    for i, v in ipairs( tbl ) do
        new_tbl[#new_tbl+1] = {
            text = v,
            contract = false,
        }
    end

    CURRENT_TASKS = new_tbl
end )