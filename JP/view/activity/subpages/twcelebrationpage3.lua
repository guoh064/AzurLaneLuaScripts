slot0 = class("TWCelebrationPage3", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.getBtn = slot0._tf:Find("AD/get")
	slot0.gotBtn = slot0._tf:Find("AD/got")
	slot0.share = slot0._tf:Find("AD/share")
	slot0.mask = slot0._tf:Find("AD/mask")
	slot0.finished = slot0._tf:Find("AD/finished")
	slot0.unfinished = slot0._tf:Find("AD/unfinished")
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot8, slot3_1, slot4_1, slot5_1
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

	setActive(slot0_1.mark, slot8)

	slot8 = slot3_1 and not slot4_1

	setActive(slot0_1.share, slot8)

	slot8 = slot3_1 and slot4_1

	setActive(slot0_1.finished, slot8)
	setActive(slot0_1.unfinished, slot3_1 and not slot4_1)
	onButton(slot0_1, slot0_1.share, function ()
		slot0_1:share()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot3_1 and slot4_1 and not slot5_1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot3_1)
		end
	end, SFX_PANEL)
end

slot0.share = function(slot0)
	slot0:initShare()
end

slot0.initShare = function(slot0)
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("TWCelebrationShare", false, function (slot0)
		SetParent(slot0, GameObject.Find("UICamera"):GetComponent(typeof(Camera)).transform:GetChild(0), false)
	end)
end

return slot0
