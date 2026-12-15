local slot0_0
slot0_0 = class("ChargeBattleUISellLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ChargeBattleUISellLayer"
end

slot0_0.init = function(slot0)
	slot0.loader = AutoLoader.New()

	slot0:InitData()
	slot0:InitUI()
	slot0:updateGiftWindow()
	slot0:InitBattleShow()
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
	UpdateBeat:RemoveListener(slot0.handle)
	slot0:ClearPreviewer()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.InitData = function(slot0)
	slot0.showGoodVO = slot0.contextData.showGoodVO
	slot0.chargedList = slot0.contextData.chargedList
	slot0.goodVOList = slot0.showGoodVO:getSameLimitGroupTecGoods()
	slot0.normalGoodVO = nil
	slot0.specailGoodVO = nil

	for slot4, slot5 in ipairs(slot0.goodVOList) do
		if slot5:getConfig("limit_arg") == 1 then
			if not slot0.normalGoodVO then
				slot0.normalGoodVO = slot5
			else
				slot0.specailGoodVO = slot5
			end
		end
	end

	slot0.battleSkinId = nil
end

slot0_0.InitUI = function(slot0_1)
	slot0_1.bg = slot0_1._tf:Find("BG")
	slot0_1.titleText = slot0_1._tf:Find("mainPanel/topBar/left/nameMask/name")
	slot0_1.tipText = slot0_1._tf:Find("mainPanel/topBar/left/tipText")
	slot0_1.middleText = slot0_1._tf:Find("mainPanel/topBar/middle/Text")
	slot0_1.closeBtn = slot0_1._tf:Find("mainPanel/topBar/right")
	slot0_1.startShowBtn = slot0_1._tf:Find("mainPanel/main/showWindow")
	slot0_1.normalWindow = slot0_1._tf:Find("mainPanel/main/normalWindow")
	slot0_1.specialWindow = slot0_1._tf:Find("mainPanel/main/specialWindow")
	slot0_1.normalText = slot0_1.normalWindow:Find("title")
	slot0_1.specialText = slot0_1.specialWindow:Find("title")
	slot0_1.buyNormalBtn = slot0_1.normalWindow:Find("buyNormalButton")
	slot0_1.buySpecialBtn = slot0_1.specialWindow:Find("buySpecialButton")
	slot0_1.itemTpl = slot0_1._tf:Find("itemTpl")
	slot0_1.normalList = UIItemList.New(slot0_1.normalWindow:Find("list"), slot0_1.itemTpl)
	slot0_1.specialList = UIItemList.New(slot0_1.specialWindow:Find("list"), slot0_1.itemTpl)

	setScrollText(slot0_1.titleText, "")
	setText(slot0_1.tipText, i18n("ui_pack_tip1"))
	setText(slot0_1.normalText, i18n("ui_pack_tip2"))
	setText(slot0_1.specialText, i18n("ui_pack_tip3"))

	slot0_1.preview = slot0_1._tf:Find("mainPanel/main/preview")
	slot0_1.sea = slot0_1.preview:Find("sea")
	slot0_1.rawImage = slot0_1.sea:GetComponent("RawImage")

	setActive(slot0_1.preview, false)
	setActive(slot0_1.rawImage, false)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:ClearPreviewer()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:ClearPreviewer()
		slot0_1:closeView()
	end, SFX_PANEL)

	slot0_1.tipsGo = slot0_1._tf:Find("mainPanel/topBar/left/tips")
	slot0_1.tipsText = slot0_1._tf:Find("mainPanel/topBar/left/tips/text")
	slot0_1.toggleList = UIItemList.New(slot0_1._tf:Find("mainPanel/topBar/left/elementList"), slot0_1._tf:Find("mainPanel/topBar/left/elementList/main_toggle"))
	slot0_1.handle = UpdateBeat:CreateListener(slot0_1.UpdateClick, slot0_1)

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.ShowTips = function(slot0, slot1)
	setActive(slot0.tipsGo, slot1)
end

slot0_0.UpdateClick = function(slot0)
	if UnityEngine.Input.GetMouseButtonDown(0) then
		slot1 = slot0.toggleList

		slot1:each(function (slot0, slot1)
			GetComponent(slot1, typeof(Toggle)).isOn = false
		end)
	end
end

slot0_0.updateGiftWindow = function(slot0_1)
	local slot5, slot1_1
	setText(slot0_1.buyNormalBtn:Find("Price/BuyText"), i18n("word_buy"))
	setText(slot0_1.buyNormalBtn:Find("Price/content/Text"), slot0_1.normalGoodVO:getConfig("money"))
	onButton(slot0_1, slot0_1.buyNormalBtn, function ()
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot0_1.normalGoodVO.id
		})
		slot0_1:ClearPreviewer()
		slot0_1:closeView()
	end, SFX_PANEL)
	setText(slot0_1.buySpecialBtn:Find("Price/BuyText"), i18n("word_buy"))
	setText(slot0_1.buySpecialBtn:Find("Price/content/Text"), slot0_1.specailGoodVO:getConfig("money"))

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.buySpecialBtn, function ()
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot0_1.specailGoodVO.id
		})
		slot0_1:ClearPreviewer()
		slot0_1:closeView()
	end, slot5)

	slot1_1 = {}

	for slot5, slot6 in ipairs(slot0_1.normalGoodVO:GetExtraServiceItem()) do
		table.insert(slot1_1, slot6)

		if not slot0_1.battleSkinId then
			slot0_1.battleSkinId = slot6.id
		end
	end

	slot0_1.normalList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot4 = slot2:Find("Container"):GetChild(0)
			slot5 = slot2:Find("TextMask/Text")
			slot6_2 = slot1_1[slot1 + 1]
			slot6_2.notPlay = true

			updateDrop(slot4, slot6_2)
			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			setScrollText(slot5, slot6_2:getName())

			if slot0_1.titleText:GetComponent(typeof(Text)).text == "" then
				setScrollText(slot0_1.titleText, slot6_2:getName())
			end
		end
	end)
	slot0_1.normalList:align(#slot1_1)

	slot1_1 = {}

	for slot5, slot6 in ipairs(slot0_1.specailGoodVO:GetExtraServiceItem()) do
		table.insert(slot1_1, slot6)
	end

	slot0_1.specialList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot4 = slot2:Find("Container"):GetChild(0)
			slot5 = slot2:Find("TextMask/Text")
			slot6_2 = slot1_1[slot1 + 1]

			updateDrop(slot4, slot6_2)

			slot6_2.notPlay = true

			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			setScrollText(slot5, slot6_2:getName())
		end
	end)
	slot0_1.specialList:align(#slot1_1)
	slot0_1:InitTitle(slot1_1)
end

slot0_0.InitBattleShow = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = Ship.New({
		id = 100001,
		configId = 100001,
		skin_id = 100000
	})
	slot2_1 = Ship.New({
		id = 100011,
		configId = 100011,
		skin_id = 100010
	})
	slot3_1 = pg.item_data_battleui[slot0_1.battleSkinId].key

	onButton(slot0_1, slot0_1.startShowBtn, function ()
		local slot0_2, slot1_2, slot2_2, slot3_2, slot4_2
		slot0_2 = "CombatUI" .. slot3_1
		slot1_2 = "CombatHPBar" .. slot3_1
		slot2_2, slot3_2, slot4_2 = nil

		seriesAsync({
			function (slot0_3)
				local slot1
				slot1 = PoolMgr.GetInstance()

				slot1:GetUI(slot1_2, true, function (slot0)
					slot3_2 = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				local slot1
				slot1 = PoolMgr.GetInstance()

				slot1:GetUI(slot1_2, true, function (slot0)
					slot4_2 = slot0

					slot0_3()
				end)
			end,
			function (slot0_3)
				local slot1
				slot1 = PoolMgr.GetInstance()

				slot1:GetUI(slot0_2, true, function (slot0)
					slot2_2 = slot0

					slot0_3()
				end)
			end
		}, function ()
			local slot0, slot1, slot3
			slot0 = pg.UIMgr.GetInstance().UIMain
			slot1 = slot2_2.transform

			slot1:SetParent(slot0_1.preview, false)

			slot1 = slot3_2.transform

			slot1:SetParent(slot0_1.preview, false)

			slot1 = slot4_2.transform

			slot1:SetParent(slot0_1.preview, false)
			setActive(slot0_1.preview, true)

			slot2_2.transform.localScale = Vector3(slot0_1.sea.rect.width / 1920, slot0_1.sea.rect.height / 1080, 1)
			slot0_1.previewer = CombatUIPreviewer.New(slot0_1.rawImage)
			slot3 = slot0_1.previewer

			slot3:setDisplayWeapon({
				100
			})

			slot3 = slot0_1.previewer

			slot3:setHeroHpBarOffset(Vector3(-455, 130, 0))

			slot3 = slot0_1.previewer

			slot3:setEnemyHpBarOffset(Vector3(417, 130, 0))

			slot3 = slot0_1.previewer

			slot3:setCombatUI(slot2_2, slot3_2, slot4_2, slot3_1)

			slot3 = slot0_1.previewer

			slot3:load(40000, slot1_1, slot2_1, {}, function ()
			end)
		end)
	end, SFX_PANEL)
	triggerButton(slot0_1.startShowBtn)
end

slot0_0.InitTitle = function(slot0_1, slot1)
	for slot5, slot6 in ipairs(slot1) do
		if slot6.type == DROP_TYPE_COMBAT_UI_STYLE then
			local slot8_1
			setScrollText(slot0_1.titleText, slot6:getName())

			slot8_1 = pg.item_data_battleui[slot6.id]

			slot0_1.loader:GetSpriteQuiet("ui/combatskinrare", string.format("rare_%s", slot8_1.rare), slot0_1._tf:Find("mainPanel/topBar/left/rareImage"))
			slot0_1.toggleList:make(function (slot0, slot1, slot2_2)
				if slot0 == UIItemList.EventUpdate then
					local slot3_2
					slot3_2 = slot8_1.rare_display[slot1 + 1]

					slot0_1.loader:GetSpriteQuiet("ui/combatskinrare", CombatSkinConst.TYPE_ICON_NAME[slot3_2], findTF(slot2_2, "on"))
					slot0_1.loader:GetSpriteQuiet("ui/combatskinrare", string.format("%s_unselected", CombatSkinConst.TYPE_ICON_NAME[slot3_2]), findTF(slot2_2, "off"))
					onToggle(slot0_1, slot2_2, function (slot0)
						setText(slot0_1.tipsText, i18n("battleui_display" .. slot3_2))
						setLocalPosition(slot0_1.tipsGo, slot0_1._tf:Find("mainPanel/topBar/left"):InverseTransformPoint(slot2_2.transform.position) + Vector3(-20, 46, 0))
						slot0_1:ShowTips(slot0)
					end, SFX_CONFIRM)
				end
			end)
			slot0_1.toggleList:align(#slot8_1.rare_display)
		end
	end
end

slot0_0.ClearPreviewer = function(slot0)
	if slot0.previewer then
		setActive(slot0.preview, false)
		slot0.previewer:clear()

		slot0.previewer = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0:ClearPreviewer()
	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
