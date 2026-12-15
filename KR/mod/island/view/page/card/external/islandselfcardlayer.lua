local slot0_0
slot0_0 = class("IslandSelfCardLayer", import("view.base.BaseUI"))
slot0_0.LABEL_SHOW_CNT = 2
slot0_0.ACHV_SHOW_CNT = 4
slot0_0.COLORS = {
	"#A38759",
	"#AB7B7B",
	"#B1B284",
	"#8B99AC",
	"#8AAD8B",
	"#9D87A9"
}

slot0_0.getUIName = function(slot0)
	return "IslandSelfCardUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = getProxy(PlayerProxy)
	slot2_1 = slot2_1:getData().id

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot1 then
				slot0_1.island = slot1

				slot0_2()
			else
				pg.m02:sendNotification(GAME.ISLAND_GET_DATA, {
					isCardRequest = true,
					id = slot2_1,
					list = {},
					callback = function ()
						slot0_1.island = getProxy(IslandProxy):GetIsland()

						slot0_2()
					end
				})
			end
		end,
		function (slot0_2)
			pg.m02:sendNotification(GAME.ISLAND_GET_CARD_DATA, {
				userId = slot2_1,
				callback = function (slot0)
					slot0_1.card = slot0

					slot0_2()
				end
			})
		end
	}, function ()
		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0_0.super.getResource(slot0)
	slot3 = ipairs
	slot4 = {
		"islandachievement",
		"islandphoto",
		"ui/islandcardui_atlas"
	} or {}

	for slot6, slot7 in slot3(slot4) do
		if not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.uiAnim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.uiAnimEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot0_1.uiAnimEvent:SetEndEvent(function ()
		slot0_1.playingHideAnim = false

		slot0_1:closeView(slot0_1)
	end)
	setText(slot0_1._tf:Find("tip"), i18n("island_card_close"))

	slot1 = slot0_1._tf:Find("panel")
	slot0_1.photoTF = slot1:Find("photo/Image")
	slot0_1.photoSwitchBtn = slot1:Find("photo/switch")
	slot0_1.likeTF = slot1:Find("photo/like")
	slot0_1.labelsTF = slot1:Find("labels")
	slot0_1.visitTF = slot1:Find("btns/visit/Text")
	slot0_1.diyBtn = slot1:Find("btns/diy")
	slot0_1.whitelistBtn = slot1:Find("btns/whitelist")
	slot0_1.blacklistBtn = slot1:Find("btns/blacklist")
	slot0_1.levelTF = slot1:Find("level")
	slot0_1.wordTF = slot1:Find("word")
	slot0_1.nameTF = slot1:Find("name")
	slot0_1.addBtn = slot0_1.nameTF:Find("add")
	slot0_1.removeBtn = slot0_1.nameTF:Find("remove")
	slot0_1.editBtn = slot0_1.nameTF:Find("edit")
	slot0_1.editPanel = slot0_1._tf:Find("editPanel")
	slot0_1.editNameBtn = slot0_1.editPanel:Find("content/name")

	setText(slot0_1.editNameBtn:Find("Text"), i18n("island_card_edit_name"))

	slot0_1.editWordBtn = slot0_1.editPanel:Find("content/word")

	setText(slot0_1.editWordBtn:Find("Text"), i18n("island_card_edit_word"))

	slot0_1.shipTF = slot1:Find("counts/ship/Text")
	slot0_1.achvTF = slot1:Find("counts/achv/Text")
	slot0_1.bookTF = slot1:Find("counts/book/Text")
	slot0_1.achvUIList = UIItemList.New(slot1:Find("achvs"), slot1:Find("achvs/tpl"))

	setText(slot1:Find("achvs/tpl/empty/Text"), i18n("island_card_no_achv_self"))
	slot0_1:InitBoxs()
end

slot0_0.InitBoxs = function(slot0)
	slot0.editNameBox = IslandEditCardNameBox.New(slot0._tf, slot0.event)
	slot0.editWordBox = IslandEditCardWordBox.New(slot0._tf, slot0.event)
	slot0.setPhotoBox = IslandSetCardPhotoBox.New(slot0._tf, slot0.event)
	slot0.setAchvsBox = IslandSetCardAchvsBox.New(slot0._tf, slot0.event)
	slot0.showLabelBox = IslandShowCardLabelBox.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	if not slot0_1.contextData.isIslandPage then
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	end

	onButton(slot0_1, slot0_1._tf:Find("panel/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_helpbtn_card.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("close"), function ()
		slot0_1:PlayHideAnim()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.photoSwitchBtn, function ()
		slot0_1.setPhotoBox:ExecuteAction("Show", slot0_1.island:GetCardDiyAgency():GetIds(), slot0_1.photoId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editBtn, function ()
		slot0_1:ShowEditPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editPanel:Find("close"), function ()
		slot0_1:HideEditPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editNameBtn, function ()
		slot0_1.editNameBox:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editWordBtn, function ()
		slot0_1.editWordBox:ExecuteAction("Show")
	end, SFX_PANEL)
	slot0_1:InitAchvUIList()
	slot0_1:Flush()
end

slot0_0.InitAchvUIList = function(slot0_1)
	local slot1
	slot1 = slot0_1.achvUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			onButton(slot0_1, slot2, function ()
				slot0_1.setAchvsBox:ExecuteAction("Show", slot0_1.island:GetAchievementAgency():GetGotGroupMaxStageList(), Clone(slot0_1.card.achvList))
			end, SFX_PANEL)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdataAchvItem(slot1, slot2)
		end
	end)
end

slot0_0.ShowEditPanel = function(slot0)
	setAnchoredPosition(slot0.editPanel:Find("content"), slot0._tf:InverseTransformPoint(slot0.editBtn.position))
	setActive(slot0.editPanel, true)
end

slot0_0.HideEditPanel = function(slot0)
	setActive(slot0.editPanel, false)
end

slot0_0.UpdataAchvItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.card.achvList[slot1 + 1]

	setActive(slot2:Find("empty"), not slot3)
	setActive(slot2:Find("content"), slot3)

	if slot3 then
		slot4 = pg.island_achievement[slot3]

		LoadImageSpriteAtlasAsync("islandachievement", "achv_stage_" .. slot4.stage, slot2:Find("content/Image"), true)
		setText(slot2:Find("content/Text"), slot4.name)
	end
end

slot0_0.Flush = function(slot0)
	slot0.card.achvList = getProxy(IslandProxy):GetIsland():GetAchievementAgency():UpdataAchLv(slot0.card.achvList)

	slot0:UpdataPhoto()
	slot0:UpdataLabels()
	slot0:UpdataInfos()
end

slot0_0.UpdataPhoto = function(slot0)
	slot0.photoId = tonumber(slot0.card.photoStr)

	if slot0.photoId then
		LoadImageSpriteAsync(pg.island_card_diy[slot0.photoId].resource, slot0.photoTF, true)
	end
end

slot0_0.UpdataLabels = function(slot0)
	local slot1, slot4, slot5, slot6
	slot1 = slot0.card
	slot0.labels = slot1:GetLabelList()
	slot4 = {
		function (slot0)
			return -slot0.num
		end,
		function (slot0)
			return slot0.id
		end
	}

	table.sort(slot0.labels, CompareFuncs(slot4))

	for slot4 = 1, slot0_0.LABEL_SHOW_CNT + 1 do
		slot5 = slot0.labelsTF:GetChild(slot4 - 1)
		slot6 = slot4 <= #slot0.labels + 1

		setActive(slot5, slot6)

		if slot6 then
			if slot4 <= #slot0.labels then
				slot0:UpdateNoramlLabel(slot5, slot0.labels[slot4])
			else
				slot0:UpdateGrayLabel(slot5)
			end
		end
	end
end

slot0_0.UpdateNoramlLabel = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = pg.island_card_label[slot2.id]

	LoadImageSpriteAtlasAsync("ui/islandcardui_atlas", "label_bg_" .. slot3.color, slot1, true)

	slot4 = slot0_0.COLORS[slot3.color]

	setTextColor(slot1:Find("name"), Color.NewHex(slot4))
	setTextColor(slot1:Find("value"), Color.NewHex(slot4))
	setText(slot1:Find("name"), slot3.name)
	setText(slot1:Find("value"), slot2.num)
	removeOnButton(slot1)
end

slot0_0.UpdateGrayLabel = function(slot0_1, slot1)
	local slot2
	LoadImageSpriteAtlasAsync("ui/islandcardui_atlas", "bg_label_gray", slot1, true)

	slot2 = #slot0_1.labels == 0

	setTextColor(slot1:Find("name"), Color.NewHex("#F7F7F7"))
	setText(slot1:Find("name"), slot2 and i18n("island_card_no_label") or i18n("island_card_view_detaills"))
	setText(slot1:Find("value"), "")

	if not slot2 then
		onButton(slot0_1, slot1, function ()
			slot0_1.showLabelBox:ExecuteAction("Show", slot0_1.labels)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end
end

slot0_0.UpdataInfos = function(slot0)
	setText(slot0.nameTF, slot0.card.name)
	setText(slot0.levelTF, "Lv." .. slot0.card.level)
	setText(slot0.wordTF, slot0.card.word)
	setText(slot0.likeTF, slot0.card.likeCnt)
	setText(slot0.visitTF, slot0.card.visitCnt)
	setText(slot0.shipTF, slot0.card.shipCnt)
	setText(slot0.achvTF, slot0.card.achvCnt)
	setText(slot0.bookTF, slot0.card.bookCnt)
	slot0.achvUIList:align(slot0_0.ACHV_SHOW_CNT)
end

slot0_0.OnSetNameDone = function(slot0, slot1)
	slot0:HideEditPanel()
	slot0.editNameBox:ExecuteAction("Hide")

	slot0.card.name = slot1

	setText(slot0.nameTF, slot0.card.name)
end

slot0_0.OnSetWordDone = function(slot0, slot1)
	slot0:HideEditPanel()
	slot0.editWordBox:ExecuteAction("Hide")

	slot0.card.word = slot1

	setText(slot0.wordTF, slot0.card.word)
end

slot0_0.OnSetPhotoDone = function(slot0, slot1)
	slot0.setPhotoBox:ExecuteAction("Hide")

	slot0.card.photoStr = slot1

	slot0:UpdataPhoto()
end

slot0_0.OnSetAchvsDone = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot0_1.setAchvsBox

	slot2_1:ExecuteAction("Hide")

	slot3 = getProxy(IslandProxy)
	slot3 = slot3:GetIsland()
	slot3 = slot3:GetAchievementAgency()
	slot0_1.card.achvList = slot3:UpdataAchLv(slot1)
	slot2_1 = slot0_1.achvUIList

	slot2_1:align(slot0_0.ACHV_SHOW_CNT)

	slot2_1 = {}
	slot3 = slot0_1.achvUIList

	slot3:eachActive(function (slot0, slot1_2)
		if slot0_1.card.achvList[slot0 + 1] then
			local slot3_2
			slot3_2 = slot1_2:Find("content/Image")
			slot3_2:GetComponent(typeof(CanvasGroup)).alpha = 0

			table.insert(slot2_1, function (slot0_3)
				local slot1
				slot1 = slot1_2
				slot1 = slot1:GetComponent(typeof(Animation))

				slot1:Play()

				slot1 = slot3_2
				slot1:GetComponent(typeof(CanvasGroup)).alpha = 1
				slot1 = slot0_1

				slot1:managedTween(LeanTween.delayedCall, function ()
					slot0_3()
				end, 0.08, nil)
			end)
		end
	end)
	seriesAsync(slot2_1)
end

slot0_0.PlayHideAnim = function(slot0)
	if slot0.playingHideAnim then
		return
	end

	slot0.uiAnim:Play("anim_IslandSelfCardUI_out")

	slot0.playingHideAnim = true
end

slot0_0.willExit = function(slot0)
	slot0.uiAnimEvent:SetEndEvent(nil)

	if not slot0.contextData.isIslandPage then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end

	if slot0.editNameBox then
		slot0.editNameBox:Destroy()

		slot0.editNameBox = nil
	end

	if slot0.editWordBox then
		slot0.editWordBox:Destroy()

		slot0.editWordBox = nil
	end

	if slot0.setPhotoBox then
		slot0.setPhotoBox:Destroy()

		slot0.setPhotoBox = nil
	end

	if slot0.setAchvsBox then
		slot0.setAchvsBox:Destroy()

		slot0.setAchvsBox = nil
	end

	if slot0.showLabelBox then
		slot0.showLabelBox:Destroy()

		slot0.showLabelBox = nil
	end
end

return slot0_0
