local slot1, slot2, slot0_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("ItemInfoLayer", import("..base.BaseUI"))
slot1 = 5
slot2 = 11
slot3_0 = 100
slot4_0 = 53996
slot5_0 = {
	USE = 3,
	USE_RE_MAP = 4,
	RESOLVE = 2,
	COMPOSE = 1
}

slot0_0.getUIName = function(slot0)
	return "ItemInfoUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot7
	slot0_1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1._tf
	slot0_1.window = slot1:Find("window")
	slot2 = slot0_1.window

	setText(slot2:Find("top/bg/infomation/title"), i18n("words_information"))

	slot1 = slot0_1.window
	slot0_1.btnContent = slot1:Find("actions")

	eachChild(slot0_1.btnContent, function (slot0)
		setActive(slot0, false)
	end)

	slot4 = i18n
	slot5 = "go_skinexperienceshop_btn_label"

	for slot4, slot5 in pairs({
		okBtn = {
			"ok_button",
			i18n("msgbox_text_confirm")
		},
		useBtn = {
			"use_button"
		},
		batchUseBtn = {
			"batch_use_button"
		},
		useOneBtn = {
			"use_one_button"
		},
		composeBtn = {
			"compose_button"
		},
		reMapUseBtn = {
			"re_map_use_button",
			i18n("msgbox_text_use")
		},
		resolveBtn = {
			"resolve_button",
			i18n("msgbox_text_analyse")
		},
		loveRepairBtn = {
			"love_lettle_repair_button",
			i18n("loveletter_exchange_button")
		},
		metaskillBtn = {
			"metaskill_use_btn",
			i18n("msgbox_text_use")
		},
		blueBtn = {
			"blue_btn"
		},
		yellowBtn = {
			"yellow_btn"
		},
		recycleBtn = {
			"recycle_btn",
			i18n("recycle_btn_label")
		},
		skinShopBtn = {
			"skin_shop_btn",
			i18n("go_skinshop_btn_label")
		},
		skinExperienceShopBtn = {
			"skin_experience_shop_btn",
			slot4(slot5)
		}
	}) do
		slot6, slot7 = unpack(slot5)
		slot0_1[slot4] = slot0_1.btnContent:Find(slot6)

		if slot7 then
			setText(slot0_1[slot4]:Find("pic"), slot7)
		end
	end

	slot1 = slot0_1.window
	slot0_1.itemTF = slot1:Find("item")
	slot1 = slot0_1._tf
	slot0_1.operatePanel = slot1:Find("operate")
	slot1 = slot0_1.operatePanel
	slot1 = slot1:Find("item/left/own/Text")
	slot0_1.countTF = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1.operatePanel
	slot0_1.keepFateTog = slot1:Find("got/keep_tog")
	slot2 = slot0_1.keepFateTog

	setText(slot2:Find("label"), i18n("keep_fate_tip"))

	slot0_1.operateBtns = {}
	slot2 = slot0_1.operatePanel
	slot0_1.operateBtns.Confirm = slot2:Find("actions/confirm_button")
	slot2 = slot0_1.operatePanel
	slot0_1.operateBtns.Cancel = slot2:Find("actions/cancel_button")
	slot2 = slot0_1.operatePanel
	slot0_1.operateBtns.Resolve = slot2:Find("actions/resolve_button")
	slot2 = slot0_1.operateBtns.Confirm

	setText(slot2:Find("label"), i18n("msgbox_text_confirm"))

	slot2 = slot0_1.operateBtns.Cancel

	setText(slot2:Find("label"), i18n("msgbox_text_cancel"))

	slot2 = slot0_1.operateBtns.Resolve

	setText(slot2:Find("label"), i18n("msgbox_text_analyse"))
	SetActive(slot0_1.operatePanel, false)
	SetActive(slot0_1.window, true)

	slot0_1.operateMode = nil
	slot1 = slot0_1.operatePanel
	slot0_1.operateBonusList = slot1:Find("got/panel_bg/list")
	slot1 = slot0_1.operatePanel
	slot0_1.operateBonusTpl = slot1:Find("got/panel_bg/list/item")
	slot1 = slot0_1.operatePanel
	slot0_1.operateCountdesc = slot1:Find("count/image_text")
	slot1 = slot0_1.operatePanel
	slot0_1.operateValue = slot1:Find("count/number_panel/value")
	slot1 = slot0_1.operatePanel
	slot0_1.operateValueInput = slot1:Find("count/number_panel/InputField")
	slot1 = slot0_1.operatePanel
	slot0_1.operateLeftButton = slot1:Find("count/number_panel/left")
	slot1 = slot0_1.operatePanel
	slot0_1.operateRightButton = slot1:Find("count/number_panel/right")
	slot1 = slot0_1.operatePanel
	slot0_1.operateMaxButton = slot1:Find("count/max")
	slot0_1.recycleConfirmationPage = ItemRecycleConfirmationPage.New(pg.UIMgr.GetInstance().OverlayMain)
	slot1 = slot0_1.recycleConfirmationPage

	slot1:SetCallback(function ()
		setActive(slot0_1._tf, false)
	end, function ()
		setActive(slot0_1._tf, true)
	end)
end

slot0_0.getButton = function(slot0, slot1, slot2)
	slot0[slot1] = slot0[slot1] or cloneTplTo(slot2, slot0.btnContent)

	setActive(slot0[slot1], true)

	return slot0[slot1]
end

slot0_0.setDrop = function(slot0, slot1)
	if slot1.type == DROP_TYPE_SHIP then
		slot0:setItemInfo(slot1, slot0.itemTF)
	elseif slot1.type == DROP_TYPE_ITEM then
		slot1.count = getProxy(BagProxy):getItemCountById(slot1.id)

		slot0:setItem(slot1)
	else
		assert(false, "do not support current kind of type: " .. slot1.type)
	end
end

slot0_0.setItemInfo = function(slot0, slot1, slot2)
	local slot3, slot4
	slot4 = slot2:Find("left/IconTpl")

	updateDrop(slot4, setmetatable({
		count = 0
	}, {
		__index = slot1
	}))
	UpdateOwnDisplay(slot2:Find("left/own"), slot1)
	RegisterDetailButton(slot0, slot2:Find("left/detail"), slot1)
	setText(slot2:Find("display_panel/name_container/name/Text"), slot1:getConfig("name"))
	setText(slot2:Find("display_panel/desc/Text"), slot1.desc)

	slot3 = slot2:Find("display_panel/name_container/shiptype")

	setActive(slot3, slot1.type == DROP_TYPE_SHIP)

	if slot1.type == DROP_TYPE_SHIP then
		GetImageSpriteFromAtlasAsync("shiptype", shipType2print(slot1:getConfig("type")), slot3, false)
	end
end

slot0_0.updateItemCount = function(slot0, slot1)
	slot0.countTF.text = slot1
end

slot0_0.setItem = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot0_1:setItemInfo(slot1, slot0_1.itemTF)

	slot0_1.itemVO = slot1:getSubClass()

	if slot0_1.itemVO:IsVItemSkinCoupon() then
		setText(slot0_1.okBtn:Find("pic"), i18n("msgbox_text_confirm"))
		setActive(slot0_1.okBtn, true)
		setActive(slot0_1.skinShopBtn, false)

		return
	end

	if not Item.CanInBag(slot0_1.itemVO.id) then
		return
	end

	slot2 = slot0_1.itemVO:getConfig("compose_number")

	if slot2 > 0 and slot2 <= slot0_1.itemVO.count then
		slot0_1:setItemInfo(slot1, slot0_1.operatePanel:Find("item"))

		slot0_1.operateMax = slot0_1.itemVO.count / slot2

		setActive(slot0_1.composeBtn, true)
	end

	if slot0_1.itemVO:getConfig("usage") == ItemUsage.SOS then
		setText(slot0_1.useBtn:Find("text"), 1)
		setActive(slot0_1.useBtn, true)
	end

	if slot0_1.itemVO:getConfig("usage") == ItemUsage.EX_RE_MAP then
		slot0_1:setItemInfo(slot1, slot0_1.operatePanel:Find("item"))

		slot0_1.operateMax = slot0_1.itemVO.count
	end

	slot3 = slot0_1.itemVO:getConfig("type")

	if slot0_1.itemVO:IsRepairLoveLetterItem() then
		onButton(slot0_1, slot0_1.loveRepairBtn, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("loveletter2018_ui_1"),
				onYes = function ()
					slot0_1:emit(ItemInfoMediator.REPAIR_LOVE_LETTER_ITEM, slot0_1.itemVO)
				end
			})
		end, SFX_PANEL)
		setActive(slot0_1.loveRepairBtn, true)
		setActive(slot0_1.okBtn, false)
	else
		if Item.IsLoveLetterCheckItem(slot0_1.itemVO.id) then
			local slot4_1, slot7_1
			slot4_1 = slot0_1.itemVO.extra
			slot4_1 = slot4_1 or pg.loveletter_2018_2021[slot0_1.itemVO.id].ship_group_id
			slot5 = slot0_1:getButton("checkMail", slot0_1.blueBtn)

			setText(slot5:Find("pic"), i18n("loveletter_recover_bottom1"))
			onButton(slot0_1, slot5, function ()
				slot0_1:emit(ItemInfoMediator.CHECK_LOVE_LETTER_MAIL, slot0_1.itemVO.id, slot4_1)
			end, SFX_CONFIRM)

			slot6 = slot0_1:getButton("repairMail", slot0_1.yellowBtn)

			setText(slot6:Find("pic"), i18n("loveletter_recover_bottom2"))

			slot7_1 = getProxy(BagProxy):GetLoveLetterRepairInfo(slot0_1.itemVO.id .. "_" .. slot4_1)

			onButton(slot0_1, slot6, function ()
				local slot1
				if not slot7_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip1"))
				elseif #slot7_1 == 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip3"))
				else
					local slot0_2
					if #slot7_1 == 1 then
						slot0_2 = slot7_1[1]
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							delayConfirm = 3,
							content = i18n("loveletter_recover_text1", slot0_2, ShipGroup.New({
								id = slot4_1
							}):getName()),
							onYes = function ()
								slot0_1:emit(ItemInfoMediator.REPAIR_LOVE_LETTER_MAIL, slot0_1.itemVO.id, slot0_2, slot4_1)
							end
						})

						return
					end

					table.sort(slot7_1)

					slot0_2 = pg.MsgboxMgr.GetInstance()

					slot0_2:ShowMsgBox({
						hideYes = true,
						content = i18n("loveletter_recover_text2", ShipGroup.New({
							id = slot4_1
						}):getName()),
						custom = underscore.map(slot7_1, function (slot0_3)
							return {
								delayButton = 3,
								text = i18n("loveletter_recover_bottom3", slot0_3),
								sound = SFX_CONFIRM,
								onCallback = function ()
									slot0_1:emit(ItemInfoMediator.REPAIR_LOVE_LETTER_MAIL, slot0_1.itemVO.id, slot0_3, slot4_1)
								end,
								btnType = pg.MsgboxMgr.BUTTON_YELLOW
							}
						end)
					})
				end
			end, SFX_PANEL)
			setGray(slot6, not slot7_1 or #slot7_1 == 0)

			return
		end

		if slot0_1.itemVO:getConfig("type") == Item.EQUIPMENT_BOX_TYPE_5 then
			slot7 = slot0_1.operatePanel

			slot0_1:setItemInfo(slot1, slot7:Find("item"))
			setActive(slot0_1.useOneBtn, true)
			onButton(slot0_1, slot0_1.useOneBtn, function ()
				SetActive(slot0_1.operatePanel, true)
				SetActive(slot0_1.window, false)

				slot0_1.operateMode = slot5_0.USE

				slot0_1:SetOperateCount(1)
			end, SFX_PANEL)
		elseif slot0_1.itemVO:CanOpen() then
			setText(slot0_1.useBtn:Find("text"), 1)
			setActive(slot0_1.useBtn, true)

			if slot0_1.itemVO.count > 1 then
				setText(slot0_1.batchUseBtn:Find("text"), math.min(slot0_1.itemVO.count, 10))
				setActive(slot0_1.batchUseBtn, true)
			end
		elseif slot3 == Item.BLUEPRINT_TYPE then
			slot4 = getProxy(TechnologyProxy)
			slot5 = slot4:GetBlueprint4Item(slot0_1.itemVO.id)

			if not LOCK_FRAGMENT_SHOP and slot5 and slot4:getBluePrintById(slot5):isMaxLevel() then
				setActive(slot0_1.resolveBtn, true)
				slot0_1:UpdateBlueprintResolveNum()
			end

			slot0_1:setItemInfo(slot1, slot0_1.operatePanel:Find("item"))
			setActive(slot0_1.okBtn, true)
		elseif slot3 == Item.TEC_SPEEDUP_TYPE then
			setActive(slot0_1.resolveBtn, true)
			slot0_1:UpdateSpeedUpResolveNum()
			slot0_1:setItemInfo(slot1, slot0_1.operatePanel:Find("item"))
			setActive(slot0_1.okBtn, true)
		elseif slot3 == Item.LOVE_LETTER_TYPE then
			setActive(slot0_1.loveRepairBtn, false)
			setActive(slot0_1.okBtn, true)
		elseif slot3 == Item.METALESSON_TYPE then
			setActive(slot0_1.metaskillBtn, true)
			onButton(slot0_1, slot0_1.metaskillBtn, function ()
				slot0_1:closeView()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER)
			end, SFX_PANEL)
			setActive(slot0_1.okBtn, true)
		elseif slot0_1.itemVO:IsExchangeSkinType() then
			setActive(slot0_1.useOneBtn, slot0_1.contextData.confirmCall)
			onButton(slot0_1, slot0_1.useOneBtn, function ()
				slot0_1.contextData.confirmCall()
				slot0_1:closeView()
			end, SFX_PANEL)
			setActive(slot0_1.okBtn, true)
		elseif slot0_1.itemVO:IsExclusiveDiscountType() then
			setActive(slot0_1.recycleBtn, true)
			setActive(slot0_1.skinShopBtn, true)
		elseif slot0_1.itemVO:IsSkinExperienceType() then
			setActive(slot0_1.skinExperienceShopBtn, true)
		elseif slot0_1.itemVO:getConfig("usage") == ItemUsage.EX_RE_MAP then
			setActive(slot0_1.resolveBtn, true)
			setActive(slot0_1.reMapUseBtn, true)
			onButton(slot0_1, slot0_1.reMapUseBtn, function ()
				slot0_1:UpdateUseReMapPanel()
			end, SFX_PANEL)
		else
			setActive(slot0_1.okBtn, true)
		end
	end
end

slot0_0.closeView = function(slot0)
	if slot0.playing then
		return
	end

	slot0_0.super.closeView(slot0)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot4, slot5_1
	slot1 = slot0_1._tf:Find("OpenBox(Clone)")

	if slot1 then
		SetActive(slot1, false)
	end

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("window/top/btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.okBtn, function ()
		slot0_1:closeView()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.useBtn, function ()
		slot0_1:emit(ItemInfoMediator.USE_ITEM, slot0_1.itemVO.id, 1)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.batchUseBtn, function ()
		slot0_1:emit(ItemInfoMediator.USE_ITEM, slot0_1.itemVO.id, math.min(slot0_1.itemVO.count, 10))
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.composeBtn, function ()
		SetActive(slot0_1.operatePanel, true)
		SetActive(slot0_1.window, false)

		slot0_1.operateMode = slot5_0.COMPOSE

		slot0_1:SetOperateCount(1)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.resolveBtn, function ()
		SetActive(slot0_1.operatePanel, true)
		SetActive(slot0_1.window, false)

		slot0_1.operateMode = slot5_0.RESOLVE

		slot0_1:SetOperateCount(1)
	end, SFX_PANEL)
	pressPersistTrigger(slot0_1.operateLeftButton, 0.5, function (slot0)
		if not slot0_1:UpdateCount(slot0_1.operateCount - 1) then
			slot0()

			return
		end

		slot0_1:SetOperateCount(slot0_1.operateCount - 1)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.operateRightButton, 0.5, function (slot0)
		if not slot0_1:UpdateCount(slot0_1.operateCount + 1) then
			slot0()

			return
		end

		slot0_1:SetOperateCount(slot0_1.operateCount + 1)
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, slot0_1.operateMaxButton, function ()
		slot0_1:SetOperateCount(slot0_1.operateMax)
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1.operateValueInput, function (slot0)
		local slot2
		slot2 = math.max(1, math.min(slot3_0, math.min(tonumber(slot0) or 1, slot0_1.operateMax)))

		slot0_1:SetOperateCount(slot2)

		if slot0 ~= tostring(slot2) then
			setInputText(slot0_1.operateValueInput, slot2)
		end
	end)

	slot2 = slot0_1.itemVO:getConfig("type") == Item.EQUIPMENT_BOX_TYPE_5

	setActive(slot0_1.operateValueInput, slot2)
	setActive(slot0_1.operateValue, not slot2)
	onButton(slot0_1, slot0_1.operateBtns.Cancel, function ()
		SetActive(slot0_1.operatePanel, false)
		SetActive(slot0_1.window, true)

		slot0_1.operateCount = 0
		slot0_1.operateMode = nil
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.operateBtns.Confirm, function ()
		local slot0
		if slot0_1.operateMode == slot5_0.COMPOSE then
			slot0_1:emit(ItemInfoMediator.COMPOSE_ITEM, slot0_1.itemVO.id, slot0_1.operateCount)

			slot0 = slot0_1.itemVO:getConfig("compose_number")

			if slot0 > slot0_1.itemVO.count - slot0_1.operateCount * slot0 then
				triggerButton(slot0_1.operateBtns.Cancel)
			else
				slot0_1:SetOperateCount(1)
			end
		elseif slot0_1.operateMode == slot5_0.USE then
			slot0_1:emit(ItemInfoMediator.USE_ITEM, slot0_1.itemVO.id, slot0_1.operateCount)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.recycleBtn, function ()
		slot0_1.recycleConfirmationPage:ExecuteAction("Show", {
			content = i18n("skin_discount_item_recycle_tip", slot0_1.itemVO:getName(), (slot0_1.itemVO:GetPrice() or {
				0,
				0
			})[2]),
			itemId = slot0_1.itemVO.id
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:closeView()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.skinExperienceShopBtn, function ()
		slot0_1:closeView()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP, {
			mode = NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.operateBtns.Resolve, function ()
		slot0_1:emit(ItemInfoMediator.SELL_BLUEPRINT, Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot0_1.itemVO.id,
			count = slot0_1.operateCount
		}))
	end, SFX_CONFIRM)

	slot4 = GetComponent(slot0_1.keepFateTog, typeof(Toggle))
	slot0_1.keepFateState = not getProxy(PlayerProxy):getData():GetCommonFlag(SHOW_DONT_KEEP_FATE_ITEM)
	slot4.isOn = slot0_1.keepFateState

	slot5_1 = function()
		slot0_1:UpdateBlueprintResolveNum()
		slot0_1:SetOperateCount(1)
	end

	onToggle(slot0_1, slot0_1.keepFateTog, function (slot0)
		slot0_1.keepFateState = slot0

		if slot0 then
			pg.m02:sendNotification(GAME.CANCEL_COMMON_FLAG, {
				flagID = SHOW_DONT_KEEP_FATE_ITEM
			})
		else
			pg.m02:sendNotification(GAME.COMMON_FLAG, {
				flagID = SHOW_DONT_KEEP_FATE_ITEM
			})
		end

		slot5_1()
	end)
	slot5_1()
end

slot0_0.UpdateCount = function(slot0, slot1)
	local slot2
	if slot0.operateMode == slot5_0.COMPOSE then
		slot2 = slot0.itemVO:getConfig("target_id")

		if not slot2 or slot2 <= 0 then
			return false
		end

		return slot0.operateCount ~= math.clamp(slot1, 1, math.floor(slot0.itemVO.count / slot0.itemVO:getConfig("compose_number")))
	elseif slot0.operateMode == slot5_0.RESOLVE then
		return slot0.operateCount ~= math.clamp(slot1, 1, slot0.itemVO.count)
	elseif slot0.operateMode == slot5_0.USE then
		return slot0.operateCount ~= math.clamp(slot1, 1, slot0.itemVO.count)
	end
end

slot0_0.SetOperateCount = function(slot0, slot1)
	local slot2, slot3
	if slot0.operateMode == slot5_0.COMPOSE then
		slot2 = slot0.itemVO:getConfig("target_id")

		if not slot2 or slot2 <= 0 then
			return
		end

		slot3 = slot0.itemVO:getConfig("compose_number")
		slot1 = math.clamp(slot1, 1, math.floor(slot0.itemVO.count / slot3))

		if slot0.operateCount ~= slot1 then
			slot0.operateCount = slot1

			slot0:UpdateComposeCount()
		end

		slot0:updateItemCount(slot0.itemVO.count - slot0.operateCount * slot3)
	elseif slot0.operateMode == slot5_0.RESOLVE then
		slot1 = math.clamp(slot1, 0, slot0.operateMax)

		if slot0.operateCount ~= slot1 then
			slot0.operateCount = slot1

			slot0:UpdateResolvePanel()
			slot0:updateItemCount(slot0.itemVO.count - slot0.operateCount)
		end
	elseif slot0.operateMode == slot5_0.USE then
		slot1 = math.clamp(slot1, 0, math.min(slot0.operateMax, slot3_0))

		if slot0.operateCount ~= slot1 then
			slot0.operateCount = slot1

			slot0:UpdateUsePanel()
			slot0:updateItemCount(slot0.itemVO.count - slot0.operateCount)
		end
	end
end

slot0_0.UpdateComposeCount = function(slot0_1)
	local slot1, slot6, slot7, slot2_1
	slot1 = slot0_1.operateCount

	setText(slot0_1.operateValue, slot1)
	setInputText(slot0_1.operateValueInput, slot1)

	slot2_1 = {}
	slot6 = slot0_1.itemVO

	table.insert(slot2_1, {
		type = DROP_TYPE_ITEM,
		id = slot6:getConfig("target_id"),
		count = slot1
	})

	slot6 = #slot2_1

	slot7 = function(slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1]

			updateDrop(slot2:Find("IconTpl"), slot3_2)
			onButton(slot0_1, slot2:Find("IconTpl"), function ()
				slot0_1:emit(slot0_0.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end

	UIItemList.StaticAlign(slot0_1.operateBonusList, slot0_1.operateBonusTpl, slot6, slot7)

	for slot6, slot7 in pairs(slot0_1.operateBtns) do
		setActive(slot7, slot6 == "Confirm" or slot6 == "Cancel")
	end

	setText(slot0_1.operateCountdesc, i18n("compose_amount_prefix"))
	setActive(slot0_1.keepFateTog, false)
end

slot0_0.UpdateResolvePanel = function(slot0_1)
	local slot1, slot2, slot7, slot8, slot3_1
	slot1 = slot0_1.operateCount

	setText(slot0_1.operateValue, slot1)
	setInputText(slot0_1.operateValueInput, slot1)

	slot2 = slot0_1.itemVO
	slot2 = slot2:getConfig("price")
	slot3_1 = {}

	table.insert(slot3_1, {
		type = DROP_TYPE_RESOURCE,
		id = slot2[1],
		count = slot2[2] * slot1
	})

	slot7 = #slot3_1

	slot8 = function(slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1]

			updateDrop(slot2:Find("IconTpl"), slot3_2)
			onButton(slot0_1, slot2:Find("IconTpl"), function ()
				slot0_1:emit(slot0_0.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end

	UIItemList.StaticAlign(slot0_1.operateBonusList, slot0_1.operateBonusTpl, slot7, slot8)

	for slot7, slot8 in pairs(slot0_1.operateBtns) do
		setActive(slot8, slot7 == "Resolve" or slot7 == "Cancel")
	end

	setText(slot0_1.operateCountdesc, i18n("resolve_amount_prefix"))

	if slot0_1.itemVO:getConfig("type") == Item.TEC_SPEEDUP_TYPE or slot0_1.itemVO:getConfig("usage") == ItemUsage.EX_RE_MAP then
		setActive(slot0_1.keepFateTog, false)
	else
		setActive(slot0_1.keepFateTog, true)
	end

	setButtonEnabled(slot0_1.operateBtns.Resolve, slot1 > 0)
end

slot0_0.UpdateBlueprintResolveNum = function(slot0)
	slot1 = slot0.itemVO.count

	if slot0.itemVO:getConfig("type") == Item.BLUEPRINT_TYPE then
		slot3 = getProxy(TechnologyProxy)
		slot5 = slot3:getBluePrintById(slot3:GetBlueprint4Item(slot0.itemVO.id))

		if slot0.keepFateState and slot0.itemVO.count - slot5:getFateMaxLeftOver() < 0 then
			slot1 = 0
		end
	end

	slot0.operateMax = slot1
end

slot0_0.UpdateSpeedUpResolveNum = function(slot0)
	slot1 = slot0.itemVO.count

	if slot0.itemVO:getConfig("type") == Item.TEC_SPEEDUP_TYPE then
		slot0.operateMax = slot1
	end
end

slot0_0.UpdateUsePanel = function(slot0)
	local slot1, slot6, slot7, slot2_1
	slot1 = slot0.operateCount

	setText(slot0.operateValue, slot1)
	setInputText(slot0.operateValueInput, slot1)

	slot2_1 = {}

	table.insert(slot2_1, {
		type = DROP_TYPE_ITEM,
		id = slot4_0,
		count = slot1
	})

	slot6 = #slot2_1

	slot7 = function(slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2:Find("IconTpl"), slot2_1[slot1])
		end
	end

	UIItemList.StaticAlign(slot0.operateBonusList, slot0.operateBonusTpl, slot6, slot7)

	for slot6, slot7 in pairs(slot0.operateBtns) do
		setActive(slot7, slot6 == "Confirm" or slot6 == "Cancel")
	end

	setText(slot0.operateCountdesc, i18n("use_amount_prefix"))
	setActive(slot0.keepFateTog, false)
end

slot0_0.UpdateUseReMapPanel = function(slot0)
	slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = ReMapTransformationScene,
		mediator = ReMapTransformationMediator,
		data = {
			itemVO = slot0.itemVO
		}
	}))
end

slot0_0.willExit = function(slot0)
	if slot0.leftEventTrigger then
		ClearEventTrigger(slot0.leftEventTrigger)
	end

	if slot0.rightEventTrigger then
		ClearEventTrigger(slot0.rightEventTrigger)
	end

	slot0:UnOverlayPanel(slot0._tf)

	if slot0.recycleConfirmationPage then
		slot0.recycleConfirmationPage:Destroy()

		slot0.recycleConfirmationPage = nil
	end
end

slot0_0.PlayOpenBox = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	if not slot1_1 or slot1_1 == "" then
		slot2_1()

		return
	end

	slot3 = {}
	slot4 = slot0_1._tf:Find(slot1_1 .. "(Clone)")

	if slot4 then
		slot0_1[slot1_1] = go(slot4)
	end

	if not slot0_1[slot1_1] then
		table.insert(slot3, function (slot0_2)
			local slot2, slot1_2
			slot1_2 = nil
			slot2 = slot0_1._loader
			slot1_2 = slot2:GetPrefab("ui/" .. string.lower(slot1_1), "", true, function (slot0)
				if slot0_1[slot1_1] then
					slot0_1._loader:CancelRequest(slot1_2)

					return
				end

				slot0:SetActive(true)

				slot0_1[slot1_1] = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, function ()
		local slot0, slot1
		if slot0_1.playing or not slot0_1[slot1_1] then
			return
		end

		slot0_1.playing = true

		slot0_1[slot1_1]:SetActive(true)
		SetActive(slot0_1.window, false)

		slot0 = tf(slot0_1[slot1_1])

		slot0:SetParent(slot0_1._tf, false)
		slot0:SetAsLastSibling()

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetTriggerEvent(function (slot0)
			slot2_1()
		end)
		slot1:SetEndEvent(function (slot0)
			if slot0_1[slot1_1] then
				SetActive(slot0_1[slot1_1], false)

				slot0_1.playing = false
			end

			slot0_1:closeView()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_EQUIPMENT_OPEN)
	end)
end

slot0_0.inOutAnim = function(slot0, slot1, slot2)
	if slot1 then
		slot4 = slot0._tf:Find("window/bg_decorations"):GetComponent(typeof(Animation))

		slot4:Stop()
		slot4:Play("anim_window_bg")

		slot6 = slot0._tf:Find("window/top"):GetComponent(typeof(Animation))

		slot6:Stop()
		slot6:Play("anim_top")

		slot8 = slot0._tf:Find("window"):GetComponent(typeof(Animation))

		slot8:Stop()
		slot8:Play("anim_content")

		slot10 = slot0._tf:Find("bg"):GetComponent(typeof(Animation))

		slot10:Stop()
		slot10:Play("anim_bg_plus")
	end

	slot2()
end

return slot0_0
