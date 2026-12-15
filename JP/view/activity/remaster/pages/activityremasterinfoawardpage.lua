local slot0_0
slot0_0 = class("ActivityRemasterInfoAwardPage", import("view.base.BaseSubView"))
slot0_0.ON_SKIP_ACT = "ActivityRemasterCoreActivityAdaptUI"

slot0_0.getUIName = function(slot0)
	return "ActivityRemasterInfoAwardPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.itemTr = slot0._tf:Find("window/middle/award")
	slot0.nameTxt = slot0._tf:Find("window/middle/name")
	slot0.descTxt = slot0._tf:Find("window/middle/desc")
	slot0.ownTxt = slot0._tf:Find("window/middle/own")
	slot0.boxSrcContent = slot0._tf:Find("window/middle/ways")
	slot0.boxSrcTpl = slot0._tf:Find("window/middle/ways/tpl")
end

slot0_0.OnInit = function(slot0)
	slot0:CommonSetting({
		title = i18n("word_obtain_way")
	})
end

slot0_0.CommonSetting = function(slot0_1, slot1_1)
	local slot2, slot3, slot9
	setText(slot0_1._tf:Find("window/top/title"), slot1_1.title or i18n("words_information"))

	slot0_1.hideCall = function()
		slot0_1.hideCall = nil

		existCall(slot1_1.onClose)
	end

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("window/top/btn_close"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.confirmCall = function()
		slot0_1.confirmCall = nil

		existCall(slot0_1.onConfirm)
	end

	if not slot1_1.btnList then
		slot2 = {}
		slot2[1] = {
			type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.cancel,
			name = i18n("msgbox_text_cancel"),
			func = function ()
				existCall(slot0_1.hideCall)
			end,
			sound = SFX_CANCEL
		}
		slot2[2] = {
			type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
			name = i18n("msgbox_text_confirm"),
			func = function ()
				existCall(slot0_1.confirmCall)
			end,
			sound = SFX_CONFIRM
		}
	end

	slot3 = slot0_1._tf
	slot3 = slot3:Find("window/bottom/button_container")

	eachChild(slot3, function (slot0)
		setActive(slot0, false)
	end)

	for slot7, slot8_1 in ipairs(slot2) do
		slot9 = slot3:Find(slot8_1.type)

		if slot9:GetSiblingIndex() < slot3.childCount - slot7 + 1 then
			slot9:SetAsLastSibling()
			setActive(slot9, true)
		else
			slot9 = cloneTplTo(slot9, slot3, slot9.name)
		end

		setText(slot9:Find("Text"), slot8_1.name)
		onButton(slot0_1, slot9, function ()
			existCall(slot8_1.func)
			slot0_1:Hide()
		end, slot8_1.sound or SFX_CONFIRM)
	end
end

slot0_0.Show = function(slot0, slot1)
	local slot2, slot4
	slot0_0.super.Show(slot0)

	slot2 = slot1:GetDrop()

	updateDrop(slot0.itemTr, slot2)
	changeToScrollText(slot0.nameTxt, slot2:getName())
	setText(slot0.descTxt, string.gsub(slot2.desc or "", "#92fc63", "#39bfff") or "")

	slot4 = slot2:getCount()

	setText(slot0.ownTxt, i18n("ActivityRemasterCore_award_own_desc", slot1:GetOwnedCount() .. (slot4 > 0 and "/" .. slot4 or "")))
	slot0:UpdateWays(slot1:GetWays())
end

slot0_0.UpdateWays = function(slot0_1, slot1_1)
	UIItemList.StaticAlign(slot0_1.boxSrcContent, slot0_1.boxSrcTpl, #slot1_1, function (slot0, slot1, slot2)
		local slot3, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot5_2
			slot3 = slot1_1[slot1 + 1]
			slot4_2 = slot3[1]
			slot5_2 = slot3[2]

			changeToScrollText(slot2:Find("Text"), slot3[3])

			slot7 = slot2:Find("go")

			setText(slot7:Find("Text"), i18n("brs_reward_tip_2"))
			onButton(slot0_1, slot7, function ()
				slot0_1:DoSkip(slot4_2, slot5_2)
				slot0_1:Hide()
			end, SFX_PANEL)
		end
	end)
end

slot0_0.DoSkip = function(slot0, slot1, slot2)
	if slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_SCENE then
		pg.m02:sendNotification(GAME.GO_SCENE, slot2[1], slot2[2] or {})
	elseif slot1 == Msgbox4LinkCollectGuide.SKIP_TYPE_ACTIVITY then
		slot0:emit(ActivityRemasterInfoAwardPage.ON_SKIP_ACT, slot2)
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2
		})
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
