local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("OtherWorldMainPage", import(".TemplatePage.PreviewTemplatePage"))
slot1_0 = 0.45
slot2_0 = 0.2
slot3_0 = 1.2

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.effectBlankScreen = slot0.bg:Find("blank_screen_effect")
	slot0.effectOpen = slot0.bg:Find("open_effect")
	slot0.effectBlink = slot0.bg:Find("blink_effect")
	slot0.effectClick = slot0.bg:Find("click_effect")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.skinshopBtn = slot0_1.btnList:Find("skinshop")

	onButton(slot0_1, slot0_1.skinshopBtn, function ()
		slot0_1:PlayClickEffect(slot0_1.skinshopBtn, function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
		end)
	end, SFX_PANEL)

	slot0_1.mountainBtn = slot0_1.btnList:Find("mountain")

	onButton(slot0_1, slot0_1.mountainBtn, function ()
		slot0_1:PlayClickEffect(slot0_1.mountainBtn, function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.OTHERWORLD_BACKHILL)
		end)
	end, SFX_PANEL)

	slot0_1.buildBtn = slot0_1.btnList:Find("build")

	onButton(slot0_1, slot0_1.buildBtn, function ()
		slot0_1:PlayClickEffect(slot0_1.buildBtn, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
				projectName = BuildShipScene.PROJECTS.ACTIVITY
			})
		end)
	end, SFX_PANEL)

	slot0_1.fightBtn = slot0_1.btnList:Find("fight")

	onButton(slot0_1, slot0_1.fightBtn, function ()
		slot0_1:PlayClickEffect(slot0_1.fightBtn, function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.OTHERWORLD_MAP)
		end)
	end, SFX_PANEL)
	slot0_1:PlayOpenEffect()
end

slot0_0.PlayOpenEffect = function(slot0_1)
	setActive(slot0_1.effectBlankScreen, true)
	setActive(slot0_1.effectOpen, false)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		setActive(slot0_1.effectOpen, true)
	end, slot2_0, nil)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		setActive(slot0_1.effectBlankScreen, false)
	end, slot1_0, nil)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		setActive(slot0_1.effectOpen, false)
		setActive(slot0_1.effectBlink, true)
	end, slot2_0 + slot3_0, nil)
end

slot0_0.PlayClickEffect = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = pg.UIMgr.GetInstance().OverlayEffect:GetChild(0)
	slot4 = Vector3(192, 60, 0)

	setLocalPosition(slot0_1.effectClick, slot3 and slot3.localPosition:Sub(slot4) or slot1.localPosition)
	setActive(slot0_1.effectClick, true)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		setActive(slot0_1.effectClick, false)

		if slot2_1 then
			slot2_1()
		end
	end, 0.3, nil)
end

slot0_0.OnDestroy = function(slot0)
	slot0:cleanManagedTween()
end

return slot0_0
