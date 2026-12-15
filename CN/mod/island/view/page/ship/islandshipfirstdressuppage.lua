local slot0_0
slot0_0 = class("IslandShipFirstDressupPage", import(".IslandBaseDressupPage"))

slot0_0.getUIName = function(slot0)
	return "IslandCommanderMainUI"
end

slot0_0.CanEsc = function(slot0)
	return false
end

slot0_0.OnLoaded = function(slot0)
	slot0.leftPlane = slot0._tf:Find("adapt/left_panel")
	slot0.backBtn = slot0._tf:Find("adapt/left_panel/back")
	slot0.homeBtn = slot0._tf:Find("adapt/home")

	setText(slot0._tf:Find("adapt/left_panel/title/Text"), i18n("island_dressup_titile"))
	setActive(slot0.leftPlane, false)
	setActive(slot0.homeBtn, false)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_CHANGE_COMMANDER_DRESS_DONE, slot0.OnDressUpDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_CHANGE_COMMANDER_DRESS_DONE, slot0.OnDressUpDone)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1:CheckDressIsDirty() then
			slot0_1:ShowMsgBox({
				type = IslandMsgBox.TYPE_COMMON,
				content = i18n("island_dressup_tip_1"),
				onYes = function ()
					slot0_1.currentChildPage:SaveDressUpData()
					slot0_1:Hide()
				end,
				onNo = function ()
					slot0_1:Hide()
				end
			})
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0.callback = slot1

	slot0_0.super.Show(slot0)
	slot0:Flush()

	slot0.shipDressHelper = IslandShipDressHelperNew.New()

	slot0.shipDressHelper:SetShipId(0)

	slot0.currentChildPage = slot0:OpenPage(IslandShipDressUpPageNew, 0, true, slot0.shipDressHelper)
	slot2 = pg.island_unit_character[0]

	slot0:LoadCharacter({
		model = slot2.model,
		animator = slot2.animator
	})
end

slot0_0.Flush = function(slot0)
end

slot0_0.GetSmoothRotateObject = function(slot0)
	return slot0._tf:Find("adapt/char")
end

slot0_0.OnCharLoaded = function(slot0)
	slot0.shipDressHelper:OnRoleLoaded(slot0.role.transform)
end

slot0_0.Hide = function(slot0)
	slot0.currentChildPage:Destroy()
	slot0.shipDressHelper:Destroy()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDressUpDone = function(slot0)
	slot0:Hide()
	slot0:ClearCharacterScene(slot0.callback)
end

slot0_0.CheckDressIsDirty = function(slot0)
	return slot0.currentChildPage:CheckDressIsDirty()
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
