local slot0_0
slot0_0 = class("OutPostTaskPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, slot0.nday)
end

slot0_0.PlayStory = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot7
	slot1 = slot0.activity:getConfig("config_client").story
	slot2 = slot0.taskGroup[slot0.nday][1]
	slot3 = slot0.taskGroup[slot0.nday][2]
	slot4 = slot0.taskProxy:getTaskById(slot2)
	slot4 = slot4 or slot0.taskProxy:getFinishTaskById(slot2)
	slot5 = slot0.taskProxy:getTaskById(slot3)
	slot5 = slot5 or slot0.taskProxy:getFinishTaskById(slot3)
	slot6 = 1

	if slot4:getTaskStatus() == 2 and slot5:getTaskStatus() == 2 then
		slot6 = 0
	end

	slot7 = slot0.nday - slot6

	if checkExist(slot1, {
		slot7
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot1[slot7][1])
	end
end

return slot0_0
