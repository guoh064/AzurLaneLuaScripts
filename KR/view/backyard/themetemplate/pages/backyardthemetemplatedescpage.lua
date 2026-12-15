local slot1, slot2, slot3, slot5, slot0_0, slot4_0
slot0_0 = class("BackYardThemeTemplateDescPage", import("....base.BaseSubView"))
slot1 = 1
slot2 = 2
slot3 = 3
slot4_0 = {
	{
		"text_desc",
		"text_allin"
	},
	{
		"text_delete",
		"text_upload",
		"text_cancel_upload"
	},
	{
		"text_desc",
		"text_allin"
	}
}

slot5 = function(slot0)
	return slot4_0[slot0]
end

slot0_0.getUIName = function(slot0)
	return "BackYardThemeTemplateDescPage"
end

slot0_0.ThemeTemplateUpdate = function(slot0, slot1)
	if slot0.template and slot0.template.id == slot1.id then
		slot0.template = slot1

		slot0:Flush()
	end
end

slot0_0.UpdateDorm = function(slot0, slot1)
	slot0.dorm = slot1
end

slot0_0.PlayerUpdated = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.OnLoaded = function(slot0)
	slot0.adpter = slot0._tf:Find("adpter")
	slot0.frame = slot0._tf:Find("adpter/frame")
	slot0.icon = slot0._tf:Find("adpter/frame/icon"):GetComponent(typeof(Image))
	slot0.idTxt = slot0._tf:Find("adpter/frame/ID"):GetComponent(typeof(Text))
	slot0.idLabel = slot0._tf:Find("adpter/frame/ID_label"):GetComponent(typeof(Text))
	slot0.copyBtn = slot0._tf:Find("adpter/frame/copy")
	slot0.nameTxt = slot0._tf:Find("adpter/frame/name"):GetComponent(typeof(Text))
	slot0.mainPanel = slot0._tf:Find("adpter/frame/main")
	slot0.timeTxt = slot0.mainPanel:Find("time"):GetComponent(typeof(Text))
	slot0.btn1 = slot0.mainPanel:Find("desc_btn")
	slot0.btn1Txt = slot0.mainPanel:Find("desc_btn/Text"):GetComponent(typeof(Text))
	slot0.btn2 = slot0.mainPanel:Find("push_btn")
	slot0.btn2Txt = slot0.mainPanel:Find("push_btn/Text"):GetComponent(typeof(Text))
	slot0.heart = slot0.mainPanel:Find("heart")
	slot0.heartSel = slot0.mainPanel:Find("heart/sel")
	slot0.heartTxt = slot0.mainPanel:Find("heart/Text"):GetComponent(typeof(Text))
	slot0.collection = slot0.mainPanel:Find("collection")
	slot0.collectionSel = slot0.mainPanel:Find("collection/sel")
	slot0.collectionTxt = slot0.mainPanel:Find("collection/Text"):GetComponent(typeof(Text))
	slot0.idLabel.text = i18n("word_theme") .. "ID:"
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.copyBtn, function ()
		if slot0_1.player then
			UniPasteBoard.SetClipBoardString(slot0_1.template.id)
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_id_copy_ok"))
		end
	end, SFX_PANEL)
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3, slot4)
	slot0.pageType = slot1
	slot0.template = slot2
	slot0.dorm = slot3
	slot0.player = slot4

	slot0:RefreshSortBtn()
	slot0:Flush()
	slot0:Show()
end

slot0_0.RefreshSortBtn = function(slot0)
	slot1, slot2 = nil

	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
		slot1, slot2 = BackYardConst.ServerIndex2ThemeSortIndex(getProxy(DormProxy).TYPE)
	else
		slot2 = true
		slot1 = 1
	end

	slot0.sortFlag = slot2
end

slot0_0.Flush = function(slot0)
	slot0:UpdateWindow()
	slot0:UpdatePlayer()
	slot0:UpdateLikeInfo()
	slot0["Update" .. slot0.pageType](slot0)
end

slot0_0.Update1 = function(slot0_1)
	onButton(slot0_1, slot0_1.btn1, function ()
		slot0_1.contextData.infoPage:ExecuteAction("SetUp", slot0_1.template, slot0_1.dorm, slot0_1.player)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btn2, function ()
		slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
			type = BackYardThemeTemplateMsgBox.TYPE_IMAGE,
			content = i18n("backyard_theme_apply_tip2"),
			srpiteName = slot0_1.template:GetTextureIconName(),
			md5 = slot0_1.template:GetIconMd5(),
			onYes = function ()
				slot0_1:emit(NewBackYardThemeTemplateMediator.ON_APPLY_TEMPLATE, slot0_1.template, function ()
					triggerButton(slot0_1.btn1)
				end)
			end
		})
	end, SFX_PANEL)

	slot0_1.btn1Txt.text = i18n("courtyard_label_detail")
	slot0_1.btn2Txt.text = i18n("courtyard_label_place_pnekey")
end

slot0_0.Update2 = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.template
	slot2_1 = slot1_1:IsPushed()

	onButton(slot0_1, slot0_1.btn1, function ()
		slot0_1:emit(NewBackYardThemeTemplateMediator.ON_DELETE_TEMPLATE, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btn2, function ()
		if slot2_1 then
			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_CANCEL_UPLOAD_TEMPLATE, slot1_1)
		else
			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_UPLOAD_TEMPLATE, slot1_1)
		end
	end, SFX_PANEL)

	if not slot2_1 then
		slot0_1.timeTxt.text = i18n("backyard_theme_upload_cnt", getProxy(DormProxy):GetUploadThemeTemplateCnt(), BackYardConst.MAX_UPLOAD_THEME_CNT)
	end

	slot0_1.btn1Txt.text = i18n("courtyard_label_delete")
	slot0_1.btn2Txt.text = slot2_1 and i18n("courtyard_label_cancel_share") or i18n("courtyard_label_share")
end

slot0_0.Update3 = function(slot0)
	slot0:Update1()

	slot0.timeTxt.text = i18n("backyard_theme_template_collection_cnt") .. getProxy(DormProxy):GetThemeTemplateCollectionCnt() .. "/" .. BackYardConst.MAX_COLLECTION_CNT
	slot0.btn1Txt.text = i18n("courtyard_label_detail")
	slot0.btn2Txt.text = i18n("courtyard_label_place_pnekey")
end

slot0_0.UpdatePlayer = function(slot0_1)
	local slot4
	if not slot0_1.template:ExistPlayerInfo() then
		slot0_1:emit(NewBackYardThemeTemplateMediator.GET_TEMPLATE_PLAYERINFO, slot0_1.pageType, slot0_1.template)
	else
		local slot1_1, slot2_1
		slot1_1 = slot0_1.template.player
		slot0_1.player = slot1_1
		slot0_1.nameTxt.text = slot1_1:GetName()
		slot0_1.idTxt.text = slot0_1.template.id
		slot4 = slot0_1.template
		slot0_1.timeTxt.text = i18n("backyard_theme_upload_time") .. slot4:GetUploadTime()

		LoadSpriteAsync("qicon/" .. slot1_1:getPainting(), function (slot0)
			if IsNil(slot0_1.icon) then
				return
			end

			slot0_1.icon.sprite = slot0
		end)

		if slot0_1.preLoadIcon then
			slot2_1 = slot0_1.preLoadIcon.name

			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot2_1, slot2_1, slot0_1.preLoadIcon)
		end

		slot2_1 = AttireFrame.attireFrameRes(slot1_1, slot1_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot1_1.propose)

		PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot2_1, slot2_1, true, function (slot0)
			if slot0_1.icon then
				slot0.name = slot2_1
				findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

				setParent(slot0, slot0_1.icon.gameObject, false)

				slot0_1.preLoadIcon = slot0
			end
		end)
		onButton(slot0_1, slot0_1.icon, function ()
			local slot1
			if slot1_1.id == getProxy(PlayerProxy):getRawData().id then
				return
			end

			slot1 = slot0_1.template:GetName()

			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_DISPLAY_PLAYER_INFO, slot1_1.id, tf(slot0_1.icon.gameObject).position, slot0_1.template.id)
		end, SFX_PANEL)
	end
end

slot0_0.UpdateLikeInfo = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1
	slot1 = slot0_1.template
	slot0_1.heartTxt.text = i18n("backyard_theme_word_like") .. slot1:GetLikeCnt()
	slot0_1.collectionTxt.text = i18n("backyard_theme_word_collection") .. slot1:GetCollectionCnt()
	slot2 = slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM
	slot3_1 = slot1:IsLiked()

	onButton(slot0_1, slot0_1.heart, function ()
		if slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
			return
		end

		if not slot3_1 then
			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_LIKE_THEME, slot0_1.template, slot0_1.template.time)
		end
	end, SFX_PANEL)
	setActive(slot0_1.heartSel, slot3_1 or slot2)

	slot4_1 = slot1:IsCollected()

	onButton(slot0_1, slot0_1.collection, function ()
		if slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
			return
		end

		if slot4_1 then
			slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
				content = i18n("backyard_theme_cancel_collection"),
				onYes = function ()
					slot0_1:emit(NewBackYardThemeTemplateMediator.ON_COLECT_THEME, slot0_1.template, true, slot0_1.template.time)
				end
			})
		else
			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_COLECT_THEME, slot0_1.template, false, slot0_1.template.time)
		end
	end, SFX_PANEL)
	setActive(slot0_1.collectionSel, slot4_1 or slot2)
end

slot0_0.UpdateWindow = function(slot0)
	local slot1
	slot1 = true

	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot0.frame.sizeDelta = Vector2(slot0.frame.sizeDelta.x, 456)
	elseif slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
		if slot0.template:IsPushed() then
			slot0.frame.sizeDelta = Vector2(slot0.frame.sizeDelta.x, 456)
		else
			slot1 = false
			slot0.frame.sizeDelta = Vector2(slot0.frame.sizeDelta.x, 395)
		end
	elseif slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		slot0.frame.sizeDelta = Vector2(slot0.frame.sizeDelta.x, 456)
	end

	setActive(slot0.heart, slot1)
	setActive(slot0.collection, slot1)
end

slot0_0.Show = function(slot0)
	local slot1
	slot0.isShowing = true

	slot0_0.super.Show(slot0)

	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0.adpter, {
		groupName = "NewBackYardThemeTemplateLayer",
		pbList = {
			slot0._tf:Find("adpter/frame")
		}
	})
end

slot0_0.Hide = function(slot0)
	slot0.isShowing = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.adpter, slot0._tf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.isShowing then
		slot0:Hide()
	end

	if slot0.preLoadIcon then
		slot1 = slot0.preLoadIcon.name

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1, slot1, slot0.preLoadIcon)
	end
end

return slot0_0
