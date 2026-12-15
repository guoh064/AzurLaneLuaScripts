local slot1, slot0_0, slot2_0
slot0_0 = class("AttireCombatUIPanel", import(".AttireFramePanel"))
slot1 = setmetatable

slot2_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		__cname = "UICARD",
		ShowTips = function (slot0, slot1)
			setActive(slot0.tipsGo, slot1)
		end,
		isEmpty = function (slot0)
			return not slot0.uiStyle or slot0.uiStyle.id == -1
		end,
		Update = function (slot0, slot1, slot2, slot3, slot4, slot5)
			local slot6
			slot0.uiStyle = slot1

			if slot0:isEmpty() then
				setActive(slot0.info, false)
				setActive(slot0.empty, true)

				return
			else
				setActive(slot0.info, true)
				setActive(slot0.empty, false)
			end

			LoadImageSpriteAsync("combatuistyle/" .. slot1:getConfig("icon"), slot0.icon, true)
			setScrollText(slot0.nameTxt, slot1:getConfig("name"))
			setText(slot0.descTxt, slot1:getConfig("desc"))
			setText(slot0.conditionTxt, slot1:getConfig("unlock"))

			slot6 = slot2:getAttireByType(slot1:getType())

			setActive(slot0.tags[2], slot1:isOwned() and slot6 == slot1.id)
			setActive(slot0.tags[1], slot1:isNew())
			setActive(slot0.crossPrint, not slot3 and math.fmod(slot4 + 1, slot5) ~= 0)
			setActive(slot0.notOwn, not slot1:isOwned())
			slot1_1:GetSpriteQuiet("ui/combatskinrare", string.format("rare_%s", slot1:getConfig("rare")), findTF(slot0._go, "info/rareImage"))
			slot0.toggleList:align(#slot1:getConfig("rare_display"))
		end,
		UpdateClick = function (slot0)
			if UnityEngine.Input.GetMouseButtonDown(0) then
				slot1 = slot0.toggleList

				slot1:each(function (slot0, slot1)
					GetComponent(slot1, typeof(Toggle)).isOn = false
				end)
			end
		end,
		Dispose = function (slot0)
			UpdateBeat:RemoveListener(slot0.handle)
			pg.DelegateInfo.Dispose(slot0)
		end,
		UpdateSelected = function (slot0, slot1)
			setActive(slot0.selected, slot1)
		end,
		IsOwned = function (slot0)
			return slot0.uiStyle:isOwned()
		end
	}

	(function (slot0_2)
		pg.DelegateInfo.New(slot0_2)

		slot0_2._go = slot0_1
		slot0_2.info = findTF(slot0_2._go, "info")
		slot0_2.empty = findTF(slot0_2._go, "empty")
		slot0_2.icon = findTF(slot0_2._go, "info/icon")
		slot0_2.selected = findTF(slot0_2._go, "info/selected")
		slot0_2.nameTxt = findTF(slot0_2._go, "info/nameMask/name")
		slot0_2.descTxt = findTF(slot0_2._go, "info/desc")
		slot0_2.conditionTxt = findTF(slot0_2._go, "info/condition")
		slot0_2.tags = {
			findTF(slot0_2._go, "info/tags/new"),
			findTF(slot0_2._go, "info/tags/e")
		}
		slot0_2.crossPrint = findTF(slot0_2._go, "prints/odd")
		slot0_2.notOwn = findTF(slot0_2._go, "info/notOwn")
		slot0_2.tipsGo = findTF(slot0_2._go, "info/tips")
		slot0_2.tipsText = findTF(slot0_2._go, "info/tips/text")
		slot0_2.toggleItem = findTF(slot0_2._go, "info/elementList/main_toggle")
		slot0_2.toggleList = UIItemList.New(findTF(slot0_2._go, "info/elementList"), slot0_2.toggleItem)

		slot0_2.toggleList:make(function (slot0, slot1_3, slot2_3)
			local slot4
			if slot0 == UIItemList.EventUpdate then
				local slot3_3
				slot3_3 = slot0_2.uiStyle:getConfig("rare_display")
				slot4 = slot3_3[slot1_3 + 1]

				slot1_1:GetSpriteQuiet("ui/combatskinrare", CombatSkinConst.TYPE_ICON_NAME[slot4], findTF(slot2_3, "on"))
				slot1_1:GetSpriteQuiet("ui/combatskinrare", string.format("%s_unselected", CombatSkinConst.TYPE_ICON_NAME[slot4]), findTF(slot2_3, "off"))
				onToggle(slot0_2, slot2_3, function (slot0)
					setText(slot0_2.tipsText, i18n("battleui_display" .. slot3_3[slot1_3 + 1]))
					setLocalPosition(slot0_2.tipsGo, findTF(slot0_2._go, "info"):InverseTransformPoint(slot2_3.transform.position) + Vector3(24, 46, 0))
					slot0_2:ShowTips(slot0)
				end)
			end
		end)

		slot0_2.handle = UpdateBeat:CreateListener(slot0_2.UpdateClick, slot0_2)

		UpdateBeat:AddListener(slot0_2.handle)
	end)(slot2)

	return slot2
end

slot0_0.OnInit = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = slot0_1._tf
	slot0_1.listPanel = slot1_1:Find("list_panel")
	slot1_1 = slot0_1.listPanel
	slot1_1 = slot1_1:Find("scrollrect")
	slot0_1.scolrect = slot1_1:GetComponent("LScrollRect")
	slot1_1 = slot0_1.listPanel
	slot0_1.confirmBtn = slot1_1:Find("confirm")
	slot1_1 = slot0_1.listPanel
	slot0_1.previewBtn = slot1_1:Find("preview")
	slot1_1 = slot0_1.listPanel
	slot0_1.lockBtn = slot1_1:Find("lock")
	slot1_1 = slot0_1.listPanel
	slot0_1.alwaysShowStickToggle = slot1_1:Find("AlwaysShowStick")
	slot2 = slot0_1.alwaysShowStickToggle

	setText(slot2:Find("Text"), i18n("combatUI_stick_set"))

	slot1_1 = getProxy(SettingsProxy)
	slot0_1.isShowStickInCombat = slot1_1:IsShowStickInCombat()

	triggerToggle(slot0_1.alwaysShowStickToggle, slot0_1.isShowStickInCombat)
	onToggle(slot0_1, slot0_1.alwaysShowStickToggle, function (slot0)
		slot0_1.isShowStickInCombat = slot0

		slot1_1:SetShowStickInCombat(slot0)
	end)

	slot0_1.scolrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scolrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.scolrect.onReturnItem = function(slot0, slot1)
		slot0_1:OnReturnItem(slot0, slot1)
	end

	slot0_1.cards = {}
	slot2 = slot0_1._tf
	slot2 = slot2:Find("total_count/Text")
	slot0_1.totalCount = slot2:GetComponent(typeof(Text))
	slot2 = slot0_1._tf
	slot0_1.preview = slot2:Find("preview")
	slot2 = slot0_1._tf
	slot0_1.sea = slot2:Find("preview/sea")
	slot2 = slot0_1.sea
	slot0_1.rawImage = slot2:GetComponent("RawImage")
	slot2 = slot0_1._tf
	slot0_1.uiLayer = slot2:Find("preview/ui")
	slot3 = slot0_1.preview

	setText(slot3:Find("bg/title/Image"), i18n("word_preview"))

	slot3 = slot0_1.confirmBtn

	setText(slot3:Find("Text"), i18n("attire_combatui_confirm"))

	slot3 = slot0_1.previewBtn

	setText(slot3:Find("Text"), i18n("attire_combatui_preview"))

	slot3 = slot0_1.lockBtn

	setText(slot3:Find("Text"), i18n("index_not_obtained"))
	setActive(slot0_1.preview, false)
	setActive(slot0_1.rawImage, false)
	onButton(slot0_1, slot0_1.preview, function ()
		slot0_1:onBackPressed()
	end)

	slot0_1.loader = AutoLoader.New()
end

slot0_0.getUIName = function(slot0)
	return "AttireCombatUIUI"
end

slot0_0.GetData = function(slot0)
	return slot0.rawAttireVOs.combatUIStyles
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot2_0(slot1, slot0_1.loader)
	slot0_1.cards[slot1] = slot2_1

	onButton(slot0_1, slot2_1._go, function ()
		if not slot2_1:isEmpty() then
			if slot0_1.card then
				slot0_1.card:UpdateSelected(false)
			end

			slot0_1.contextData.iconFrameId = slot2_1.uiStyle.id

			slot0_1:UpdateDesc(slot2_1)
			slot2_1:UpdateSelected(true)

			slot0_1.card = slot2_1

			if slot2_1:IsOwned() then
				setActive(slot0_1.confirmBtn, true)
				setActive(slot0_1.lockBtn, false)
			else
				setActive(slot0_1.confirmBtn, false)
				setActive(slot0_1.lockBtn, true)
			end
		end
	end, SFX_PANEL)
end

slot0_0.OnReturnItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if slot3 then
		slot3:Dispose()
	end

	slot0.cards[slot2] = nil
end

slot0_0.GetColumn = function(slot0)
	return 2
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot4
	slot0_0.super.OnUpdateItem(slot0, slot1, slot2)

	slot4 = slot0.cards[slot2]

	if slot4.uiStyle.id == slot0.playerVO:getAttireByType(AttireConst.TYPE_COMBAT_UI_STYLE) then
		triggerButton(slot4._go)
	end
end

slot0_0.GetDisplayVOs = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = 0

	for slot6, slot7 in pairs(slot0:GetData()) do
		table.insert(slot1, slot7)

		if slot7:getState() == AttireFrame.STATE_UNLOCK and slot7.id >= 0 then
			slot2 = slot2 + 1
		end
	end

	return slot1, slot2
end

slot0_0.UpdateDesc = function(slot0_1, slot1_1)
	local slot2, slot3, slot4
	if slot1_1:isEmpty() then
		return
	end

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(AttireMediator.ON_APPLY, slot1_1.uiStyle:getType(), slot1_1.uiStyle.id)
	end, SFX_PANEL)

	slot2 = Ship.New({
		id = 100001,
		configId = 100001,
		skin_id = 100000
	})
	slot3 = Ship.New({
		id = 100011,
		configId = 100011,
		skin_id = 100010
	})
	slot4 = slot1_1.uiStyle
	slot4 = slot4:getConfig("key")

	onButton(slot0_1, slot0_1.previewBtn, function ()
		local slot0, slot3
		slot0_1.combatPreview = CombatPreviewLayer.New(pg.UIMgr.GetInstance().OverlayMain)
		slot0 = slot0_1.combatPreview
		slot3 = slot1_1.uiStyle

		slot0:ExecuteAction("Show", slot3:getConfig("id"), function ()
			slot0_1.combatPreview:Destroy()

			slot0_1.combatPreview = nil
		end)
	end, SFX_PANEL)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.combatPreview then
		slot0.combatPreview:Destroy()

		slot0.combatPreview = nil

		return true
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0.loader:Clear()
end

return slot0_0
