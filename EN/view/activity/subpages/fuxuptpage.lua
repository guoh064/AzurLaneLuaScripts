local slot0_0
slot0_0 = class("FuxuPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_0.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.bg

	onButton(slot0_1, slot3:Find("build_btn"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			projectName = BuildShipScene.PROJECTS.HEAVY
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetLevelProgress()
	slot4, slot5, slot6 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot1)
	setText(slot0.progress, (slot6 >= 1 and setColorStr(slot4, "#df9e38") or slot4) .. "/" .. slot5)

	slot7, slot8 = nil

	if slot0.activity:getConfig("config_client") ~= "" then
		slot7 = slot0.activity:getConfig("config_client").linkActID

		if slot7 then
			slot8 = getProxy(ActivityProxy):getActivityById(slot7)
		end
	end

	if slot7 and not slot8 or slot8 and slot8:isEnd() then
		setActive(slot0.battleBtn, false)
		setActive(slot0.bg:Find("build_btn"), false)
	end
end

return slot0_0
