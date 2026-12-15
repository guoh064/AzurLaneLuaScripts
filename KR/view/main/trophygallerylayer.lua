local slot0_0
slot0_0 = class("TrophyGalleryLayer", import("..base.BaseUI"))
slot0_0.Filter = {
	"all",
	"claimed"
}
slot0_0.PAGE_COMMON = 1
slot0_0.PAGE_LIMITED = 2

slot0_0.getUIName = function(slot0)
	return "TrophyGalleryUI"
end

slot0_0.getResource = function(slot0)
	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/trophygalleryui",
		"ui/iconcolorful",
		"ui/newstyleloveletterrewardmsgboxui"
	}, (function ()
		local slot0, slot7, slot8, slot9
		slot0 = {}

		for slot4, slot5 in ipairs(pg.medal_template.all) do
			slot6 = pg.medal_template[slot5]
			slot7 = slot6.icon
			slot8 = slot6.label

			if slot7 and slot7 ~= "" then
				table.insert(slot0, ResPathSupport.CombinePath("medal", slot7))
				table.insert(slot0, ResPathSupport.CombinePath("medal", "s_" .. slot7))

				slot9 = tonumber(slot7)

				if slot9 < 9000 then
					table.insert(slot0, ResPathSupport.CombinePath("artresource/effect/xunzhang/materials", "xunzhang" .. slot9 - slot9 % 10))
				else
					table.insert(slot0, ResPathSupport.CombinePath("artresource/effect/xunzhang/materials", "xunzhang" .. slot9 - slot9 % 10 + 1))
				end
			end

			if slot8 and slot8 ~= "" then
				table.insert(slot0, ResPathSupport.CombinePath("medal", slot8))
			end
		end

		return ResPathSupport.UniqueLuaArr(slot0)
	end)(), (function ()
		local slot0, slot1, slot2, slot9, slot10, slot12
		slot0 = {}
		slot1 = {}
		slot2 = {}

		for slot6, slot7 in ipairs(pg.lover_character_template.all) do
			slot8 = pg.lover_character_template[slot7]
			slot9 = slot8.exp_up
			slot10 = slot8.exp_upper_limit

			if slot9 and slot9 > 0 and slot10 and slot10 > 0 then
				slot12 = math.floor((math.floor(slot10 / slot9) - 1) / 10) + 1

				for slot16 = 1, slot12 do
					table.insert(slot0, "lovelettermedal/default_" .. slot16)
				end
			end
		end

		for slot6, slot7 in ipairs(getProxy(LoveLetterProxy):GetDisplayGroupList()) do
			table.insertto(slot1, ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot7:getPainting()))
			table.insert(slot2, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot7:rarity2bgPrint()))
		end

		return ResPathSupport.MergeLuaArr(slot1, slot0, slot2)
	end)())
end

slot0_0.setTrophyGroups = function(slot0, slot1)
	slot0.trophyGroups = slot1
end

slot0_0.setTrophyList = function(slot0, slot1)
	slot0.trophyList = slot1
end

slot0_0.init = function(slot0_1)
	slot0_1._bg = slot0_1._tf:Find("bg")
	slot0_1._blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1._topPanel = slot0_1._blurPanel:Find("adapt/top")
	slot0_1._backBtn = slot0_1._topPanel:Find("back_btn")
	slot0_1._helpBtn = slot0_1._topPanel:Find("help_btn")
	slot0_1._center = slot0_1._tf:Find("bg/taskBGCenter")
	slot0_1._trophyUpperTpl = slot0_1:getTpl("trophy_upper", slot0_1._center)
	slot0_1._trophyLowerTpl = slot0_1:getTpl("trophy_lower", slot0_1._center)
	slot0_1._trophyContainer = slot0_1._tf:Find("bg/taskBGCenter/right_panel/Grid")
	slot0_1._scrllPanel = slot0_1._tf:Find("bg/taskBGCenter/right_panel")
	slot0_1._scrollView = slot0_1._scrllPanel:GetComponent("LScrollRect")
	slot0_1._trophyDetailPanel = TrophyDetailPanel.New(slot0_1._tf:Find("trophyPanel"), slot0_1._tf)
	slot0_1._filterBtn = slot0_1._topPanel:Find("filter/toggle")
	slot0_1._trophyCounter = slot0_1._topPanel:Find("filter/counter/Text")
	slot0_1._reminderRes = slot0_1._tf:Find("bg/resource")
	slot0_1._pageToggle = {
		slot0_1._tf:Find("blur_panel/adapt/left_length/frame/root/common_toggle"),
		slot0_1._tf:Find("blur_panel/adapt/left_length/frame/root/limited_toggle"),
		slot0_1.toggleLoveLetter
	}
	slot0_1._pageTip = {
		slot0_1._tf:Find("blur_panel/adapt/left_length/frame/root/common_toggle/tip"),
		slot0_1._tf:Find("blur_panel/adapt/left_length/frame/root/limited_toggle/tip")
	}
	slot0_1._hideExpireBtn = slot0_1._tf:Find("blur_panel/adapt/top/expireCheckBox")
	slot0_1._hideExpireCheck = slot0_1._hideExpireBtn:Find("check")
	slot0_1._pageIndex = slot0_1.contextData.index or 1
	slot0_1._hideExpire = false
	slot0_1._trophyTFList = {}
	slot0_1._trophyViewCache = {}
	slot0_1._trophyMatCache = {}
	slot0_1.cardItems = {}
	slot0_1.cardList = slot0_1.rtScrollContent:GetComponent("LScrollRect")

	slot0_1.cardList.onInitItem = function(slot0)
		slot0_1:onInitCard(slot0)
	end

	slot0_1.cardList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateCard(slot0, slot1)
	end

	slot0_1.cardList.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnCard(slot0, slot1)
	end

	slot0_1._loader = AutoLoader.New()
end

slot0_0.checkTrophyVisible = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot1:GetTrophyPage() ~= slot2 then
		return false
	end

	slot4 = false

	if slot3 == "all" then
		slot4 = true
	elseif slot3 == "claimed" then
		slot4 = slot1:getMaxClaimedTrophy() ~= nil
	end

	if slot2 == slot0_0.PAGE_LIMITED and slot0._hideExpire and slot1:IsExpire() == 1 and not slot1:getProgressTrophy():isClaimed() then
		slot4 = false
	end

	return slot4
end

slot0_0.ensureTrophyViewCache = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0_1._trophyViewCache[slot1_1]

	if slot2 then
		return slot2
	end

	slot3 = cloneTplTo(slot0_1._trophyUpperTpl, slot0_1._trophyContainer)
	slot4 = cloneTplTo(slot0_1._trophyLowerTpl, slot0_1._trophyContainer)
	slot5 = TrophyView.New(slot3)
	slot6 = TrophyView.New(slot4)

	slot7 = function()
		local slot0, slot1, slot2
		slot0 = slot0_1.trophyGroups[slot1_1]
		slot1 = slot0:getProgressTrophy()
		slot2 = slot0_1._trophyTFList[slot1_1]

		if not slot2 then
			return
		end

		if slot1:canClaimed() and not slot1:isClaimed() then
			if not slot2:IsPlaying() then
				slot0_1:emit(TrophyGalleryMediator.ON_TROPHY_CLAIM, slot1.id)
			end
		elseif not slot2:IsPlaying() then
			slot0_1:openTrophyDetail(slot0, slot1)
		end
	end

	onButton(slot0_1, slot3.transform:Find("frame"), slot7)
	onButton(slot0_1, slot4.transform:Find("frame"), slot7)
	setActive(slot3, false)
	setActive(slot4, false)

	slot2 = {
		upperGO = slot3,
		lowerGO = slot4,
		upperView = slot5,
		lowerView = slot6
	}
	slot0_1._trophyViewCache[slot1_1] = slot2

	return slot2
end

slot0_0.updateTrophyViewByFilter = function(slot0, slot1, slot2, slot3)
	if slot3 == "all" then
		slot1:UpdateTrophyGroup(slot2)
	elseif slot3 == "claimed" then
		slot1:ClaimForm(slot2)
	elseif slot3 == "unclaim" then
		slot1:ProgressingForm(slot2)
	end
end

slot0_0.updateTrophyReminderMaterial = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot2_1
	slot2_1 = slot1_1:GetTrophyClaimTipsID()
	slot3 = slot0_1._trophyMatCache[slot2_1]

	if slot3 then
		slot1_1:SetTrophyReminderMaterial(slot3)

		return
	end

	slot4 = "artresource/effect/xunzhang/materials/" .. slot2_1

	if checkABExist(slot4) then
		slot5 = slot0_1._loader

		slot5:LoadBundle(slot4, function (slot0)
			local slot1
			slot1 = slot0:LoadAssetSync(slot2_1, typeof(Material), false, false)
			slot0_1._trophyMatCache[slot2_1] = slot1

			slot1_1:SetTrophyReminderMaterial(slot1)
		end)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot5, slot4_1
	slot0_1:OverlayPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1._backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._filterBtn, function ()
		slot0_1:onFilter()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.medal_help_tip.tip
		})
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1._hideExpire = not slot0_1._hideExpire

		setActive(slot0_1._hideExpireCheck, not slot0_1._hideExpire)
		slot0_1:updateTrophyList()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1._hideExpireBtn, slot4_1, slot5)
	triggerButton(slot0_1._hideExpireBtn)

	for slot4_1, slot5 in ipairs(slot0_1._pageToggle) do
		onButton(slot0_1, slot5, function ()
			slot0_1:updatePage(slot4_1)
		end, SFX_PANEL)
	end

	pg.EasyRedDotMgr.GetInstance():RegisterRedDot(slot0_1.toggleLoveLetter:Find("tip"), {
		"love_letter_level_up",
		"love_letter_level_reward"
	}, function (slot0)
		local slot1
		slot1 = getProxy(LoveLetterProxy)

		setActive(slot0, slot1:IsTipRealizeGift() or slot1:IsTipLevelUp() or slot1:IsTipAllLevelReward())
	end)
	pg.EasyRedDotMgr.GetInstance():RegisterRedDot(slot0_1.rtCountLevelPanel:Find("info/icon/tip"), {
		"love_letter_level_up",
		"love_letter_level_reward"
	}, function (slot0)
		setActive(slot0, getProxy(LoveLetterProxy):IsTipAllLevelReward())
	end)

	slot0_1._filterIndex = 0

	triggerButton(slot0_1._filterBtn)
	triggerButton(slot0_1._pageToggle[slot0_1._pageIndex])
	slot0_1:updateTrophyCounter()
end

slot0_0.updatePage = function(slot0, slot1)
	local slot2
	for slot5, slot6 in ipairs(slot0._pageToggle) do
		setActive(slot6:Find("selected"), slot5 == slot1)
		setActive(slot6:Find("Image"), slot5 ~= slot1)
	end

	slot0._pageIndex = slot1
	slot2 = slot1 == 3

	setActive(slot0._center, not slot2)
	setActive(slot0._topPanel:Find("filter"), not slot2)
	setActive(slot0.rtLoveLetterPanel, slot2)
	setActive(slot0.rtCountLevelPanel, slot2)
	setActive(slot0.rtCountLevelBg, slot2)

	if slot2 then
		slot0:updateLoveLetterPage()
	else
		slot0:updateTrophyList()
	end

	setActive(slot0._hideExpireBtn, slot1 == slot0_0.PAGE_LIMITED)
	slot0:updateToggleTip()
end

slot0_0.updateTrophyList = function(slot0)
	local slot1, slot2, slot3, slot9, slot10, slot11, slot12, slot13
	slot0._trophyTFList = {}

	for slot4, slot5 in pairs(slot0._trophyViewCache) do
		setActive(slot5.upperGO, false)
		setActive(slot5.lowerGO, false)
	end

	slot1 = slot0_0.Filter[slot0._filterIndex]
	slot2 = slot0._pageIndex
	slot3 = 1

	for slot7, slot8 in pairs(slot0.trophyGroups) do
		if slot0:checkTrophyVisible(slot8, slot2, slot1) then
			slot9 = slot0:ensureTrophyViewCache(slot7)
			slot10 = math.fmod(slot3, 2) == 1
			slot11 = slot10 and slot9.upperGO
			slot11 = slot11 or slot9.lowerGO
			slot12 = slot10 and slot9.lowerGO or slot9.upperGO
			slot13 = slot10 and slot9.upperView
			slot13 = slot13 or slot9.lowerView

			setActive(slot11, true)
			setActive(slot12, false)
			slot11.transform:SetSiblingIndex(slot3 - 1)
			slot0:updateTrophyViewByFilter(slot13, slot8, slot1)
			slot0:updateTrophyReminderMaterial(slot13)

			slot0._trophyTFList[slot7] = slot13
			slot3 = slot3 + 1
		end
	end
end

slot0_0.PlayTrophyClaim = function(slot0_1, slot1_1)
	local slot3, slot5
	slot3 = slot0_1._trophyTFList[slot1_1]
	slot5 = slot0_1._reminderRes

	slot3:PlayClaimAnima(slot0_1.trophyGroups[slot1_1], Instantiate(slot5:Find("claim_fx")), function ()
		slot0_1:updateTrophyByGroup(slot1_1)
		slot0_1:updateTrophyCounter()
	end)
end

slot0_0.updateTrophyByGroup = function(slot0, slot1)
	slot0._trophyTFList[slot1]:UpdateTrophyGroup(slot0.trophyGroups[slot1])
end

slot0_0.openTrophyDetail = function(slot0, slot1, slot2)
	slot0._trophyDetailPanel:SetTrophyGroup(slot1)
	slot0._trophyDetailPanel:UpdateTrophy(slot2)
	slot0._trophyDetailPanel:SetActive(true)
end

slot0_0.updateTrophyCounter = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.trophyList) do
		if slot6:isClaimed() and not slot6:isHide() then
			slot1 = slot1 + 1
		end
	end

	slot0:updateToggleTip()
	setText(slot0._trophyCounter, slot1)
end

slot0_0.updateToggleTip = function(slot0)
	local slot11
	for slot4 = 1, #slot0._pageTip do
		slot5 = false

		for slot9, slot10 in pairs(slot0.trophyGroups) do
			if slot0:checkTrophyVisible(slot10, slot4, "all") then
				slot11 = slot10:getProgressTrophy()

				if slot11:canClaimed() and not slot11:isClaimed() then
					slot5 = true

					break
				end
			end
		end

		setActive(slot0._pageTip[slot4], slot5)
	end
end

slot0_0.onFilter = function(slot0)
	slot0._filterIndex = slot0._filterIndex + 1

	if slot0._filterIndex > #slot0_0.Filter then
		slot0._filterIndex = 1
	end

	for slot4 = 1, #slot0_0.Filter do
		setActive(slot0._filterBtn:GetChild(slot4 - 1), slot4 == slot0._filterIndex)
	end

	slot0:updateTrophyList()
end

slot0_0.updateLoveLetterPage = function(slot0_1)
	local slot1, slot2, slot4, slot5
	if not slot0_1.contextData.checkRalizeGift then
		slot0_1.contextData.checkRalizeGift = true

		if getProxy(LoveLetterProxy):IsTipRealizeGift() then
			slot0_1:emit(TrophyGalleryMediator.OPEN_REALIZE_GIFT_LAYER)
		end
	end

	slot0_1.cardInfos = getProxy(LoveLetterProxy):GetDisplayGroupList()

	slot0_1.cardList:SetTotalCount(#slot0_1.cardInfos, -1)

	slot1 = getProxy(LoveLetterProxy)
	slot2 = slot0_1.rtCountLevelPanel:Find("info")

	setText(slot2:Find("word"), i18n("loveactivity_ui_10"))
	setText(slot2:Find("count"), slot1:GetAllLevel())

	slot4, slot5 = slot1:GetAllLevelProgress()

	if slot5 == 0 then
		setSlider(slot2:Find("Slider"), 0, 1, 1)
	else
		setSlider(slot2:Find("Slider"), 0, slot5, slot4)
	end

	setText(slot2:Find("Slider/Text"), slot4 .. "/" .. slot5)
	updateDrop(slot2:Find("icon/mask/IconTpl"), slot1:GetAllLevelNextAward()[1])
	onButton(slot0_1, slot2:Find("icon/mask/IconTpl"), function ()
		slot0_1:emit(BaseUI.ON_DROP, drop[1])
	end, SFX_PANEL)
	setActive(slot2:Find("icon/got"), slot5 == 0)
	onButton(slot0_1, slot2:Find("click"), function ()
		local slot1, slot2, slot3, slot4, slot5, slot0_2
		slot0_2 = getProxy(LoveLetterProxy):GetAllLevelReadyReward()
		slot1 = pg.NewStyleMsgboxMgr.GetInstance()
		slot2 = slot1
		slot1 = slot1.Show
		slot3 = pg.NewStyleMsgboxMgr.TYPE_LOVE_LETTER_LEVEL_REWARD
		slot4 = {}
		slot5 = #slot0_2 > 0 and {
			{
				type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.cancel,
				name = i18n("msgbox_text_cancel"),
				sound = SFX_CANCEL
			},
			{
				type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
				name = i18n("mail_get_oneclick"),
				func = function ()
					slot0_1:emit(TrophyGalleryMediator.ON_GET_ALL_LOVE_LETTER_REWARD, slot0_2)
				end,
				sound = SFX_CONFIRM
			}
		}
		slot4.btnList = slot5 or nil

		slot1(slot2, slot3, slot4)
	end, SFX_PANEL)
end

slot0_0.onInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = LoveLetterShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if slot2_1.shipGroup then
			slot0_1:emit(TrophyGalleryMediator.OPEN_DISPLAY_WINDOW, slot2_1.shipGroup.id)
		end
	end)

	slot0_1.cardItems[slot1] = slot2_1
end

slot0_0.onUpdateCard = function(slot0, slot1, slot2)
	local slot3, slot6, slot8, slot5_1
	slot3 = slot0.cardItems[slot2]

	if not slot3 then
		slot0:onInitCard(slot2)

		slot3 = slot0.cardItems[slot2]
	end

	slot5_1 = slot0.cardInfos[slot1 + 1]

	slot3:update(slot5_1)

	slot6 = pg.EasyRedDotMgr.GetInstance()
	slot8 = slot2.transform

	slot6:RegisterRedDot(slot8:Find("content/pick_up"), {
		"love_letter_level_up"
	}, function (slot0)
		local slot1
		slot1 = getProxy(LoveLetterProxy):GetGroupData(slot5_1.id)

		setActive(slot0, slot1:GetDisplayLevel() < slot1:GetMaxLevel() and slot1:CanLevelUp())
	end)
end

slot0_0.onReturnCard = function(slot0, slot1, slot2)
	local slot3
	if slot0.exited then
		return
	end

	slot3 = slot0.cardItems[slot2]

	if slot3 then
		slot3:clear()
	end

	slot0.cardItems[slot2] = nil
end

slot0_0.onBackPressed = function(slot0)
	if slot0._trophyDetailPanel:IsActive() then
		slot0._trophyDetailPanel:SetActive(false)
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
	local slot3
	slot0._loader:Clear()
	pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot0.toggleLoveLetter:Find("tip"))

	slot3 = slot0.rtCountLevelPanel
	slot4 = slot3
	slot5 = "info/icon/tip"

	pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot3.Find(slot4, slot5))

	for slot4, slot5 in pairs(slot0.cardItems) do
		pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot4.transform:Find("content/pick_up"))
	end

	slot0:UnOverlayPanel(slot0._blurPanel, slot0._tf)
	slot0._trophyDetailPanel:Dispose()
end

return slot0_0
