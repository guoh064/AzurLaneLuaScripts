local slot0_0
slot0_0 = class("NewBulletinBoardLayer", import("..base.BaseUI"))
slot0_0.CONTENT_TYPE = {
	BANNER = "BANNER",
	RICHTEXT = "RITCHTEXT"
}
slot0_0.ICON_NAME = {
	"activity_common",
	"activity_summary",
	"activity_time_limit",
	"build_time_limit",
	"equibment_skin_new",
	"furniture_new",
	"info_common",
	"skin_new",
	"system_common"
}
slot0_0.MAIN_TAB_GAMETIP = {
	"Announcements_Event_Notice",
	"Announcements_System_Notice",
	"Announcements_News"
}
slot0_0.TITLE_IMAGE_HEIGHT_DEFAULT = 231
slot0_0.TITLE_IMAGE_HEIGHT_FULL = 734

slot0_0.getUIName = function(slot0)
	return "NewBulletinBoardUI"
end

slot0_0.init = function(slot0)
	slot0._closeBtn = slot0._tf:Find("bg/close_btn")
	slot0._mainTabContainer = slot0._tf:Find("bg/notice_list")
	slot0._subTabGroup = slot0._tf:Find("bg/title_list/viewport/content"):GetComponent(typeof(ToggleGroup))
	slot0._subTabContainer = slot0._tf:Find("bg/title_list/viewport/content")
	slot0._tabTpl = slot0._tf:Find("bg/title_list/tab_btn_tpl")

	SetActive(slot0._tabTpl, false)

	slot0._subTabList = {}
	slot0._contentTF = slot0._tf:Find("bg/content_view/viewport/content")
	slot0._detailTitleImg = slot0._contentTF:Find("title_img")
	slot0._detailTitleImgLayoutElement = slot0._detailTitleImg:GetComponent(typeof(LayoutElement))
	slot0._detailTitle = slot0._contentTF:Find("title")
	slot0._detailTitleTxt = slot0._contentTF:Find("title/title_txt/mask/scroll_txt")
	slot0._detailTimeTxt = slot0._contentTF:Find("title/time_txt")
	slot0._detailLine = slot0._contentTF:Find("line")
	slot0._bottom = slot0._contentTF:Find("bottom")
	slot0._contentContainer = slot0._contentTF:Find("content_container")
	slot0._contentTxtTpl = slot0._contentTF:Find("content_txt")

	setActive(slot0._contentTxtTpl, false)

	slot0._contentBannerTpl = slot0._contentTF:Find("content_banner")

	setActive(slot0._contentBannerTpl, false)

	slot0._scrollRect = slot0._tf:Find("bg/content_view"):GetComponent(typeof(ScrollRect))
	slot0._dontshow = slot0._tf:Find("bg/dont_show")
	slot0._stopRemind = slot0._tf:Find("bg/dont_show/bottom")
	slot0._subTabAnims = {}
	slot0._mainAnim = slot0._tf:GetComponent(typeof(Animation))
	slot0._bgAnim = slot0._tf:Find("bg"):GetComponent(typeof(Animation))
	slot0._contentAnim = slot0._tf:Find("bg/content_view"):GetComponent(typeof(Animation))
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0._tf)

	slot0._loadingFlag = {}
	slot0._contentList = {}
	slot0._noticeDic = {
		{},
		{},
		{}
	}
	slot0._redDic = {
		{},
		{},
		{}
	}
	slot0.noticeKeys = {}
	slot0.noticeVersions = {}
	slot0.LTList = {}
end

slot0_0.didEnter = function(slot0_1)
	slot0_1._mainAnim:Play("anim_BulletinBoard_in")
	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1._mainAnim:Play("anim_BulletinBoard_out")
		LeanTween.delayedCall(0.2, System.Action(function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end))
	end, SOUND_BACK)
	onToggle(slot0_1, slot0_1._stopRemind, function (slot0)
		slot0_1:emit(NewBulletinBoardMediator.SET_STOP_REMIND, slot0)
	end)
	triggerToggle(slot0_1._stopRemind, getProxy(ServerNoticeProxy):getStopRemind())
	setText(slot0_1._dontshow, i18n("Announcements_Donotshow"))
	LeanTween.rotateAroundLocal(rtf(slot0_1._detailTitleImg:Find("loading/Image")), Vector3(0, 0, -1), 360, 5):setLoopClamp()
end

slot0_0.updateRed = function(slot0)
	for slot4 = 1, 3 do
		slot5 = false

		for slot9, slot10 in pairs(slot0._noticeDic[slot4]) do
			slot0._redDic[slot4][slot9] = PlayerPrefs.HasKey(slot10.code)

			if not slot0._redDic[slot4][slot9] then
				slot5 = true
			end
		end

		setActive(slot0._mainTabContainer:GetChild(slot4 - 1):Find("Text/red"), slot5)
	end

	for slot4 = 1, #slot0._subTabList do
		setActive(slot0._subTabList[slot4]:Find("red"), not slot0._redDic[slot0.currentMainTab][slot4])
	end
end

slot0_0.checkNotice = function(slot0, slot1)
	return slot1.type and slot1.type > 0 and slot1.type < 4 and (slot1.paramType == nil or slot1.paramType == 1 and type(slot1.param) == "string" or slot1.paramType == 2 and type(slot1.param) == "string" or slot1.paramType == 3 and type(slot1.param) == "number" or slot1.paramType == 4 and type(slot1.param) == "number" and pg.activity_banner_notice[slot1.param] ~= nil or slot1.paramType == 5)
end

slot0_0.initNotices = function(slot0_1, slot1)
	local slot2, slot3, slot8
	slot0_1.defaultMainTab = slot0_1.contextData.defaultMainTab
	slot0_1.defaultSubTab = slot0_1.contextData.defaultSubTab
	slot2, slot3 = nil

	for slot7_1, slot8 in pairs(slot1) do
		if slot0_1:checkNotice(slot8) then
			table.insert(slot0_1._noticeDic[slot8.type], slot8)
			table.insert(slot0_1._redDic[slot8.type], PlayerPrefs.HasKey(slot8.code))

			if not slot3 or slot3 < slot8.priority then
				slot3 = slot8.priority
				slot2 = slot8.type
			end

			table.insert(slot0_1.noticeKeys, tostring(slot8.id))
			table.insert(slot0_1.noticeVersions, slot8.version)
		else
			Debugger.LogWarning("公告配置错误  id = " .. slot8.id)
		end
	end

	for slot7_1 = 1, 3 do
		local slot9_1
		slot8 = slot0_1._mainTabContainer
		slot8 = slot8:GetChild(slot7_1 - 1)
		slot9_1 = slot8:Find("selected")
		slot9_1 = slot9_1:GetComponent(typeof(Animation))

		setText(slot8:Find("Text"), i18n(slot0_0.MAIN_TAB_GAMETIP[slot7_1]))
		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				if slot0_1.currentMainTab and slot0_1.currentMainTab == slot7_1 then
					return
				end

				if slot0_1.currentMainTab then
					slot9_1:Play(slot7_1 < slot0_1.currentMainTab and "anim_BB_toptitle_R_in" or "anim_BB_toptitle_L_in")
					slot0_1._bgAnim:Play(slot7_1 < slot0_1.currentMainTab and "anim_BulletinBoard_Rin_change" or "anim_BulletinBoard_Lin_change")
				end

				slot0_1.currentMainTab = slot7_1
				slot0_1.defaultSubTab = slot0_1.tempSubTab
				slot0_1.tempSubTab = nil

				slot0_1:setNotices(slot0_1._noticeDic[slot7_1])
			end
		end)

		if #slot0_1._noticeDic[slot7_1] == 0 then
			setActive(slot8, false)
		end
	end

	slot0_1.defaultMainTab = slot0_1.defaultMainTab or slot2

	if slot0_1.defaultMainTab then
		slot0_1.tempSubTab = slot0_1.defaultSubTab

		triggerToggle(slot0_1._mainTabContainer:GetChild(slot0_1.defaultMainTab - 1), true)
	end

	BulletinBoardMgr.Inst:ClearCache(slot0_1.noticeKeys, slot0_1.noticeVersions)
end

slot0_0.setNotices = function(slot0_1, slot1)
	local slot10
	slot0_1:clearTab()

	for slot5_1, slot6_1 in pairs(slot1) do
		local slot7_1
		slot7_1 = cloneTplTo(slot0_1._tabTpl, slot0_1._subTabContainer)

		SetActive(slot7_1, true)
		table.insert(slot0_1._subTabList, slot7_1)

		slot10 = slot7_1:Find("select_state")

		table.insert(slot0_1._subTabAnims, slot10:GetComponent(typeof(Animation)))
		setScrollText(slot7_1:Find("common_state/mask/Text"), slot6_1.btnTitle)
		setScrollText(slot7_1:Find("select_state/mask/Text"), slot6_1.btnTitle)
		GetSpriteFromAtlasAsync("ui/newbulletinboardui_atlas", slot0_0.ICON_NAME[slot6_1.icon], function (slot0)
			setImageSprite(slot7_1:Find("common_state/icon"), slot0)
		end)
		GetSpriteFromAtlasAsync("ui/newbulletinboardui_atlas", slot0_0.ICON_NAME[slot6_1.icon] .. "_selected", function (slot0)
			setImageSprite(slot7_1:Find("select_state/icon"), slot0)
		end)
		onToggle(slot0_1, slot7_1, function (slot0)
			local slot2
			if slot0 then
				setActive(slot7_1:Find("select_state"), true)

				if slot0_1.currentSubTab and slot0_1.currentSubTab == slot5_1 then
					return
				end

				if slot0_1.currentSubTab then
					local slot1_2
					slot1_2 = slot0_1.currentSubTab
					slot2 = slot0_1._subTabAnims[slot5_1]

					slot2:Play(slot5_1 < slot1_2 and "anim_BB_lefttitle_B_in" or "anim_BB_lefttitle_T_in")
					slot0_1._subTabAnims[slot1_2]:Play(slot5_1 < slot1_2 and "anim_BB_lefttitle_T_out" or "anim_BB_lefttitle_B_out")

					slot0_1.subTabLT = LeanTween.delayedCall(0.26, System.Action(function ()
						setActive(slot0_1._subTabList[slot1_2]:Find("select_state"), false)
					end)).uniqueId

					slot0_1._contentAnim:Play(slot5_1 < slot1_2 and "anim_BB_view_B_in" or "anim_BB_view_T_in")
				end

				slot0_1.currentSubTab = slot5_1

				PlayerPrefs.SetInt(slot0_1._noticeDic[slot0_1.currentMainTab][slot5_1].code, 0)
				slot0_1:updateRed()
				slot0_1:setNoticeDetail(slot6_1)
			end
		end, SFX_PANEL)
	end

	slot0_1.defaultSubTab = slot0_1.defaultSubTab or 1

	triggerToggle(slot0_1._subTabList[slot0_1.defaultSubTab], true)
end

slot0_0.setImage = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	local slot7, slot5_1, slot6_1
	slot5_1 = slot4_1:Find("img")
	slot5_1 = slot5_1:GetComponent(typeof(Image))
	slot6_1 = slot4_1:Find("loading")
	slot5_1.color = Color.New(0, 0, 0, 0.4)

	setActive(slot6_1, true)

	slot0_1._loadingFlag[slot3_1] = true
	slot7 = BulletinBoardMgr.Inst

	slot7:GetSprite(slot1, slot2, slot3_1, UnityEngine.Events.UnityAction_UnityEngine_Sprite(function (slot0)
		if slot0_1._loadingFlag == nil then
			return
		end

		slot0_1._loadingFlag[slot3_1] = nil

		if slot0 ~= nil and not IsNil(slot4_1) then
			setImageSprite(slot5_1, slot0, false)

			slot5_1.color = Color.New(1, 1, 1)

			setActive(slot6_1, false)
		end
	end))
end

slot0_0.setNoticeDetail = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18
	slot2 = function(slot0)
		local slot1
		slot1 = cloneTplTo(slot0_1._contentBannerTpl, slot0_1._contentContainer)

		table.insert(slot0_1._contentList, slot1)
		slot0_1:setImage(slot1_1.id, slot1_1.version, slot0, slot1, true, nil)
	end

	slot3 = function(slot0)
		local slot1
		slot1 = cloneTplTo(slot0_1._contentTxtTpl, slot0_1._contentContainer)

		table.insert(slot0_1._contentList, slot1)
		setText(slot1, SwitchSpecialChar(slot0, true))
		slot1:GetComponent("RichText"):AddListener(function (slot0, slot1)
			if slot0 == "url" then
				Application.OpenURL(slot1)
			end
		end)
	end

	slot0_1:clearLoadingPic()
	slot0_1:clearLeanTween()
	slot0_1:clearContent()

	if slot1_1.paramType then
		setActive(slot0_1._detailTitle, false)
		setActive(slot0_1._detailLine, false)
		setActive(slot0_1._contentContainer, false)
		setActive(slot0_1._bottom, false)

		slot0_1._detailTitleImgLayoutElement.preferredHeight = slot0_0.TITLE_IMAGE_HEIGHT_FULL

		slot0_1:setImage(slot1_1.id, slot1_1.version, slot1_1.titleImage, slot0_1._detailTitleImg)
		onButton(slot0_1, slot0_1._detailTitleImg, function ()
			local slot0
			if slot1_1.paramType == 1 then
				Application.OpenURL(slot1_1.param)
				slot0_1:emit(NewBulletinBoardMediator.TRACK_OPEN_URL, slot1_1.track)
			elseif slot1_1.paramType == 2 then
				slot0_1:emit(NewBulletinBoardMediator.GO_SCENE, slot1_1.param)
			elseif slot1_1.paramType == 3 then
				slot0_1:emit(NewBulletinBoardMediator.GO_SCENE, SCENE.ACTIVITY, {
					id = slot1_1.param
				})
			elseif slot1_1.paramType == 4 then
				slot0 = pg.activity_banner_notice[slot1_1.param].param

				slot0_1:emit(NewBulletinBoardMediator.GO_SCENE, slot0[1], slot0[2])
			elseif slot1_1.paramType == 5 then
				if not pg.NewStoryMgr.GetInstance():IsPlayed("JIARIBIESHUCHOUBEIZHONG5") then
					slot0_1:emit(NewBulletinBoardMediator.GO_SCENE, SCENE.ACTIVITY, {
						id = 5922
					})
				else
					slot0_1:emit(NewBulletinBoardMediator.GO_SCENE, SCENE.HOLIDAY_VILLA_MAP)
				end
			end

			slot0_1.contextData.defaultMainTab = slot0_1.currentMainTab
			slot0_1.contextData.defaultSubTab = slot0_1.currentSubTab
		end, SFX_PANEL)
	else
		local slot4_1
		setActive(slot0_1._detailTitle, true)
		setActive(slot0_1._detailLine, true)
		setActive(slot0_1._contentContainer, true)
		setActive(slot0_1._bottom, true)
		setScrollText(slot0_1._detailTitleTxt, slot1_1.pageTitle)
		setText(slot0_1._detailTimeTxt, slot1_1.timeDes)

		slot0_1._detailTitleImgLayoutElement.preferredHeight = slot0_0.TITLE_IMAGE_HEIGHT_DEFAULT

		slot0_1:setImage(slot1_1.id, slot1_1.version, slot1_1.titleImage, slot0_1._detailTitleImg)
		removeOnButton(slot0_1._detailTitleImg)

		slot4_1 = function(slot0)
			slot1 = #slot0

			if #slot0 == 0 then
				return ""
			end

			slot2, slot3 = string.find(slot0, "^[ ]*\n")

			return string.sub(slot0, (slot3 or 0) + 1, (string.find(slot0, "\n[ ]*$") or slot1 + 1) - 1)
		end

		slot5 = function(slot0)
			_.each(string.split(slot0, "<segment/>"), function (slot0)
				local slot1
				slot1 = slot4_1(slot0)

				if #slot1 > 0 then
					table.insert(slot0_1._contentInfo, {
						type = slot0_0.CONTENT_TYPE.RICHTEXT,
						text = slot1
					})
				end
			end)
		end

		slot0_1._contentInfo = {}
		slot6 = 1

		for slot10 in string.gmatch(slot1_1.content, "<banner>%S-</banner>") do
			slot11, slot12 = string.find(slot10, "<banner>")
			slot13, slot14 = string.find(slot10, "</banner>")
			slot15 = string.sub(slot10, slot12 + 1, slot13 - 1)
			slot16, slot17 = string.find(slot1_1.content, slot10, slot6, true)

			if slot16 ~= nil then
				slot18 = slot4_1(string.sub(slot1_1.content, slot6, slot16 - 1))

				if #slot18 > 0 then
					slot5(slot18)
				end
			end

			table.insert(slot0_1._contentInfo, {
				type = slot0_0.CONTENT_TYPE.BANNER,
				text = slot15
			})

			slot6 = slot17 + 1
		end

		if slot6 < #slot1_1.content then
			slot5(string.sub(slot1_1.content, slot6, #slot1_1.content))
		end

		for slot10, slot11 in pairs(slot0_1._contentInfo) do
			if slot11.type == slot0_0.CONTENT_TYPE.RICHTEXT then
				slot3(slot11.text)
			elseif slot11.type == slot0_0.CONTENT_TYPE.BANNER then
				slot2(slot11.text)
			end
		end

		slot0_1:bannerRotate()
	end
end

slot0_0.bannerRotate = function(slot0)
	local slot6
	for slot4, slot5 in pairs(slot0._contentList) do
		slot6 = slot5:Find("loading/Image")

		if slot6 then
			table.insert(slot0.LTList, LeanTween.rotateAroundLocal(rtf(slot6), Vector3(0, 0, -1), 360, 5):setLoopClamp().uniqueId)
		end
	end
end

slot0_0.clearLeanTween = function(slot0)
	slot1 = pairs
	slot2 = slot0.LTList or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(slot5)
	end
end

slot0_0.clearContent = function(slot0)
	for slot4, slot5 in pairs(slot0._contentList) do
		Destroy(slot5)
	end

	slot0._contentList = {}
end

slot0_0.clearTab = function(slot0)
	if slot0.subTabLT then
		LeanTween.cancel(slot0.subTabLT)

		slot0.subTabLT = nil
	end

	slot0.currentSubTab = nil

	for slot4, slot5 in pairs(slot0._subTabList) do
		Destroy(slot5)
	end

	slot0._subTabList = {}
	slot0._subTabAnims = {}
end

slot0_0.clearLoadingPic = function(slot0)
	for slot4, slot5 in pairs(slot0._loadingFlag) do
		BulletinBoardMgr.Inst:StopLoader(slot4)

		slot0._loadingFlag[slot4] = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0:clearLoadingPic()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
