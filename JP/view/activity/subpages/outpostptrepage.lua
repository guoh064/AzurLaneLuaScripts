local slot0_0, slot1_0
slot0_0 = class("OutPostPtRePage", import(".TemplatePage.NewFrameTemplatePage"))
slot1_0 = {
	16851,
	16852,
	16853,
	16854
}

slot0_0.OnInit = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6_1
	slot0_0.super.OnInit(slot0_1)

	slot0_1.bg = slot0_1._tf:Find("AD")
	slot0_1.switchBtn = slot0_1._tf:Find("AD/switcher/switch_btn")
	slot0_1.bar = slot0_1._tf:Find("AD/switcher/phase2/Image/bar")
	slot0_1.displayBtn = slot0_1._tf:Find("AD/display_btn")
	slot0_1.gotTag = slot0_1._tf:Find("AD/switcher/phase2/Image/got")
	slot2 = slot0_1.displayBtn:Find("Image2")
	slot3, slot4 = slot0_1:GetActTask()
	slot5 = slot3 and slot3:isReceive() and slot4

	setActive(slot0_1.displayBtn:Find("Image1"), not slot5)
	setActive(slot2, slot5)

	slot6_1 = nil

	onButton(slot0_1, slot0_1.displayBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity",
			targetId = slot6_1
		})
	end)
end

slot0_0.GetActTask = function(slot0)
	local slot1, slot2, slot3, slot4, slot9, slot10
	slot1 = slot1_0
	slot2 = getProxy(TaskProxy)
	slot3 = nil
	slot4 = false

	for slot8 = #slot1, 1, -1 do
		slot9 = slot1[slot8]
		slot10 = slot2:getTaskById(slot9)
		slot10 = slot10 or slot2:getFinishTaskById(slot9)

		if slot10 then
			slot3 = slot10

			if slot8 == #slot1 then
				slot4 = true
			end

			break
		end
	end

	return slot3, slot4
end

return slot0_0
