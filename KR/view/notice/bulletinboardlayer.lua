local slot0_0
slot0_0 = class("BulletinBoardLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BulletinBoardUI"
end

slot0_0.init = function(slot0)
	slot0._closeBtn = slot0._tf:Find("close_btn")
	slot0._tabGroup = slot0._tf:Find("title_list/viewport/content"):GetComponent(typeof(ToggleGroup))
	slot0._tabContainer = slot0._tf:Find("title_list/viewport/content")
	slot0._tabTpl = slot0._tf:Find("title_list/tab_btn_tpl")

	SetActive(slot0._tabTpl, false)

	slot0._tabList = {}
	slot0._detailTitleImg = slot0._tf:Find("content_view/viewport/content/title_img/img")
	slot0._detailTitleImgComp = slot0._detailTitleImg:GetComponent(typeof(Image))
	slot0._detailTitleLoading = slot0._tf:Find("content_view/viewport/content/title_img/loading")
	slot0._detailTitleTxt = slot0._tf:Find("content_view/viewport/content/title_txt")
	slot0._detailTimeTxt = slot0._tf:Find("content_view/viewport/content/time_txt")
	slot0._detailContentTxt = slot0._tf:Find("content_view/viewport/content/content_txt")
	slot0._detailContentTxtComp = slot0._detailContentTxt:GetComponent("RichText")

	slot0._detailContentTxtComp:AddListener(function (slot0, slot1)
		if slot0 == "url" then
			Application.OpenURL(slot1)
		elseif slot0 == "yostarqn" and (PLATFORM == PLATFORM_AIRIJP or PLATFORM == PLATFORM_AIRIUS) then
			slot2, slot3 = string.match(slot1, "(%d+)(http.*)")

			pg.m02:sendNotification(GAME.SURVEY_REQUEST, {
				surveyIDStr = slot2,
				surveyUrlStr = slot3
			})
		end
	end)

	slot0._scrollRect = slot0._tf:Find("content_view"):GetComponent(typeof(ScrollRect))
	slot0._stopRemind = slot0._tf:Find("dontshow_tab")

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0._loadingFlag = {}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onToggle(slot0_1, slot0_1._stopRemind, function (slot0)
		slot0_1:emit(BulletinBoardMediator.SET_STOP_REMIND, slot0)
	end)
	triggerToggle(slot0_1._stopRemind, getProxy(ServerNoticeProxy):getStopRemind())
end

slot0_0.setNotices = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7, slot8_1 in pairs(slot1) do
		local slot9_1
		table.insert(slot2, tostring(slot8_1.id))
		table.insert(slot3, slot8_1.version)

		slot9_1 = cloneTplTo(slot0_1._tabTpl, slot0_1._tabContainer)

		setScrollText(slot9_1:Find("common_state/title_mask/title_txt"), slot8_1.btnTitle)
		setScrollText(slot9_1:Find("select_state/title_mask/title_txt"), slot8_1.btnTitle)
		changeToScrollText(slot9_1:Find("common_state/time_txt"), slot8_1.title)
		changeToScrollText(slot9_1:Find("select_state/time_txt"), slot8_1.title)
		table.insert(slot0_1._tabList, slot9_1)
		SetActive(slot9_1, true)

		GetComponent(slot9_1, typeof(Toggle)).group = slot0_1._tabGroup

		onToggle(slot0_1, slot9_1, function (slot0)
			if slot0 then
				slot0_1:setNoticeDetail(slot8_1)
			end

			setActive(slot9_1:Find("common_state"), not slot0)
		end, SFX_PANEL)
	end

	triggerToggle(slot0_1._tabList[1], true)
	BulletinBoardMgr.Inst:ClearCache(slot2, slot3)
end

slot0_0.setNoticeDetail = function(slot0_1, slot1_1)
	local slot2, slot5, slot6, slot8, slot9, slot10, slot12
	slot0_1:clearLoadingPic()
	setText(slot0_1._detailTitleTxt, slot1_1.pageTitle)
	setText(slot0_1._detailTimeTxt, slot1_1.timeDes)

	slot0_1._detailTitleImgComp.color = Color.New(0, 0, 0, 0.4)

	setActive(slot0_1._detailTitleLoading, true)

	slot0_1._loadingFlag[slot1_1.titleImage] = true
	slot2 = BulletinBoardMgr.Inst
	slot5 = slot1_1.version

	slot2:GetSprite(slot1_1.id, slot5, slot1_1.titleImage, UnityEngine.Events.UnityAction_UnityEngine_Sprite(function (slot0)
		slot0_1._loadingFlag[slot1_1.titleImage] = nil

		if slot0 ~= nil then
			setImageSprite(slot0_1._detailTitleImg, slot0, false)

			slot0_1._detailTitleImgComp.color = Color.New(1, 1, 1, 1)

			setActive(slot0_1._detailTitleLoading, false)
		end
	end))

	slot0_1.tempContent = slot1_1.content
	slot0_1.realContent = slot1_1.content
	slot0_1.loadingCount = 0
	slot0_1.loadPic = {}

	for slot5 in string.gmatch(slot1_1.content, "<imgHref>%S-</imgHref>") do
		local slot7_1
		slot6, slot7_1 = string.find(slot5, "<imgHref>")
		slot8, slot9 = string.find(slot5, "</imgHref>")
		slot10 = string.sub(slot5, slot7_1 + 1, slot8 - 1)
		slot12 = string.gsub(string.gsub(string.gsub(slot5, "%.", "%%."), "%-", "%%-"), "%?", "%%?")
		slot0_1.realContent = string.gsub(slot0_1.realContent, slot12, "<icon name=" .. slot10 .. " w=2 h=2/>")
		slot0_1.tempContent = string.gsub(slot0_1.tempContent, slot12, "")

		table.insert(slot0_1.loadPic, slot10)
	end

	setText(slot0_1._detailContentTxt, SwitchSpecialChar(slot0_1.tempContent, true))

	slot0_1.loadingCount = #slot0_1.loadPic

	for slot6, slot7_1 in ipairs(slot0_1.loadPic) do
		slot0_1._loadingFlag[slot7_1] = true
		slot8 = BulletinBoardMgr.Inst

		slot8:GetSprite(slot1_1.id, slot1_1.version, slot7_1, UnityEngine.Events.UnityAction_UnityEngine_Sprite(function (slot0)
			slot0_1._loadingFlag[slot7_1] = nil

			if slot0 ~= nil then
				slot0_1.loadingCount = slot0_1.loadingCount - 1

				slot0_1._detailContentTxtComp:AddSprite(slot0.name, slot0)

				if slot0_1.loadingCount <= 0 then
					setText(slot0_1._detailContentTxt, SwitchSpecialChar(slot0_1.realContent, true))
				end
			end
		end))
	end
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
