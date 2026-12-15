slot0 = class("TWCelebrationPage3", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0:findTF("AD")
	slot0.getBtn = slot0:findTF("AD/get_btn")
	slot0.gotBtn = slot0:findTF("AD/got_btn")
	slot0.battleBtn = slot0:findTF("AD/battle_btn")
	slot0.mask = slot0:findTF("AD/mask")
	slot0.finished = slot0:findTF("AD/finished")
	slot0.unfinished = slot0:findTF("AD/unfinished")
	slot0.progress = slot0:findTF("AD/progress")
end

slot0.OnFirstFlush = function(slot0)
	LoadImageSpriteAsync(slot0:GetBgImg(), slot0.bg)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot7, slot8, slot9, slot10, slot3_1, slot4_1, slot5_1
	slot1 = slot0_1.activity:getConfig("config_data")[1]
	slot2 = getProxy(TaskProxy)
	slot3_1 = slot2:getTaskById(slot1)

	if not slot3_1 then
		slot3_1 = slot2:getFinishTaskById(slot1)
		slot3_1 = slot3_1 or Task.New({
			id = slot1
		})
	end

	slot4_1 = slot3_1:isFinish()
	slot5_1 = slot3_1:isReceive()
	slot8 = slot3_1 and slot4_1 and not slot5_1

	setActive(slot0_1.getBtn, slot8)

	slot8 = slot3_1 and slot5_1

	setActive(slot0_1.gotBtn, slot8)

	slot8 = slot3_1 and slot5_1

	setActive(slot0_1.mask, slot8)

	slot8 = slot3_1 and not slot4_1

	setActive(slot0_1.battleBtn, slot8)

	slot8 = slot3_1 and slot4_1

	setActive(slot0_1.finished, slot8)
	setActive(slot0_1.unfinished, slot3_1 and not slot4_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot3_1 and slot4_1 and not slot5_1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot3_1)
		end
	end, SFX_PANEL)

	slot7 = pg.task_data_template[slot1].target_id
	slot8 = slot7[1]
	slot9 = slot7[2]
	slot10 = 0

	for slot16, slot17 in pairs(getProxy(FleetProxy):getData()) do
		if slot17:getShipCount() == slot9 then
			slot10 = math.max(slot10, slot17:avgLevel())
		end
	end

	slot0_1.progress:GetComponent(typeof(Slider)).value = slot10 / slot8

	if not slot4_1 and slot8 <= slot10 then
		slot0_1:emit(ActivityMediator.SHARE_TASK_DONE, slot1)
	end
end

return slot0
