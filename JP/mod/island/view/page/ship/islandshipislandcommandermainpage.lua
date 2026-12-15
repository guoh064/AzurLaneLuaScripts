local slot0_0
slot0_0 = class("IslandShipIslandCommanderMainPage", import(".IslandBaseShipDisplayPage"))

slot0_0.getUIName = function(slot0)
	return "IslandCommanderMainUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/left_panel/back")
	slot0.homeBtn = slot0._tf:Find("adapt/home")

	setText(slot0._tf:Find("adapt/left_panel/title/Text"), i18n("island_dressup_titile"))
	setActive(slot0.homeBtn, false)
end

slot0_0.AddListeners = function(slot0)
end

slot0_0.RemoveListeners = function(slot0)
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

slot0_0.Show = function(slot0_1)
	local slot1, slot2
	slot0_0.super.Show(slot0_1)
	slot0_1:Flush()

	slot1 = pg.island_unit_character[0]
	slot0_1.shipDressHelper = IslandShipDressHelperNew.New()
	slot2 = slot0_1.shipDressHelper

	slot2:SetShipId(0)
	slot0_1:LoadCharacter({
		model = slot1.model,
		animator = slot1.animator
	}, true)

	slot0_1.currentChildPage = slot0_1:OpenPage(IslandShipDressUpPageNew, 0, false, slot0_1.shipDressHelper, function (slot0)
		slot0_1:SetObjInitRotaion(slot0)
	end)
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

	if slot0.timer then
		slot0.timer:Stop()
	end
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.SetObjInitRotaion = function(slot0, slot1)
	local slot3_1
	slot3_1 = GetOrAddComponent(slot0:GetSmoothRotateObject(), typeof(SmoothRotateObject))
	slot3_1.rotationSpeed = 5

	ReflectionHelp.RefSetProperty(typeof(SmoothRotateObject), "targetRotation", slot3_1, slot1)

	if slot0.timer then
		slot0.timer:Stop()
	end

	slot0.timer = Timer.New(function ()
		slot3_1.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int
	end, 0.5, 1)

	slot0.timer:Start()
end

slot0_0.CheckDressIsDirty = function(slot0)
	return slot0.currentChildPage:CheckDressIsDirty()
end

slot0_0.CanEsc = function(slot0_1)
	if not slot0_1:CheckDressIsDirty() then
		return true
	end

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
end

return slot0_0
