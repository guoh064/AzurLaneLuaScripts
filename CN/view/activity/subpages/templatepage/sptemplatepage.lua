local slot0_0
slot0_0 = class("SpTemplatePage", import(".PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.buildBtn = slot0.bg:Find("build_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot4
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1 = slot0_1.activity:getConfig("config_client").linkPoolActID

	if not slot1 then
		pg.TipsMgr.GetInstance():ShowTips("未配置linkPoolActID！！！")
	else
		slot2 = getProxy(ActivityProxy):getActivityById(slot1)

		if slot2 and not slot2:isEnd() then
			local slot5_1, slot6_1
			slot5_1 = true

			setActive(slot0_1.buildBtn, slot5_1)

			slot4 = pg.activity_template[slot1].config_client.id
			slot5_1 = slot4 and slot4 or BuildShipScene.PROJECTS.SPECIAL
			slot6_1 = {
				BuildShipScene.PROJECTS.SPECIAL,
				BuildShipScene.PROJECTS.LIGHT,
				BuildShipScene.PROJECTS.HEAVY,
				BuildShipScene.PROJECTS.ACTIVITY
			}

			onButton(slot0_1, slot0_1.buildBtn, function ()
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
					page = BuildShipScene.PAGE_BUILD,
					projectName = slot6_1[slot5_1]
				})
			end, SFX_PANEL)

			return
		end

		setActive(slot0_1.buildBtn, false)
	end
end

return slot0_0
