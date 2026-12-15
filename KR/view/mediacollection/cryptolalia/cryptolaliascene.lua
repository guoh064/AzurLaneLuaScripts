local slot0_0
slot0_0 = class("CryptolaliaScene", import("view.base.BaseUI"))
slot0_0.ON_UNLOCK = "CryptolaliaScene:ON_UNLOCK"
slot0_0.ON_DELETE = "CryptolaliaScene:ON_DELETE"
slot0_0.ON_SELECT = "CryptolaliaScene:ON_SELECT"

slot0_0.getUIName = function(slot0)
	return "CryptolaliaUI"
end

slot0_0.GetAllCryptolaliaShipRes = function()
	local slot0, slot7, slot8
	slot0 = {}

	for slot5, slot6 in ipairs(pg.soundstory_template.all) do
		slot7 = pg.soundstory_template[slot6]
		slot8 = slot7 and slot7.ship_id

		if slot8 then
			table.insert(slot0, "CryptolaliaShip/" .. slot8)
		end
	end

	return slot0
end

slot0_0.GetAllCryptolaliaAuditionRes = function()
	local slot0, slot7, slot8, slot9
	slot0 = {}

	for slot5, slot6 in ipairs(pg.soundstory_template.all) do
		slot7 = pg.soundstory_template[slot6]

		if slot7 then
			slot8 = slot7.audition_resource_CN
			slot9 = slot7.audition_resource_JP

			if slot8 and slot8 ~= "" then
				table.insert(slot0, "cue/" .. slot8 .. ".b")
			end

			if slot9 and slot9 ~= "" then
				table.insert(slot0, "cue/" .. slot9 .. ".b")
			end
		end
	end

	return slot0
end

slot0_0.getResource = function(slot0)
	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/CryptolaliaUI_atlas",
		"ui/CryptolaliaListui",
		"ui/CryptolaliaPurchaseWindowui",
		"ui/CryptolaliaResDeleteWindowui"
	}, slot0_0.GetAllCryptolaliaShipRes(), slot0_0.GetAllCryptolaliaAuditionRes()))
end

slot0_0.SetCryptolaliaList = function(slot0, slot1)
	slot0.cryptolaliaList = slot1
end

slot0_0.init = function(slot0_1)
	slot0_1.cg = slot0_1._tf:GetComponent(typeof(CanvasGroup))
	slot0_1.backBtn = slot0_1._tf:Find("Top/blur_panel/adapt/top/back_btn")
	slot0_1.auditionBtn = slot0_1._tf:Find("Main/audition/toggle")
	slot0_1.auditionBtnOn = slot0_1._tf:Find("Main/audition/toggle/on")
	slot0_1.auditionBtnOff = slot0_1._tf:Find("Main/audition/toggle/off")
	slot0_1.cdImg = slot0_1._tf:Find("Main/cd"):GetComponent(typeof(Image))
	slot0_1.cdSignatureImg = slot0_1._tf:Find("Main/cd/signature"):GetComponent(typeof(Image))
	slot0_1.shipName = slot0_1._tf:Find("Main/cd/name"):GetComponent(typeof(Text))
	slot0_1.timeLimit = slot0_1._tf:Find("Main/cd/timelimit")
	slot0_1.timeTxt = slot0_1._tf:Find("Main/cd/timelimit/Text"):GetComponent(typeof(Text))
	slot0_1.nameTxt = slot0_1._tf:Find("Main/name"):GetComponent(typeof(Text))
	slot0_1.authorTxt = slot0_1._tf:Find("Main/author"):GetComponent(typeof(Text))
	slot0_1.descTxt = slot0_1._tf:Find("Main/desc"):GetComponent(typeof(Text))
	slot0_1.signatureImg = slot0_1._tf:Find("Main/desc/signature"):GetComponent(typeof(Image))
	slot0_1.auditionTxt = slot0_1._tf:Find("Main/audition/mask/Text"):GetComponent("ScrollText")
	slot0_1.auditionEffect = slot0_1._tf:Find("Main/audition/p2/Lines"):GetComponent(typeof(Animation))

	slot0_1.auditionEffect:Play("anim_line_reset")

	slot0_1.btnsTr = slot0_1._tf:Find("Main/btns")
	slot0_1.lockBtn = slot0_1.btnsTr:Find("lock")
	slot0_1.downloadBtn = slot0_1.btnsTr:Find("download")
	slot0_1.downloadingBtn = slot0_1.btnsTr:Find("downloading")
	slot0_1.playBtn = slot0_1.btnsTr:Find("play")
	slot0_1.playPrevBtn = slot0_1.btnsTr:Find("play/prev")
	slot0_1.playNextBtn = slot0_1.btnsTr:Find("play/next")
	slot0_1.deleteBtn = slot0_1.btnsTr:Find("delete")
	slot0_1.stateBtn = slot0_1.btnsTr:Find("state")
	slot0_1.stateBtnTxt = slot0_1.stateBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.switchBtn = slot0_1.btnsTr:Find("switch")
	slot0_1.listBtn = slot0_1.btnsTr:Find("list")
	slot0_1.optionBtn = slot0_1._tf:Find("Top/blur_panel/adapt/top/option")
	slot0_1.purchaseWindow = CryptolaliaPurchaseWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.resDeleteWindow = CryptolaliaResDeleteWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.downloadMgr = CryptolaliaDownloadMgr.New()
	slot0_1.soundPlayer = CryptolaliaSoundPlayer.New()
	slot0_1.mainView = CryptolaliaMainView.New(slot0_1)
	slot0_1.listView = CryptolaliaListView.New(slot0_1._tf, slot0_1.event)
	slot0_1.scrollRect = CryptolaliaScrollRect.New(slot0_1._tf:Find("Main/list/tpl"), CryptolaliaScrollRectAnimation.New(slot0_1._tf))

	slot0_1.scrollRect:Make(function (slot0)
		slot0_1:OnItemUpdate(slot0)
	end, function (slot0)
		slot0_1:OnItemSelected(slot0:GetInitIndex())
	end)

	slot0_1.dftAniEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	setText(slot0_1._tf:Find("Main/cd/timelimit/label"), i18n("cryptolalia_timelimie"))
	setText(slot0_1.downloadingBtn:Find("label"), i18n("cryptolalia_label_downloading"))

	Input.multiTouchEnabled = false
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.cards = {}
	slot0_1.downloadReqList = {}

	parallelAsync({
		function (slot0)
			slot0_1.dftAniEvent:SetEndEvent(slot0)
		end,
		function (slot0)
			slot0_1:InitCryptolaliaList(slot0)
		end
	}, function ()
		slot0_1.dftAniEvent:SetEndEvent(nil)
		slot0_1.scrollRect:SetUp()
		slot0_1:ActiveDefault()
		slot0_1:RegisterEvent()
	end)
end

slot0_0.ActiveDefault = function(slot0)
	local slot1
	if not slot0.contextData.groupId then
		return
	end

	slot1 = -1

	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6 and slot6:IsSameGroup(slot0.contextData.groupId) then
			slot1 = slot5

			break
		end
	end

	if slot1 <= 0 then
		return
	end

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6:GetInitIndex() == slot1 then
			triggerButton(slot6._go)

			break
		end
	end
end

slot0_0.OnItemUpdate = function(slot0, slot1_1)
	local slot3
	slot3 = slot0.displays[slot1_1:GetInitIndex()]

	slot1_1:Interactable(false)

	if not slot3 then
		return
	end

	slot1_1:Interactable(true)
	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot3:GetShipGroupId(), "icon", function (slot0)
		slot1_1:UpdateSprite(slot0)
	end)

	slot0.cards[slot3.id] = slot1_1
end

slot0_0.OnItemSelected = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot0.displays[slot1]

	if not slot2 then
		return
	end

	if not slot0.langType or not slot2:ExistLang(slot0.langType) or slot0.selectedIndex ~= slot1 then
		slot0.langType = slot2:GetDefaultLangType()
	end

	slot5 = slot0.downloadMgr:IsDownloadState(Cryptolalia.BuildCpkPath(slot2:GetCpkName(slot0.langType)))

	if slot5 and slot0.downloadReqList[slot2.id] == nil then
		slot0:OnUpdateForResDownload("ReConnection", slot2, slot1)
	end

	slot0.mainView:Flush(slot2, slot0.langType, slot5)

	slot0.selectedIndex = slot1

	if slot0.auditionFlag then
		triggerButton(slot0.auditionBtn)
	end
end

slot0_0.Filter = function(slot0)
	local slot1
	slot1 = {}
	slot2 = ipairs
	slot3 = slot0.cryptolaliaList or {}

	for slot5, slot6 in slot2(slot3) do
		if slot6:InTime() or not slot6:IsLock() then
			table.insert(slot1, slot6)
		end
	end

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetSortIndex()
		slot3 = slot1:GetSortIndex()

		if slot2 == slot3 then
			return slot0.id < slot1.id
		else
			return slot2 < slot3
		end
	end)

	return slot1
end

slot0_0.InitCryptolaliaList = function(slot0, slot1)
	slot0.displays = slot0:FillEmptyDisplayIfNeed(slot0:Filter())

	slot0.scrollRect:Align(#slot0.displays, slot1)
end

slot0_0.FillEmptyDisplayIfNeed = function(slot0, slot1)
	local slot2, slot7
	slot2 = {}
	slot6 = #slot1

	for slot6 = 1, math.max(5, slot6) do
		slot7 = defaultValue(slot1[slot6], false)

		if slot6 % 2 == 0 then
			table.insert(slot2, slot7)
		else
			table.insert(slot2, 1, slot7)
		end
	end

	return slot2
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UNLOCK, function (slot0, slot1)
		slot0_1:OnUnlockCryptolalia(slot1)
	end)
	slot0_1:bind(slot0_0.ON_DELETE, function (slot0)
		if not slot0_1.selectedIndex then
			return
		end

		slot0_1:OnItemSelected(slot0_1.selectedIndex)
	end)
	slot0_1:bind(slot0_0.ON_SELECT, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.cards[slot1]

		if slot2 then
			triggerButton(slot2._go)
		end
	end)
	onButton(slot0_1, slot0_1.optionBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex]

		if not slot0 then
			return
		end

		if not slot0:IsMultiVersion() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("cryptolalia_coming_soom"))

			return
		end

		slot0_1.langType = 1 - slot0_1.langType

		slot0_1:OnItemSelected(slot0_1.selectedIndex)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.listBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex]

		if slot0 then
			slot0_1.listView:ExecuteAction("Show", slot0_1:Filter(), slot0_1.langType, slot0.id, slot0_1.scrollRect)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.deleteBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex]

		if slot0 and slot0:IsPlayableState(slot0_1.langType) then
			slot0_1.resDeleteWindow:ExecuteAction("Show", slot0, slot0_1.langType)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.playBtn:Find("play"), function ()
		if not slot0_1.selectedIndex then
			return
		end

		slot0_1:PlayVedio(slot0_1.selectedIndex)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.playNextBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex + 1]

		if slot0 then
			slot0_1:emit(slot0_0.ON_SELECT, slot0.id)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.playPrevBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex - 1]

		if slot0 then
			slot0_1:emit(slot0_0.ON_SELECT, slot0.id)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.downloadBtn, function ()
		if not slot0_1.selectedIndex then
			return
		end

		slot0_1:DownloadRes(slot0_1.selectedIndex)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lockBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex]

		if slot0 and slot0:IsLockState() then
			slot0_1.purchaseWindow:ExecuteAction("Show", slot0, slot0_1.langType)
		end
	end, SFX_PANEL)

	slot0_1.auditionFlag = false

	onButton(slot0_1, slot0_1.auditionBtn, function ()
		local slot0
		if not slot0_1.selectedIndex then
			return
		end

		slot0 = slot0_1.displays[slot0_1.selectedIndex]

		if not slot0 then
			return
		end

		slot0_1.auditionFlag = not slot0_1.auditionFlag

		if slot0_1.auditionFlag then
			slot0_1:PlayAudition(slot0)
			pg.BgmMgr.GetInstance():StopPlay()
		else
			slot0_1:ClearAuditionTimer()
			slot0_1.soundPlayer:Stop()
			slot0_1.auditionEffect:Play("anim_line_reset")
			pg.BgmMgr.GetInstance():ContinuePlay()
		end

		slot0_1:UpdateAudition(slot0_1.auditionFlag)
	end, SFX_PANEL)
	slot0_1:UpdateAudition(slot0_1.auditionFlag)
end

slot0_0.UpdateAudition = function(slot0, slot1)
	setActive(slot0.auditionBtnOn, slot1)
	setActive(slot0.auditionBtnOff, not slot1)
end

slot0_0.PlayAudition = function(slot0_1, slot1)
	local slot2, slot5
	slot0_1:ClearAuditionTimer()

	slot2 = slot0_1.auditionEffect

	slot2:Play("anim_line_loop")

	slot2 = getProxy(PlayerProxy)
	slot2 = slot2:getRawData()
	slot2 = slot2:GetFlagShip()
	slot5 = slot0_1.soundPlayer

	slot5:Load(slot1:GetAudition(slot0_1.langType), slot1:GetAuditionVoice(slot0_1.langType), 0, function (slot0)
		slot0_1.timer = Timer.New(function ()
			if slot0_1.auditionFlag then
				triggerButton(slot0_1.auditionBtn)
			end
		end, slot0, 1)

		slot0_1.timer:Start()
	end)
end

slot0_0.ClearAuditionTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.IsDownloading = function(slot0, slot1)
	if not slot1 then
		return false
	end

	if slot1:ExistLang(Cryptolalia.LANG_TYPE_CH) and slot0.downloadMgr:IsDownloadState(Cryptolalia.BuildCpkPath(slot1:GetCpkName(Cryptolalia.LANG_TYPE_CH))) then
		return true
	end

	if slot1:ExistLang(Cryptolalia.LANG_TYPE_JP) and slot0.downloadMgr:IsDownloadState(Cryptolalia.BuildCpkPath(slot1:GetCpkName(Cryptolalia.LANG_TYPE_JP))) then
		return true
	end

	return false
end

slot0_0.DownloadRes = function(slot0, slot1)
	local slot2
	slot2 = ipairs
	slot3 = slot0.displays or {}

	for slot5, slot6 in slot2(slot3) do
		if slot0:IsDownloading(slot6) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("cryptolalia_download_task_already_exists", slot6:GetName()))

			return
		end
	end

	if IsUnityEditor then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_open"))

		return
	end

	slot2 = slot0.displays[slot1]

	originalPrint(slot2:IsDownloadableState(slot0.langType))

	if slot2 and slot2:IsDownloadableState(slot0.langType) and not slot0.downloadReqList[slot2.id] then
		originalPrint("Downloading............")
		slot0:OnUpdateForResDownload("Request", slot2, slot1)
		slot0:OnItemSelected(slot0.selectedIndex)
	end
end

slot0_0.OnUpdateForResDownload = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5
	slot4 = slot2_1:GetCpkName(slot0_1.langType)
	slot5 = Cryptolalia.BuildCpkPath(slot4)

	slot0_1.downloadMgr[slot1](slot0_1.downloadMgr, {
		Cryptolalia.BuildSubtitlePath(slot4),
		slot5
	}, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.downloadReqList[slot2_1.id]

		if not slot2 or slot2.index ~= slot0_1.selectedIndex then
			return
		end

		if slot1 == CryptolaliaDownloadMgr.PROGRESS_FINISH or slot1 == CryptolaliaDownloadMgr.PROGRESS_ERROR then
			slot0_1.downloadReqList[slot2_1.id] = nil
			slot0_1.cg.blocksRaycasts = false

			onNextTick(function ()
				slot0_1:OnItemSelected(slot0_1.selectedIndex)

				slot0_1.cg.blocksRaycasts = true
			end)

			if slot1 == CryptolaliaDownloadMgr.PROGRESS_FINISH then
				pg.TipsMgr.GetInstance():ShowTips(i18n("cryptolalia_download_done"))
			end
		else
			setSlider(slot0_1.downloadingBtn, 0, 1, slot1)
		end
	end)

	slot0_1.downloadReqList[slot2_1.id] = {
		index = slot3
	}
end

slot0_0.PlayVedio = function(slot0, slot1)
	local slot2
	slot2 = slot0.displays[slot1]

	if slot2 and slot2:IsPlayableState(slot0.langType) then
		slot3 = pg.BgmMgr.GetInstance()

		slot3:StopPlay()

		slot5 = CryptolaliaVedioPlayer.New(slot0._tf)

		slot5:Play(slot2:GetCpkName(slot0.langType), slot2:GetCaptionsColor(), function ()
			pg.BgmMgr.GetInstance():ContinuePlay()
		end)

		slot0.player = slot5
	end
end

slot0_0.OnUnlockCryptolalia = function(slot0, slot1)
	local slot2
	for slot5, slot6 in ipairs(slot0.cryptolaliaList) do
		if slot6.id == slot1 then
			slot6:Unlock()
		end
	end

	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6 and slot6.id == slot1 then
			slot6:Unlock()
		end
	end

	if not slot0.selectedIndex then
		return
	end

	slot2 = slot0.displays[slot0.selectedIndex]

	if slot2 and slot2.id == slot1 then
		slot0:OnItemSelected(slot0.selectedIndex)
	end

	if slot0.purchaseWindow and slot0.purchaseWindow:GetLoaded() and slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:Hide()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.purchaseWindow and slot0.purchaseWindow:GetLoaded() and slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:Hide()

		return
	end

	if slot0.resDeleteWindow and slot0.resDeleteWindow:GetLoaded() and slot0.resDeleteWindow:isShowing() then
		slot0.resDeleteWindow:Hide()

		return
	end

	if slot0.listView and slot0.listView:GetLoaded() and slot0.listView:isShowing() then
		slot0.listView:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:ClearAuditionTimer()

	if slot0.scrollRect then
		slot0.scrollRect:Dispose()

		slot0.scrollRect = nil
	end

	slot0.downloadReqList = nil

	if slot0.purchaseWindow then
		slot0.purchaseWindow:Destroy()

		slot0.purchaseWindow = nil
	end

	if slot0.resDeleteWindow then
		slot0.resDeleteWindow:Destroy()

		slot0.resDeleteWindow = nil
	end

	if slot0.mainView then
		slot0.mainView:Dispose()

		slot0.mainView = nil
	end

	if slot0.player then
		slot0.player:Dispose()

		slot0.player = nil
	end

	if slot0.downloadMgr then
		slot0.downloadMgr:Dispose()

		slot0.downloadMgr = nil
	end

	if slot0.listView then
		slot0.listView:Destroy()

		slot0.listView = nil
	end

	slot0.cards = nil

	if slot0.soundPlayer then
		slot0.soundPlayer:Dispose()

		slot0.soundPlayer = nil
	end

	Input.multiTouchEnabled = true
end

return slot0_0
