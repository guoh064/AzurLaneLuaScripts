local slot0_0
slot0_0 = class("CommanderResetTalentPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderCatResetTalentUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.resetCancelBtn = slot0._tf:Find("bg/frame/cancel_btn")
	slot0.resetConfirmBtn = slot0._tf:Find("bg/frame/confirm_btn")
	slot0.resetCloseBtn = slot0._tf:Find("bg/frame/close_btn")
	slot0.resetGoldTxt = slot0._tf:Find("bg/frame/bg/tip/texts/Text"):GetComponent(typeof(Text))
	slot0.resetPointTxt = slot0._tf:Find("bg/frame/bg/tip/texts1/Text"):GetComponent(typeof(Text))
	slot0.resetList = UIItemList.New(slot0._tf:Find("bg/frame/bg/talents/content"), slot0._tf:Find("bg/frame/bg/talents/content/talent_tpl"))
	slot2 = string.split(i18n("commander_choice_talent_reset"), "$1")
	slot3 = string.split(slot2[2], "\t")
	slot4 = string.split(slot3[2], "$2")

	setText(slot0._tf:Find("bg/frame/bg/tip/texts/label"), slot2[1] .. " ")
	setText(slot0._tf:Find("bg/frame/bg/tip/texts/label1"), " " .. slot3[1])
	setText(slot0._tf:Find("bg/frame/bg/tip/texts1/label"), slot4[1] .. " ")
	setText(slot0._tf:Find("bg/frame/bg/tip/texts1/label1"), " " .. slot4[2])
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetCancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetConfirmBtn, function ()
		local slot0, slot2
		if slot0_1.commanderVO then
			slot0 = getProxy(PlayerProxy):getRawData()

			if slot0.gold < slot0_1.total then
				slot2 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

				GoShoppingMsgBox(slot2, ChargeScene.TYPE_ITEM, {
					{
						59001,
						slot0_1.total - slot0.gold,
						slot0_1.total
					}
				})

				return
			end

			slot0_1.contextData.msgBox:ExecuteAction("Show", {
				content = i18n("commander_reset_talent_tip"),
				onYes = function ()
					slot0_1:emit(CommanderCatMediator.RESET_TALENT, slot0_1.commanderVO.id)
					slot0_1:Hide()
				end
			})
		end
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0._tf:SetAsLastSibling()

	slot0.commanderVO = slot1

	slot0:Flush()
end

slot0_0.Flush = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = slot0_1.commanderVO
	slot2_1 = slot1:getTalentOrigins()

	slot0_1.resetList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTalentCard(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0_1.resetList:align(#slot2_1)

	slot3 = getProxy(PlayerProxy):getRawData()
	slot0_1.total = slot1:getResetTalentConsume()
	slot0_1.resetGoldTxt.text = slot3.gold < slot0_1.total and "<color=" .. COLOR_RED .. ">" .. slot0_1.total .. "</color>" or slot0_1.total
	slot0_1.resetPointTxt.text = slot1:getTotalPoint()
	GetComponent(slot0_1.resetGoldTxt, typeof(Outline)).enabled = slot0_1.total <= slot3.gold
end

slot0_0.UpdateTalentCard = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot1:Find("unlock")
	slot4 = slot1:Find("lock")

	if slot2_1 then
		GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot2_1:getConfig("icon"), "", slot3:Find("icon"))

		slot5 = slot3:Find("tree_btn")

		if slot5 then
			onButton(slot0_1, slot5, function ()
				slot0_1.contextData.treePanel:ExecuteAction("Show", slot2_1)
			end, SFX_PANEL)
		end

		setText(slot3:Find("name_bg/Text"), slot2_1:getConfig("name"))
		setScrollText(slot3:Find("desc/Text"), slot2_1:getConfig("desc"))
	end

	setActive(slot3, slot2_1)

	if slot4 then
		setActive(slot4, not slot2_1)
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
