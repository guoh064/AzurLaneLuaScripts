local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("DreamlandScene", import("view.base.BaseUI"))
slot0_0.EVENT_SWITCH_TIME = "DreamlandScene:EVENT_SWITCH_TIME"
slot0_0.ON_DATA_UPDATE = "DreamlandScene:ON_DATA_UPDATE"
slot0_0.ON_SPRING_DATA_UPDATE = "DreamlandScene:ON_SPRING_DATA_UPDATE"
slot0_0.ON_SPRING_OP = "DreamlandScene:ON_SPRING_OP"
slot1_0 = {
	DAY = 1,
	NIGHT = 3,
	DUSK = 2
}

slot0_0.getThemeName = function(slot0, slot1)
	if slot1 == slot1_0.DAY then
		return "DreamlandDay", "story-fantasyland-summer"
	elseif slot1 == slot1_0.DUSK then
		return "DreamlandDusk", "story-island-soft"
	elseif slot1 == slot1_0.NIGHT then
		return "DreamlandNight", "story-fantasyland-light"
	end

	return ""
end

slot0_0.getUIName = function(slot0)
	return "DreamlandUI"
end

slot0_0.PlayBGM = function(slot0)
end

slot0_0._PlayBGM = function(slot0)
	if slot0._bgm then
		slot0:StopBgm()

		slot0._bgm = nil
	end

	slot1, slot2 = slot0:getThemeName(slot0.period)

	pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)

	slot0._bgm = slot2
end

slot0_0.init = function(slot0)
	slot0.cg = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.themeContainer = slot0._tf:Find("scrollrect/content")
	slot0.storyTpl = slot0._tf:Find("scrollrect/content/story")
	slot0.storyTplSub = slot0._tf:Find("scrollrect/content/story/tpl")
	slot0.storyTxt = slot0.storyTpl:Find("tpl/Text"):GetComponent(typeof(Text))
	slot0.scrollContent = slot0._tf:Find("scrollrect/content")
	slot0.scrollrectTr = slot0._tf:Find("scrollrect")
	slot0.scrollrect = slot0.scrollrectTr:GetComponent(typeof(ScrollRect))
	slot0.timeBtn = slot0._tf:Find("adapt/time")
	slot1 = slot0._tf
	slot0.maskTr = slot1:Find("mask")
	slot0.chatPage = DreamlandChatPage.New(slot0._tf, slot0.event)
	slot0.switcherPage = DreamlandSwitcherPage.New(slot0._tf, slot0.event)
	slot0.handBookPage = DreamlandHandbookPage.New(slot0._tf, slot0.event)
	slot0.hotSpringPage = DreamlandHotSpringPage.New(slot0._tf, slot0.event)
	slot0.spinePlayer = DreamlandSpinePlayer.New()
	slot0.pages = {
		slot0.chatPage,
		slot0.switcherPage,
		slot0.handBookPage,
		slot0.hotSpringPage
	}
	slot0.shipTpl = slot0._tf:Find("root/ship")
	slot0.handbookTip = slot0._tf:Find("adapt/handbook/tip")
	slot0.hotSpringTip = slot0._tf:Find("adapt/hotspring/tip")
end

slot0_0.InitData = function(slot0)
	local slot1, slot2
	slot0.period = slot0:GetDefaultTheme()
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_DREAMLAND)
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)

	assert(slot1 and slot2)

	slot0.gameData = DreamlandData.New(slot1, slot2)
	slot0.shipAgentList = {}
end

slot0_0.UpdateActivity = function(slot0, slot1, slot2)
	if not slot0.gameData then
		return
	end

	slot0.gameData:UpdateActivityData(slot1)
	slot0:emit(slot0_0.ON_DATA_UPDATE, {
		data = slot0.gameData,
		cmd = slot2
	})

	if slot2 == DreamlandData.OP_RECORD_EXPLORE then
		slot0:InitExploreObjs()
	end

	slot0:UpdateTip()
end

slot0_0.UpdateSpringActivity = function(slot0, slot1)
	if not slot0.gameData then
		return
	end

	slot0.gameData:UpdateSpringActivityData(slot1)
	slot0:InitHotSpringCharacters()
	slot0:UpdateTimeBtn()
	slot0:UpdateTip()
	slot0:emit(slot0_0.ON_SPRING_DATA_UPDATE, {
		data = slot0.gameData
	})
end

slot0_0.didEnter = function(slot0)
	slot0:InitData()
	slot0:SetUp(true)
	slot0:EnableUpdate()
	slot0:UpdateTip()
	slot0:UpdateTimeBtn()
end

slot0_0.UpdateTip = function(slot0)
	setActive(slot0.handbookTip, slot0.gameData:ExistAnyMapOrExploreAward())
	setActive(slot0.hotSpringTip, false)
end

slot0_0.EnableUpdate = function(slot0)
	if not slot0.handle then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)
	end

	UpdateBeat:AddListener(slot0.handle)
end

slot0_0.DisableUpdate = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

slot0_0.SetUp = function(slot0_1, slot1_1)
	slot0_1.cg.blocksRaycasts = false

	seriesAsync({
		function (slot0)
			slot0_1:SwitchTheme(slot0_1.period, slot1_1, slot0)
		end,
		function (slot0)
			if not slot1_1 then
				slot0()

				return
			end

			slot0_1:GenPlayableStoryPoint(slot0)
		end,
		function (slot0)
			slot0_1:InitThemeMask()
			slot0_1:InitExploreObjs()
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:FocusStory(slot0)
		end,
		function (slot0)
			slot0_1:InitHotSpringCharacters(slot0)
		end
	}, function ()
		slot0_1.isSetUp = true

		if slot1_1 then
			slot0_1:RegisterEvent()
		end

		slot0_1.cg.blocksRaycasts = true
	end)
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:BindEvent()
	onButton(slot0_1, slot0_1._tf:Find("adapt/back"), function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.dream_land_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/handbook"), function ()
		slot0_1.handBookPage:ExecuteAction("Show", slot0_1.gameData)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/hotspring"), function ()
		slot0_1.hotSpringPage:ExecuteAction("Show", slot0_1.gameData)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.timeBtn, function ()
		slot0_1.switcherPage:ExecuteAction("Show", slot0_1.period)
	end, SFX_PANEL)

	if slot0_1.gameData:IsFirstEvent() or slot0_1.gameData:IsLastEvent() then
		triggerButton(slot0_1.storyTpl)
	end
end

slot0_0.UpdateTimeBtn = function(slot0)
	setActive(slot0.timeBtn, slot0.gameData:IsFinishAllEvent())
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.EVENT_SWITCH_TIME, function (slot0, slot1)
		if slot0_1.period == slot1 then
			return
		end

		slot0_1.period = slot1

		slot0_1:SetUp(false)
	end)
	slot0_1:bind(slot0_0.ON_SPRING_OP, function (slot0)
		if slot0_1.spinePlayer then
			slot0_1.spinePlayer:ClearEffects()
		end
	end)
end

slot0_0.InitThemeMask = function(slot0)
	local slot1, slot3, slot2_1
	if not slot0.themeMask then
		return
	end

	slot1 = slot0.gameData
	slot2_1 = DreamlandUtil.List2Map(slot1:FindUnlockMaps(), "id")
	slot3 = slot0.themeMask.transform

	slot3:SetAsLastSibling()
	eachChild(slot0.themeMask, function (slot0)
		setActive(slot0, slot2_1[tonumber(slot0.name)] == nil)
	end)
end

slot0_0.InitExploreObjs = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.gameData
	slot2_1 = DreamlandUtil.List2Map(slot1:FindCanInteractionExploreObj(), "pic")

	eachChild(slot0_1.theme, function (slot0)
		local slot2
		if slot0.name ~= "bgs" then
			slot2 = slot2_1[string.split(slot0.name, "#")[1]]

			slot0_1:EnableOrDisableInteraction(slot0, slot2, slot2 ~= nil)
		end
	end)
end

slot0_0.EnableOrDisableInteraction = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4, slot5
	removeOnButton(slot1_1)

	slot4 = slot0_1.spineAnimUIList[slot1_1.name]
	slot5 = slot1_1:Find("effect")

	if not slot3 or not slot4 then
		if slot5 then
			setActive(slot5, false)
		end

		return
	end

	onButton(slot0_1, slot1_1, function ()
		local slot0
		slot0_1.spinePlayer:Play(slot0_1.theme, slot1_1, slot0_1.spineAnimUIList, slot2_1)

		if slot0_1.gameData:ShouldShowChatTip(slot2_1.id) then
			slot0_1.chatPage:ExecuteAction("Show", slot2_1)

			slot0 = slot0_1.gameData:FindMapIdByExploreId(slot2_1.id)

			assert(slot0)
			slot0_1:emit(DreamlandMediator.RECORD_EXPLORE, slot0_1.gameData:GetActivityId(), slot0, slot2_1.id)
		end
	end, SFX_PANEL)

	if slot5 then
		setActive(slot5, slot0_1.gameData:ShouldShowChatTip(slot2_1.id))
	end
end

slot0_0.GenPlayableStoryPoint = function(slot0_1, slot1)
	local slot2_1
	slot0_1:ClearStoryPoint()

	slot2_1 = slot0_1.gameData:FindPlayableStory()

	if not slot2_1 then
		slot1()

		return
	end

	setActive(slot0_1.storyTplSub, false)
	setActive(slot0_1.storyTpl, true)

	slot0_1.storyTpl.localPosition = Vector3(slot2_1.pos.x, slot2_1.pos.y, 0)
	slot0_1.storyTxt.text = slot2_1.name

	onButton(slot0_1, slot0_1.storyTpl, function ()
		slot0_1:PlayStory(slot2_1)
	end, SFX_PANEL)

	if slot1 then
		slot1()
	end
end

slot0_0.FocusStory = function(slot0_1, slot1_1)
	local slot2, slot3
	if not isActive(slot0_1.storyTpl) then
		slot1_1()

		return
	end

	slot2 = slot0_1.storyTpl

	slot2:SetAsLastSibling()

	slot0_1.scrollrect.enabled = false
	slot3 = LeanTween.moveLocal(slot0_1.scrollContent.gameObject, DreamlandUtil.CalcFocusPosition(slot0_1.scrollContent, slot0_1.scrollrectTr, slot0_1.storyTpl.localPosition), 0.5)
	slot3 = slot3:setEase(LeanTweenType.easeOutExpo)

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.storyTplSub, true)

		slot0_1.scrollrect.enabled = true

		slot1_1()
	end))
end

slot0_0.PlayStory = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		pg.NewStoryMgr.GetInstance():Play(slot1_1.story, slot0)
	end)

	if slot1_1.bg ~= slot0_1.period then
		table.insert(slot2, function (slot0)
			slot0_1:GenPlayableStoryPoint(slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1.period = slot1_1.bg

			slot0_1:SetUp(false)
			slot0()
		end)
	else
		table.insert(slot2, function (slot0)
			slot0_1.cg.blocksRaycasts = false

			slot0()
		end)
		table.insert(slot2, function (slot0)
			slot0_1:PlayUnlockAnimation(slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1:InitThemeMask()
			slot0_1:InitExploreObjs()
			slot0_1:GenPlayableStoryPoint(slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1:FocusStory(slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1.cg.blocksRaycasts = true

			slot0()
		end)
	end

	seriesAsync(slot2, function ()
		if slot0_1.gameData:IsLastEvent() then
			triggerButton(slot0_1.storyTpl)
		end
	end)
end

slot0_0.PlayUnlockAnimation = function(slot0, slot1)
	slot1()
end

slot0_0.ClearStoryPoint = function(slot0)
	setActive(slot0.storyTpl, false)
end

slot0_0.SetUpSpine = function(slot0, slot1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot1:GetComponentsInChildren(typeof(Spine.Unity.SkeletonGraphic)):ToTable()) do
		slot9 = slot8.gameObject
		slot10 = GetOrAddComponent(slot9, typeof(SpineAnimUI))

		slot10:SetAction(DreamlandUtil.GetSpineNormalAction(slot0.gameData:GetExploreSubType(string.split(slot9.gameObject.transform.parent.name, "#")[1])), 0)

		slot3[slot9.transform.parent.name] = slot10
	end

	return slot3
end

slot0_0.SwitchTheme = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = false

	if slot0_1.cg.blocksRaycasts then
		slot0_1.cg.blocksRaycasts = false
		slot4_1 = true
	end

	slot5_1 = slot0_1:getThemeName(slot1)

	if slot5_1 == "" or slot0_1.theme and slot0_1.theme.name == slot5_1 then
		slot3_1()

		return
	end

	slot0_1:RecordTheme(slot1)
	setActive(slot0_1.maskTr, true)
	seriesAsync({
		function (slot0)
			if slot2_1 then
				slot0()

				return
			end

			slot0_1:SwitchAnim(0, 1, slot0)
		end,
		function (slot0)
			slot0_1:LoadThemeMask(slot0)
		end,
		function (slot0)
			slot0_1:UnloadTheme()
			slot0_1:_PlayBGM(slot0_1.period)
			slot0_1:LoadTheme(slot5_1, slot0)
		end,
		function (slot0)
			if slot2_1 then
				slot0()

				return
			end

			slot0_1:SwitchAnim(1, 0, slot0)
		end
	}, function ()
		setActive(slot0_1.maskTr, false)

		if slot4_1 then
			slot0_1.cg.blocksRaycasts = true
		end

		slot3_1()
	end)
end

slot0_0.SwitchAnim = function(slot0_1, slot1, slot2, slot3)
	LeanTween.value(slot0_1.maskTr.gameObject, slot1, slot2, 0.5):setOnUpdate(System.Action_float(function (slot0)
		GetOrAddComponent(slot0_1.maskTr, typeof(CanvasGroup)).alpha = slot0
	end)):setOnComplete(System.Action(slot3))
end

slot0_0.RecordTheme = function(slot0, slot1)
	PlayerPrefs.SetInt("dreamland_theme_id" .. getProxy(PlayerProxy):getRawData().id, slot1)
	PlayerPrefs.Save()
end

slot0_0.GetDefaultTheme = function(slot0)
	return PlayerPrefs.GetInt("dreamland_theme_id" .. getProxy(PlayerProxy):getRawData().id, 1)
end

slot0_0.LoadThemeMask = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.themeMask then
		slot1_1()

		return
	end

	if slot0_1.gameData:IsUnlockAll() then
		slot1_1()

		return
	end

	slot2 = slot0_1._loader
	slot0_1.requestMask = slot2:GetPrefab("ui/DreamlandMask", "", true, function (slot0)
		slot0_1.themeMask = slot0

		setParent(slot0, slot0_1.themeContainer)
		slot1_1()
	end)
end

slot0_0.UnLoadThemeMask = function(slot0)
	if slot0.themeMask then
		slot0.themeMask = nil
	end

	if slot0.requestMask then
		slot0._loader:CancelRequest(slot0.requestMask)

		slot0.requestMask = nil
	end
end

slot0_0.GetNodeInfoFromTheme = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	eachChild(tf(slot1), function (slot0)
		local slot1
		if slot0.name ~= "bgs" then
			slot1 = slot0:GetSiblingIndex()

			table.insert(slot2_1, {
				tf = slot0,
				position = slot0.localPosition
			})
		end
	end)
	table.sort(slot2_1, function (slot0, slot1)
		return slot0.position.y < slot1.position.y
	end)

	return slot2_1
end

slot0_0.LoadTheme = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1._loader
	slot0_1.requestTheme = slot3:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
		local slot4
		slot0_1.theme = slot0
		slot0_1.theme.name = slot1_1

		slot0_1.spinePlayer:Clear()

		slot0_1.spineAnimUIList = slot0_1:SetUpSpine(slot0)
		slot4 = slot0
		slot0_1.themeNodeInfoList = slot0_1:GetNodeInfoFromTheme(slot4)

		setParent(slot0, slot0_1.themeContainer)

		for slot4, slot5 in pairs(slot0_1.shipAgentList) do
			setParent(slot5._tf, slot0)
		end

		slot2_1()
	end)
end

slot0_0.UnloadTheme = function(slot0)
	slot0.isSetUp = false

	for slot4, slot5 in pairs(slot0.shipAgentList) do
		setParent(slot5._tf, slot0._tf)
		slot5._tf:SetAsFirstSibling()
	end

	if slot0.theme then
		for slot4, slot5 in ipairs(slot0.spineAnimUIList) do
			slot5:SetActionCallBack(nil)
		end

		slot0.theme = nil
	end

	if slot0.requestTheme then
		slot0._loader:CancelRequest(slot0.requestTheme)

		slot0.requestTheme = nil
	end

	slot0.spineAnimUIList = {}
	slot0.themeNodeInfoList = {}

	slot0.spinePlayer:Clear()
end

slot0_0.InitHotSpringCharacters = function(slot0_1, slot1)
	local slot3, slot4
	slot3 = {}
	slot4 = {}

	for slot8_1, slot9 in pairs(slot0_1.gameData:GetAllSpringShip()) do
		for slot13, slot14_1 in ipairs(slot9) do
			slot4[slot14_1.id] = true

			table.insert(slot3, function (slot0)
				local slot1
				slot1 = slot0_1.gameData:MapId2MapGraph(slot8_1)

				if slot1 then
					slot0_1:InitHotSpringCharacter(slot14_1, slot1, slot0)
				else
					print("不存在路径", slot8_1)
					slot0()
				end
			end)
		end
	end

	slot0_1:RemoveInvalidShips(slot4)
	seriesAsync(slot3, slot1)
end

slot0_0.RemoveInvalidShips = function(slot0, slot1)
	slot2 = pairs
	slot3 = slot0.shipAgentList or {}

	for slot5, slot6 in slot2(slot3) do
		if not slot1[slot5] then
			slot6:detach()
			Destroy(slot6._go)

			slot0.shipAgentList[slot5] = nil
		end
	end
end

slot0_0.InitHotSpringCharacter = function(slot0, slot1, slot2, slot3)
	if slot0.shipAgentList[slot1.id] then
		slot3()

		return
	end

	slot5 = NavalAcademyStudent.New(cloneTplTo(slot0.shipTpl, slot0.theme).gameObject)

	slot5:attach()
	slot5:setPathFinder(GraphPath.New(slot2))
	slot5:setCallBack(function (slot0)
	end, function ()
	end)
	slot5:updateStudent(slot1, {})

	slot0.shipAgentList[slot1.id] = slot5

	onNextTick(slot3)
end

slot2_0 = function(slot0, slot1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot0) do
		if slot1.y < slot8.position.y then
			table.insert(slot3, slot8.tf:GetSiblingIndex() + 1)
		end
	end

	table.sort(slot3, function (slot0, slot1)
		return slot1 < slot0
	end)

	return slot3[1] or #slot0
end

slot0_0.UpdateShipLayer = function(slot0)
	local slot1, slot2, slot3, slot9, slot10
	slot1 = slot0.themeNodeInfoList or {}
	slot2 = slot0.shipAgentList or {}
	slot3 = {}

	for slot7, slot8 in pairs(slot2) do
		slot9 = slot8._tf.localPosition
		slot10 = slot2_0(slot1, slot9)

		table.insert(slot3, {
			pos = slot9,
			agent = slot8,
			siblingIndex = slot10
		})
		slot8._tf:SetAsLastSibling()
	end

	table.sort(slot3, function (slot0, slot1)
		if slot0.siblingIndex == slot1.siblingIndex then
			return slot0.pos.y < slot1.pos.y
		else
			return slot1.siblingIndex < slot0.siblingIndex
		end
	end)

	for slot7, slot8 in ipairs(slot3) do
		slot8.agent._tf:SetSiblingIndex(slot8.siblingIndex)
	end
end

slot3_0 = 0

slot0_0.Update = function(slot0)
	if not slot0.isSetUp then
		return
	end

	slot3_0 = slot3_0 + Time.deltaTime

	if slot3_0 > 0.3 then
		slot3_0 = 0

		slot0:UpdateShipLayer()
	end
end

slot0_0.onBackPressed = function(slot0)
	for slot4, slot5 in ipairs(slot0.pages) do
		if slot5:isShowing() then
			slot5:Hide()

			return
		end
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.isSetUp = false

	slot0:DisableUpdate()

	if slot0.gameData then
		slot0.gameData = nil
	end

	slot0:UnLoadThemeMask()
	slot0:UnloadTheme()
	slot0:ClearStoryPoint()

	slot1 = pairs
	slot2 = slot0.shipAgentList or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:detach()
		Destroy(slot5._go)
	end

	slot0.shipAgentList = nil

	if slot0.spinePlayer then
		slot0.spinePlayer:Dispose()

		slot0.spinePlayer = nil
	end

	for slot4, slot5 in ipairs(slot0.pages) do
		slot5:Destroy()
	end

	slot0.pages = nil
end

return slot0_0
