slot0 = class("FeastTaskCard")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot2
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.nameTxt = slot0._tf:Find("name/Text"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("desc"):GetComponent(typeof(Text))
	slot0.progressTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))
	slot0.progress = slot0._tf:Find("progress/bar")
	slot0.uilist = UIItemList.New(slot0._tf:Find("awards"), slot0._tf:Find("awards/award"))
	slot0.getBtn = slot0._tf:Find("btns/get")
	slot0.gotBtn = slot0._tf:Find("btns/got")
	slot3 = slot0._tf
	slot0.goBtn = slot3:Find("btns/go")
	slot0.sprites = {
		GetSpriteFromAtlas("ui/feasttask_atlas", "t_frame_1"),
		GetSpriteFromAtlas("ui/feasttask_atlas", "t_frame_2")
	}
	slot0.barSprites = {
		GetSpriteFromAtlas("ui/feasttask_atlas", "t_progress_1"),
		GetSpriteFromAtlas("ui/feasttask_atlas", "t_progress_2")
	}
	slot0.tags = {
		i18n("feast_task_tag_daily"),
		i18n("feast_task_tag_activity")
	}
	slot0.barImg = slot0._tf:Find("progress/bar"):GetComponent(typeof(Image))
	slot0.bgImg = slot0._tf:GetComponent(typeof(Image))
end

slot0.Flush = function(slot0_1, slot1_1)
	local slot2, slot4, slot5, slot6, slot8, slot9, slot12, slot3_1, slot7_1
	slot2 = getProxy(TaskProxy)
	slot3_1 = slot2:getTaskById(slot1_1)
	slot3_1 = slot3_1 or slot2:getFinishTaskById(slot1_1)
	slot4 = slot3_1:IsActRoutineType() and 1 or 2
	slot0_1.nameTxt.text = slot0_1.tags[slot4] .. slot3_1:getConfig("name")
	slot0_1.descTxt.text = slot3_1:getConfig("desc")
	slot0_1.bgImg.sprite = slot0_1.sprites[slot4]
	slot0_1.barImg.sprite = slot0_1.barSprites[slot4]
	slot5 = slot3_1:getProgress()
	slot6 = slot3_1:getConfig("target_num")
	slot0_1.progressTxt.text = slot5 .. "/" .. slot6

	setFillAmount(slot0_1.progress, slot5 / slot6)

	slot7_1 = slot3_1:getConfig("award_display")

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot7_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1.binder, slot2, function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uilist:align(#slot7_1)

	slot8 = slot3_1:isFinish()
	slot9 = slot3_1:isReceive()
	slot12 = slot8 and not slot9

	setActive(slot0_1.getBtn, slot12)
	setActive(slot0_1.gotBtn, slot8 and slot9)
	setActive(slot0_1.goBtn, not slot8)
	onButton(slot0_1.binder, slot0_1.getBtn, function ()
		slot0_1.binder:emit(FeastMediator.ON_SUBMIT, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1.binder, slot0_1.goBtn, function ()
		slot0_1.binder:emit(FeastMediator.ON_GO, slot3_1)
	end, SFX_PANEL)
end

slot0.Dispose = function(slot0)
	slot0.sprites = nil
	slot0.barSprites = nil
end

return slot0
