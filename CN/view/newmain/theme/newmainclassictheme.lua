local slot0_0
slot0_0 = class("NewMainClassicTheme", import(".NewMainSceneBaseTheme"))

slot0_0.getUIName = function(slot0)
	return "NewMainClassicTheme"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.adapterView = MainAdpterView.New(slot0._tf:Find("top_bg"), slot0._tf:Find("bottom_bg"), slot0._tf:Find("bg/right"))

	slot0.changeView:SetAsmrTurnningParent(slot0._tf:Find("frame/right/asmrToggleContainer"))
end

slot0_0.PlayEnterAnimation = function(slot0, slot1, slot2)
	slot0.adapterView:Init()
	slot0_0.super.PlayEnterAnimation(slot0, slot1, slot2)
end

slot0_0._FoldPanels = function(slot0, slot1, slot2, slot3)
	slot0_0.super._FoldPanels(slot0, slot1, slot2)
	slot0.adapterView:Fold(slot1, slot2)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.adapterView then
		slot0.adapterView:Dispose()

		slot0.adapterView = nil
	end
end

slot0_0.SetEffectPanelVisible = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.panels) do
		if isa(slot6, MainRightPanel) then
			slot6:SetEffectVisible(slot1)
		end
	end
end

slot0_0.GetCalibrationBG = function(slot0)
	return "mainui_calibration"
end

slot0_0.GetPbList = function(slot0)
	return {
		slot0._tf:Find("frame/chatPreview"),
		slot0._tf:Find("frame/eventPanel")
	}
end

slot0_0.GetPaintingOffset = function(slot0, slot1)
	return MainPaintingShift.New({
		-600,
		-10,
		170,
		0,
		170,
		0,
		1,
		1,
		1
	})
end

slot0_0.GetWordView = function(slot0)
	return MainWordView.New(slot0._tf:Find("chat"), slot0.event)
end

slot0_0.GetTagView = function(slot0)
	return MainTagsView.New(slot0._tf:Find("frame/bottom/tags"), slot0.event)
end

slot0_0.GetTopPanel = function(slot0)
	return MainTopPanel.New(slot0._tf:Find("frame/top"), slot0.event, slot0.contextData)
end

slot0_0.GetRightPanel = function(slot0)
	return MainRightPanel.New(slot0._tf:Find("frame/right"), slot0.event, slot0.contextData)
end

slot0_0.GetLeftPanel = function(slot0)
	return MainLeftPanel.New(slot0._tf:Find("frame/left"), slot0.event, slot0.contextData)
end

slot0_0.GetBottomPanel = function(slot0)
	return MainBottomPanel.New(slot0._tf:Find("frame/bottom"), slot0.event, slot0.contextData)
end

slot0_0.GetIconView = function(slot0)
	return MainIconView.New(slot0._tf:Find("frame/char"))
end

slot0_0.GetChatRoomView = function(slot0)
	return MainChatRoomView.New(slot0._tf:Find("frame/chatPreview"), slot0.event)
end

slot0_0.GetBannerView = function(slot0)
	return MainBannerView.New(slot0._tf:Find("frame/eventPanel"), slot0.event)
end

slot0_0.GetActBtnView = function(slot0)
	return MainActivityBtnView.New(slot0._tf:Find("frame/linkBtns"), slot0.event)
end

slot0_0.GetBuffView = function(slot0)
	return MainBuffView.New(slot0._tf:Find("frame/buffs"), slot0.event)
end

slot0_0.GetCalibrationView = function(slot0)
	return MainCalibrationPage.New(slot0._tf, slot0.event)
end

slot0_0.GetChangeSkinView = function(slot0)
	return MainChangeSkinView.New(slot0._tf:Find("frame/bottom/change_skin"), slot0.event)
end

slot0_0.GetAsmrChatView = function(slot0)
	return MainAsmrChatView.New(slot0._tf:Find("frame/bottom/asmr_chat"), slot0.event)
end

slot0_0.GetNpcFlag = function(slot0)
	return slot0._tf:Find("frame/top/npc")
end

slot0_0.RegisterRedDots = function(slot0)
	local slot3, slot4, slot9, slot11, slot1_1, slot2_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot1_1 = pg.EasyRedDotMgr.GetInstance()
	slot2_1 = {}

	slot3 = function(slot0, slot1, slot2)
		slot1_1:RegisterRedDot(slot0, slot1, slot2)
		table.insert(slot2_1, slot0)
	end

	slot3(slot0._tf:Find("frame/bottom/taskButton/tip"), {
		"TASK"
	}, function (slot0)
		setActive(slot0, getProxy(TaskProxy):getCanReceiveCount() > 0 or getProxy(AvatarFrameProxy):getCanReceiveCount() > 0)
	end)

	slot4 = slot0._tf:Find("frame/right/mailButton")
	slot5_1 = findTF(slot4, "unread")
	slot6_1 = findTF(slot4, "read")
	slot7_1 = findTF(slot4, "attachmentLabel")
	slot8_1 = findTF(slot7_1, "attachmentCountText"):GetComponent(typeof(Text))
	slot9 = getProxy(MailProxy)

	if slot9.total == math.clamp(slot9.total, MAIL_COUNT_LIMIT * 0.9, MAIL_COUNT_LIMIT) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("warning_mail_max_1", slot9.total, MAIL_COUNT_LIMIT))
	end

	slot3(slot4, {
		"MAIL"
	}, function (slot0)
		local slot1, slot2
		slot1 = getProxy(MailProxy):GetUnreadCount()
		slot2 = 99

		if slot1 > 0 then
			SetActive(slot7_1, true)
			SetActive(slot6_1, false)
			SetActive(slot5_1, true)

			slot0:GetComponent(typeof(Button)).targetGraphic = slot5_1:GetComponent(typeof(Image))
			slot8_1.text = slot2 < slot1 and slot2 .. "+" or tostring(slot1)
		else
			SetActive(slot6_1, true)
			SetActive(slot5_1, false)
			SetActive(slot7_1, false)

			slot0:GetComponent(typeof(Button)).targetGraphic = slot6_1:GetComponent(typeof(Image))
		end
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/bottom/buildButton/tip"), {
		"BUILD"
	}, function (slot0)
		setActive(slot0, getProxy(BuildShipProxy):getFinishCount() > 0 or tobool(getProxy(ActivityProxy):IsShowFreeBuildMark(true)))
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/bottom/guildButton/tip"), {
		"GUILD"
	}, function (slot0)
		setActive(slot0, getProxy(GuildProxy):ShouldShowTip())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/top/tip"), {
		"ATTIRE"
	}, function (slot0)
		setActive(slot0, getProxy(AttireProxy):IsShowRedDot() or getProxy(SettingsProxy):ShouldEducateCharTip() or getProxy(ActivityProxy):IsTipLoveLetterMail())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/memoryButton/tip"), {
		"MEMORY_REVIEW"
	}, function (slot0)
		local slot2, slot1_2
		slot1_2 = getProxy(PlayerProxy)
		slot2 = slot1_2
		slot1_2 = slot1_2.getRawData(slot2)
		slot2 = slot1_2 and _.any(pg.memory_group.all, function (slot0)
			return PlayerPrefs.GetInt("MEMORY_GROUP_NOTIFICATION" .. slot1_2.id .. " " .. slot0, 0) == 1
		end)

		if not slot2 and getProxy(LoveLetterProxy):getRawData() and getProxy(LoveLetterProxy):IsTipUnlockLetter() then
			slot2 = true
		end

		setActive(slot0, tobool(slot2))
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/collectionButton/tip"), {
		"COLLECTION"
	}, function (slot0)
		setActive(slot0, getProxy(CollectionProxy):hasFinish() or getProxy(AppreciateProxy):isGalleryHaveNewRes() or getProxy(AppreciateProxy):isMusicHaveNewRes() or getProxy(AppreciateProxy):isMangaHaveNewRes())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/friendButton/tip"), {
		"FRIEND"
	}, function (slot0)
		setActive(slot0, getProxy(NotificationProxy):getRequestCount() > 0 or getProxy(FriendProxy):getNewMsgCount() > 0)
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/left/commissionButton/tip"), {
		"COMMISSION"
	}, function (slot0)
		setActive(slot0, getProxy(PlayerProxy):IsShowCommssionTip())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/settingButton/tip"), {
		"SETTING"
	}, function (slot0)
		setActive(slot0, PlayerPrefs.GetInt("firstIntoOtherPanel", 0) == 0)
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/noticeButton/tip"), {
		"SERVER"
	}, function (slot0)
		setActive(slot0, #getProxy(ServerNoticeProxy):getServerNotices(false) > 0 and getProxy(ServerNoticeProxy):hasNewNotice())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/bottom/technologyButton/tip"), {
		"BLUEPRINT"
	}, function (slot0)
		setActive(slot0, getProxy(TechnologyProxy):IsShowTip())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/right/combatBtn/tip"), {
		"EVENT"
	}, function (slot0)
		setActive(slot0, getProxy(EventProxy):hasFinishState() or LimitChallengeConst.IsShowRedPoint() or getProxy(ChapterAutoProxy):IsAllCommissionFinish(ChapterAutoProxy.TYPE.WORLD) or getProxy(ChapterAutoProxy):IsShowTipInBattleUI())
	end)

	slot11 = slot0._tf

	slot3(slot11:Find("frame/bottom/liveButton/tip"), {
		"COURTYARD",
		"SCHOOL",
		"COMMANDER",
		"DORM3D_SHOP_TIMELIMIT",
		"EDUCATE_NEW_CHILD",
		"ISLAND_3D"
	}, function (slot0)
		local slot1, slot3
		slot1 = getProxy(PlayerProxy):getRawData()
		slot2 = false

		if slot1.level >= 40 then
			slot3 = getProxy(CommanderProxy):IsFinishAllBox()
			slot2 = not LOCK_CATTERY and (slot3 or getProxy(CommanderProxy):AnyCatteryExistOP() or getProxy(CommanderProxy):AnyCatteryCanUse()) or slot3
		end

		slot3 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot1.level, "SelectDorm3DMediator")

		setActive(slot0, getProxy(DormProxy):IsShowRedDot() or getProxy(NavalAcademyProxy):IsShowTip() or slot2 or slot3 and Dorm3dShopUI.ShouldShowAllTip() or NewEducateHelper.IsShowNewChildTip() or getProxy(SystemTipProxy):IsIslandRedDotTip())
	end)

	return slot2_1
end

slot0_0.OnAsmrTurnning = function(slot0, slot1)
	slot0_0.super.OnAsmrTurnning(slot0, slot1)
	setActive(findTF(slot0._tf, "top_bg"), not slot1)
	setActive(findTF(slot0._tf, "bottom_bg"), not slot1)
	setActive(findTF(slot0._tf, "bg"), not slot1)

	GetOrAddComponent(findTF(slot0._tf, "frame"), typeof(CanvasGroup)).alpha = slot1 ~= true and 1 or 0
	GetOrAddComponent(findTF(slot0._tf, "frame"), typeof(CanvasGroup)).interactable = slot1 ~= true and true or false
end

return slot0_0
