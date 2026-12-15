slot0 = class("WakabaChrisSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0.OnUpdateFlush = function(slot0)
	local slot1_1, slot2_1, slot3_1
	slot0.nday = slot0.activity.data3
	slot1_1 = {}
	slot2_1 = slot0.activity:getConfig("config_client").story
	slot3_1 = pg.NewStoryMgr.GetInstance()

	for slot7_1 = 1, slot0.nday do
		if checkExist(slot2_1, {
			slot7_1
		}, {
			1
		}) and not slot3_1:IsPlayed(slot2_1[slot7_1][1]) then
			table.insert(slot1_1, function (slot0)
				slot3_1:Play(slot2_1[slot7_1][1], slot0)
			end)
		end
	end

	seriesAsync(slot1_1, function ()
		print("story play number", #slot1_1)
	end)
	setText(slot0.dayTF, slot0.nday .. "/" .. #slot0.taskGroup)
	slot0.uilist:align(#slot0.taskGroup[slot0.nday])
end

return slot0
