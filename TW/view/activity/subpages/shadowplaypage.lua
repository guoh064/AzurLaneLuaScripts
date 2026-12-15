slot0 = class("ShadowPlayPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.getBtn = slot0._tf:Find("AD/get")
	slot0.gotBtn = slot0._tf:Find("AD/got")
	slot0.urlBtn = slot0._tf:Find("AD/url")
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.urlBtn, function ()
		Application.OpenURL(slot0_1.activity:getConfig("config_client"))
	end, SFX_PANEL)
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
	setActive(slot0_1.gotBtn, slot3_1 and slot5_1)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot3_1 and slot4_1 and not slot5_1 then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot3_1)
		end
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
end

return slot0
