local slot0_0
slot0_0 = class("MaidAzurlanePage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	local slot3
	slot0_0.super.OnFirstFlush(slot0)

	slot3 = slot0.bg

	onButton(slot0, slot3:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.maid_task_tips1.tip
		})
	end, SFX_PANEL)

	slot3 = slot0.bg

	onButton(slot0, slot3:Find("ClickIron"), function ()
		slot0 = Context.New()

		SCENE.SetSceneInfo(slot0, SCENE.NEWYEAR_BACKHILL_2022)
		slot0:addChild(Context.New({
			mediator = BuildingUpgradeMediator,
			viewComponent = BuildingCafeUpgradeLayer,
			data = {
				buildingID = 18,
				isLayer = true
			}
		}))
		pg.m02:sendNotification(GAME.LOAD_SCENE, {
			context = slot0
		})
	end, SFX_PANEL)

	slot3 = slot0.bg

	onButton(slot0, slot3:Find("ClickRoyal"), function ()
		slot0 = Context.New()

		SCENE.SetSceneInfo(slot0, SCENE.NEWYEAR_BACKHILL_2022)
		slot0:addChild(Context.New({
			mediator = BuildingUpgradeMediator,
			viewComponent = BuildingCafeUpgradeLayer,
			data = {
				buildingID = 17,
				isLayer = true
			}
		}))
		pg.m02:sendNotification(GAME.LOAD_SCENE, {
			context = slot0
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, setColorStr(tostring(slot0.nday), "#7B3B2C"))
end

return slot0_0
