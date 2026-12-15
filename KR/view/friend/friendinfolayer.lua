local slot0_0
slot0_0 = class("FriendInfoLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "FriendInfoUI"
end

slot0_0.setFriend = function(slot0, slot1)
	slot0.friend = slot1
end

slot0_0.setFriendProxy = function(slot0, slot1)
	slot0.friendProxy = slot1
end

slot0_0.GetBtnTags = function(slot0)
	return {
		"OPEN_RESUME",
		"OPEND_FRIEND",
		"OPEN_BACKYARD",
		"TOGGLE_BLACK",
		"OPEN_INFORM",
		"OPEN_ISLAND_CARD"
	}
end

slot0_0.init = function(slot0)
	local slot2, slot3
	slot0:OverlayPanel(slot0._tf)

	slot0.frame = slot0._tf:Find("frame")
	slot0.iconTF = slot0._tf:Find("frame/left_bg/icon_bg/frame/icon"):GetComponent(typeof(Image))
	slot0.starsTF = slot0._tf:Find("frame/left_bg/icon_bg/stars")
	slot0.starTF = slot0._tf:Find("frame/left_bg/icon_bg/stars/star")
	slot0.playerNameTF = slot0._tf:Find("frame/left_bg/name_bg/Text"):GetComponent(typeof(Text))
	slot0.levelTF = slot0._tf:Find("frame/left_bg/icon_bg/lv/Text"):GetComponent(typeof(Text))
	slot0.resumeEmblem = slot0._tf:Find("frame/left_bg/emblem")
	slot0.resumeRank = slot0._tf:Find("frame/left_bg/emblem/Text"):GetComponent(typeof(Text))
	slot0.informPanel = slot0._tf:Find("inform_panel")
	slot0.toggleTpl = slot0._tf:Find("inform_panel/frame/window/main/Toggle")
	slot0.buttonTpl = slot0._tf:Find("inform_panel/frame/window/main/button")
	slot0.toggleContainer = slot0._tf:Find("inform_panel/frame/window/main/toggles")
	slot0.confirmBtn = slot0.informPanel:Find("frame/window/buttons/confirm_btn")
	slot0.cancelBtn = slot0.informPanel:Find("frame/window/buttons/cancel_btn")
	slot0.backBtn = slot0._tf:Find("inform_panel/frame/window/top/btnBack")
	slot0.nameTF = slot0._tf:Find("inform_panel/frame/window/name"):GetComponent(typeof(Text))

	if slot0.contextData.pos then
		if slot0.contextData.backyardView then
			slot2 = slot0._tf:Find("frame_for_backyard")
			slot2.position = slot0.contextData.pos
			slot2.localPosition = Vector3(slot2.localPosition.x, slot2.localPosition.y, 0)
		else
			slot0.height = slot0._tf.rect.height
			slot0.frame.position = slot0.contextData.pos
			slot2 = slot0.frame.localPosition
			slot3 = -1 * (slot0.height / 2 - slot0.frame.sizeDelta.y)
			slot0.frame.localPosition = Vector3(slot2.x, slot2.y <= slot3 and slot3 or slot2.y, 0)
		end
	end
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:Init()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
end

slot0_0.Init = function(slot0_1)
	local slot1, slot2, slot8
	slot1 = slot0_1.contextData.backyardView

	slot0_1:initInfo()
	setActive(slot0_1._tf:Find("frame_for_backyard"), slot1)
	setActive(slot0_1._tf:Find("frame"), not slot1)

	slot2 = nil
	slot2 = (not slot1 or slot0_1._tf:Find("frame_for_backyard/right_bg")) and slot0_1._tf:Find("frame/right_bg")
	slot0_1.btnTFs = {}

	for slot6, slot7_1 in ipairs(slot0_1:GetBtnTags()) do
		slot8 = slot2:GetChild(slot6 - 1)

		setActive(slot8, true)
		onButton(slot0_1, slot8, function ()
			if slot7_1 == "" then
				return
			end

			if slot7_1 == "OPEN_INFORM" then
				if not table.contains(getProxy(ChatProxy).informs, slot0_1.friend.id .. slot0_1.contextData.msg) then
					slot0_1:openInfromPanel()
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("chat_msg_inform"))
				end
			else
				slot0_1:emit(FriendInfoMediator[slot7_1])
			end
		end)

		slot0_1.btnTFs[slot6] = slot8
	end

	if slot0_1.btnTFs[6] then
		setActive(slot0_1.btnTFs[6], not LOCK_ISLAND_DISPLAY)
	end

	setActive(slot0_1.btnTFs[5], slot0_1.contextData.msg)
	setButtonEnabled(slot0_1.btnTFs[2], not slot0_1.friendProxy:isFriend(slot0_1.friend.id))
	slot0_1:updateBlack()

	if slot0_1.contextData.form == NotificationLayer.FORM_BATTLE then
		setActive(slot0_1.btnTFs[3], false)
	end

	setActive(slot0_1._tf:Find("frame/left_bg"), false)
end

slot0_0.openInfromPanel = function(slot0)
	setActive(slot0.informPanel, true)

	if not slot0.isInitInform then
		slot0.isInitInform = true

		slot0:initInform()
	end
end

slot0_0.initInform = function(slot0_1)
	local slot1, slot6, slot8, slot9, slot2_1
	slot0_1.informInfoForBackYard = {}
	slot1 = nil
	slot2_1 = slot0_1.contextData.backyardView

	if slot2_1 then
		local slot6_1, slot7_1
		slot6_1 = "backyard_theme_inform_them"
		slot7_1 = slot0_1.contextData.msg
		slot0_1.nameTF.text = i18n("inform_player", slot0_1.friend.name) .. i18n(slot6_1, slot7_1)

		for slot6_1, slot7_1 in ipairs(require("ShareCfg.InformForBackYardThemeTemplateCfg")) do
			local slot8_1, slot9_1
			slot8_1 = cloneTplTo(slot0_1.buttonTpl, slot0_1.toggleContainer)
			slot9_1 = slot8_1:Find("Label")
			slot9_1:GetComponent("Text").text = slot7_1.content
			slot9_1 = false

			onButton(slot0_1, slot8_1, function ()
				slot9_1 = not slot9_1

				setActive(slot8_1:Find("Background/Checkmark"), slot9_1)

				if slot9_1 then
					table.insert(slot0_1.informInfoForBackYard, slot6_1)
				elseif table.contains(slot0_1.informInfoForBackYard, slot6_1) then
					table.removebyvalue(slot0_1.informInfoForBackYard, slot6_1)
				end
			end)
		end
	else
		slot6 = slot0_1.friend.name
		slot0_1.nameTF.text = i18n("inform_player", slot6)

		for slot6, slot7_1 in ipairs(require("ShareCfg.informCfg")) do
			slot8 = cloneTplTo(slot0_1.toggleTpl, slot0_1.toggleContainer)
			slot9 = slot8:Find("Label")
			slot9:GetComponent("Text").text = slot7_1.content

			onToggle(slot0_1, slot8, function (slot0)
				if slot0 then
					slot0_1.informInfo = slot7_1.content
				end
			end)
		end
	end

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot0_1.contextData.msg then
			pg.TipsMgr.GetInstance():ShowTips(i18n("inform_chat_msg"))

			return
		end

		if slot2_1 then
			if #slot0_1.informInfoForBackYard == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("inform_select_type"))

				return
			end

			slot0_1:emit(FriendInfoMediator.INFORM_BACKYARD, slot0_1.friend.id, slot0_1.informInfoForBackYard, slot0_1.contextData.msg, slot0_1.friend.name)
		else
			if not slot0_1.informInfo then
				pg.TipsMgr.GetInstance():ShowTips(i18n("inform_select_type"))

				return
			end

			slot0_1:emit(FriendInfoMediator.INFORM, slot0_1.friend.id, slot0_1.informInfo, slot0_1.contextData.msg)
		end
	end)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeInfromPanel()
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeInfromPanel()
	end)
end

slot0_0.closeInfromPanel = function(slot0)
	setActive(slot0.informPanel, false)

	slot0.informInfo = nil
end

slot0_0.initInfo = function(slot0_1)
	local slot1, slot2, slot3, slot4
	assert(slot0_1.friend, "self.friend is nil")

	slot1 = pg.ship_data_statistics[slot0_1.friend.icon]

	assert(slot1, "shipCfg is nil >> id ==" .. slot0_1.friend.icon)

	slot2 = pg.ship_skin_template[slot1.skin_id]

	assert(slot2, "skinCfg is nil >> id ==" .. slot1.skin_id)
	LoadSpriteAsync("qicon/" .. slot2.painting, function (slot0)
		if not IsNil(slot0_1.iconTF) then
			if not slot0 then
				slot0_1.iconTF.sprite = GetSpriteFromAtlas("heroicon/unknown", "")
			else
				slot0_1.iconTF.sprite = slot0
			end
		end
	end)

	slot3 = slot0_1.starsTF.childCount

	for slot7 = slot3, slot1.star - 1 do
		cloneTplTo(slot0_1.starTF, slot0_1.starsTF)
	end

	for slot7 = 1, slot1.star do
		setActive(slot0_1.starsTF:GetChild(slot7 - 1), slot7 <= slot1.star)
	end

	slot0_1.playerNameTF.text = slot0_1.friend.name
	slot0_1.levelTF.text = slot0_1.friend.level
	slot4 = SeasonInfo.getMilitaryRank(slot0_1.friend.score, slot0_1.friend.rank)

	LoadImageSpriteAsync("emblem/" .. SeasonInfo.getEmblem(slot0_1.friend.score, slot0_1.friend.rank), slot0_1.resumeEmblem)
end

slot0_0.updateBlack = function(slot0)
	local slot1
	slot1 = slot0.friendProxy:getBlackPlayerById(slot0.friend.id) ~= nil

	setActive(findTF(slot0.btnTFs[4], "black"), not slot1)
	setActive(findTF(slot0.btnTFs[4], "unblack"), slot1)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
