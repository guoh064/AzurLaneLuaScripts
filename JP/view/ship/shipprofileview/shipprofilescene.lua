local slot0_0, slot1_0
slot0_0 = class("ShipProfileScene", import("...base.BaseUI"))
slot0_0.SHOW_SKILL_INFO = "event show skill info"
slot0_0.SHOW_EVALUATION = "event show evalution"
slot0_0.WEDDING_REVIEW = "event wedding review"
slot0_0.INDEX_DETAIL = 1
slot0_0.INDEX_PROFILE = 2
slot0_0.CHAT_ANIMATION_TIME = 0.3
slot0_0.CHAT_SHOW_TIME = 3
slot1_0 = 0.35

slot0_0.getUIName = function(slot0)
	return "ShipProfileUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4, slot7
	slot1 = slot0.contextData
	slot2 = getProxy(CollectionProxy):getShipGroup(slot1.groupId)
	slot3 = {
		nil,
		"ui/share/btn_l2d_atlas"
	}
	slot7 = slot1.showTrans
	slot3[1] = "bg/star_level_bg_" .. slot2:rarity2bgPrintForGet(slot7)

	for slot7, slot8 in ipairs(ShipGroup.GetDisplayableSkinList(slot2.id)) do
		table.insertto(slot3, ResPathSupport.GetPaintingListByPaintingName(slot8.painting))
	end

	slot4 = slot2:getShipConfigId()

	table.insertto(slot3, ResPathSupport.GetSkillIconList(slot4))
	table.insertto(slot3, ResPathSupport.GetSpineCharListByPrefabName(Ship.New({
		configId = slot4
	}):getPrefab()))

	return table.insertto(slot3, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1)
	LoadSpriteAtlasAsync("bg/star_level_bg_" .. getProxy(CollectionProxy):getShipGroup(slot0.contextData.groupId):rarity2bgPrintForGet(slot0.contextData.showTrans), "", slot1)
end

slot0_0.setShipGroup = function(slot0, slot1)
	slot0.shipGroup = slot1
	slot0.groupSkinList = ShipGroup.GetDisplayableSkinList(slot1.id)
	slot0.isBluePrintGroup = slot0.shipGroup:isBluePrintGroup()
	slot0.isMetaGroup = slot0.shipGroup:isMetaGroup()
end

slot0_0.setShowTrans = function(slot0, slot1)
	slot0.showTrans = slot1
end

slot0_0.setOwnedSkinList = function(slot0, slot1)
	slot0.ownedSkinList = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.staticBg = slot0_1.bg:Find("static_bg")
	slot0_1.painting = slot0_1._tf:Find("paint")
	slot0_1.paintingFitter = findTF(slot0_1.painting, "fitter")
	slot0_1.paintingInitPos = slot0_1.painting.transform.localPosition
	slot0_1.chatTF = slot0_1._tf:Find("paint/chat")

	setActive(slot0_1.chatTF, false)

	slot0_1.commonPainting = slot0_1.painting:Find("fitter")
	slot0_1.l2dRoot = slot0_1.painting:Find("live2d")
	slot0_1.spinePaintingRoot = slot0_1.painting:Find("spinePainting")
	slot0_1.spinePaintingBgRoot = slot0_1._tf:Find("paintBg/spinePainting")
	slot0_1.chatBg = slot0_1.chatTF:Find("chatbgtop")
	slot0_1.initChatBgH = slot0_1.chatBg.sizeDelta.y
	slot0_1.chatText = slot0_1.chatBg:Find("Text")
	slot0_1.name = slot0_1._tf:Find("name")
	slot0_1.nameInitPos = slot0_1.name.transform.localPosition
	slot0_1.shipType = slot0_1.name:Find("type")
	slot0_1.labelName = slot0_1.name:Find("name_mask/Text"):GetComponent(typeof(Text))
	slot0_1.labelEnName = slot0_1.name:Find("english_name"):GetComponent(typeof(Text))
	slot0_1.stars = slot0_1.name:Find("stars")
	slot0_1.star = slot0_1:getTpl("star_tpl", slot0_1.stars)
	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.top = slot0_1._tf:Find("blur_panel/adapt/top")
	slot0_1.btnBack = slot0_1.top:Find("back")
	slot0_1.bottomTF = slot0_1._tf:Find("adapt/bottom")

	setActive(slot0_1.bottomTF, false)

	slot0_1.labelHeart = slot0_1.blurPanel:Find("adapt/detail_left_panel/heart/label")
	slot0_1.btnLike = slot0_1.blurPanel:Find("adapt/detail_left_panel/heart/btnLike")
	slot0_1.btnChangeSkin = slot0_1.blurPanel:Find("adapt/detail_left_panel/change_skin")
	slot0_1.changeSkinToggle = ChangeSkinToggle.New(findTF(slot0_1.btnChangeSkin, "toggle_ui"))
	slot0_1.btnLikeAct = slot0_1.btnLike:Find("like")
	slot0_1.btnLikeDisact = slot0_1.btnLike:Find("unlike")
	slot0_1.obtainBtn = slot0_1._tf:Find("adapt/bottom/others/obtain_btn")
	slot0_1.evaBtn = slot0_1._tf:Find("adapt/bottom/others/eva_btn")
	slot0_1.viewBtn = slot0_1._tf:Find("adapt/bottom/others/view_btn")
	slot0_1.shareBtn = slot0_1._tf:Find("adapt/bottom/others/share_btn")
	slot0_1.rotateBtn = slot0_1._tf:Find("adapt/bottom/others/rotate_btn")
	slot0_1.cryptolaliaBtn = slot0_1._tf:Find("adapt/bottom/others/cryptolalia_btn")
	slot0_1.equipCodeBtn = slot0_1._tf:Find("adapt/bottom/others/equip_code_btn")
	slot0_1.leftProfile = slot0_1.blurPanel:Find("adapt/profile_left_panel")
	slot0_1.modelContainer = slot0_1.leftProfile:Find("model")
	slot0_1.live2DBtn = ShipProfileLive2dBtn.New(slot0_1.blurPanel:Find("L2D_btn"))
	slot0_1.l2dBtnOn = false

	GetComponent(slot0_1.blurPanel:Find("L2D_btn"), typeof(Image)):SetNativeSize()
	GetComponent(slot0_1.blurPanel:Find("L2D_btn/img"), typeof(Image)):SetNativeSize()

	slot0_1.spinePaintingBtn = slot0_1.blurPanel:Find("SP_btn")

	GetComponent(slot0_1.spinePaintingBtn, typeof(Image)):SetNativeSize()
	GetComponent(slot0_1.blurPanel:Find("SP_btn/img"), typeof(Image)):SetNativeSize()
	GetComponent(slot0_1.blurPanel:Find("adapt/top/title"), typeof(Image)):SetNativeSize()

	slot0_1.spinePaintingToggle = slot0_1.spinePaintingBtn:Find("toggle")
	slot0_1.cvLoader = ShipProfileCVLoader.New()
	slot1 = slot0_1._tf
	slot0_1.pageTFs = slot1:Find("adapt/pages")
	slot0_1.paintingView = ShipProfilePaintingView.New(slot0_1._tf, slot0_1.painting)
	slot0_1.toggles = {
		slot0_1._tf:Find("adapt/bottom/detail"),
		slot0_1._tf:Find("adapt/bottom/profile")
	}
	slot1 = ShipProfileInformationPage.New(slot0_1.pageTFs, slot0_1.event)
	slot2 = ShipProfileDetailPage.New(slot0_1.pageTFs, slot0_1.event)

	slot1:SetCvLoader(slot0_1.cvLoader)
	slot1:SetCallback(function (slot0)
		slot0_1:OnCVBtnClick(slot0)
	end)

	slot0_1.pages = {
		slot2,
		slot1
	}
	slot0_1.UISkinList = UIItemList.New(slot0_1.leftProfile:Find("scroll/Viewport/skin_container"), slot0_1.leftProfile:Find("scroll/Viewport/skin_container/skin_tpl"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot5, slot4_1
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.equipCodeBtn, function ()
		slot0_1:emit(ShipProfileMediator.OPEN_EQUIP_CODE_SHARE, slot0_1.shipGroup.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cryptolaliaBtn, function ()
		slot0_1:emit(ShipProfileMediator.OPEN_CRYPTOLALIA, slot0_1.shipGroup.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.obtainBtn, function ()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_OBTAIN,
			shipId = slot0_1.shipGroup:getShipConfigId(),
			list = slot0_1.shipGroup.groupConfig.description,
			mediatorName = ShipProfileMediator.__cname
		})
	end)
	onButton(slot0_1, slot0_1.evaBtn, function ()
		slot0_1:emit(slot0_0.SHOW_EVALUATION, slot0_1.shipGroup.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.viewBtn, function ()
		if LeanTween.isTweening(slot0_1.chatTF.gameObject) then
			LeanTween.cancel(slot0_1.chatTF.gameObject)

			slot0_1.chatTF.localScale = Vector3(0, 0, 0)

			if slot0_1.dailogueCallback then
				slot0_1.dailogueCallback()

				slot0_1.dailogueCallback = nil
			end
		end

		slot0_1.paintingView:Start()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shareBtn, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeShipProfile)
	end, SFX_PANEL)

	slot4_1 = function()
		setActive(slot0_1._tf, false)
		setActive(slot0_1.blurPanel, false)
		slot0_1:emit(ShipProfileMediator.CLICK_ROTATE_BTN, slot0_1.shipGroup, slot0_1.showTrans, slot0_1.skin)
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.rotateBtn, slot4_1, slot5)

	slot1 = slot0_1.live2DBtn

	slot1:AddListener(function (slot0)
		if slot0 then
			slot0_1:CreateLive2D()
		else
			slot0_1:clearLive2dPainting()
		end

		slot0_1.l2dBtnOn = slot0

		setActive(slot0_1.viewBtn, not slot0)
		setActive(slot0_1.rotateBtn, not slot0)
		setActive(slot0_1.commonPainting, not slot0)
		setActive(slot0_1.l2dRoot, slot0)
		slot0_1:StopDailogue()

		slot0_1.l2dActioning = nil

		if slot0_1.skin then
			slot0_1.pages[slot0_0.INDEX_PROFILE]:ExecuteAction("Flush", slot0_1.skin, slot0)
		end
	end)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot4_1 == slot0_0.INDEX_DETAIL then
				slot0_1.live2DBtn:Update(slot0_1.paintingName, false)

				slot0_1.spinePaintingisOn = false

				slot0_1:updateSpinePaintingState()
				slot0_1:DisplaySpinePainting(false)
			end

			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	slot0_1:InitCommon()

	slot1 = slot0_1.live2DBtn

	slot1:Update(slot0_1.paintingName, false)
	slot0_1:updateSpinePaintingState()
	onButton(slot0_1, slot0_1.btnChangeSkin, function ()
		local slot0
		slot0 = slot0_1.skin

		if ShipSkin.IsChangeSkin(slot0.id) then
			slot0_1:showSkinProfile(slot0_1.contextData.skinIndex, pg.ship_skin_template[ShipSkin.GetChangeSkinNextId(slot0.id)], slot0_1.prevSkinBtn)
		end
	end, SFX_CONFIRM)
	setActive(slot0_1.bottomTF, false)
	triggerToggle(slot0_1.toggles[slot0_0.INDEX_DETAIL], true)
end

slot0_0.InitSkinList = function(slot0_1)
	slot0_1.skinBtns = {}

	slot0_1.UISkinList:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.groupSkinList[slot1_2 + 1]
			slot4_2 = ShipProfileSkinBtn.New(slot2)

			table.insert(slot0_1.skinBtns, slot4_2)
			slot4_2:Update(slot3_2, slot0_1.shipGroup, table.contains(slot0_1.ownedSkinList, slot3_2.id))
			onButton(slot0_1, slot4_2._tf, function ()
				if not slot4_2.unlock then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_profile_skin_locked"))

					return
				end

				slot0_1:showSkinProfile(slot1_2, slot3_2, slot4_2)
			end, SFX_PANEL)
			setActive(slot2, slot3_2.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or not HXSet.isHxSkin())
		end
	end)
	slot0_1.UISkinList:align(#slot0_1.groupSkinList)
end

slot0_0.showSkinProfile = function(slot0, slot1, slot2, slot3)
	slot4 = ShipSkin.IsChangeSkin(slot2.id)

	setActive(slot0.btnChangeSkin, slot4)

	if slot4 then
		slot0.changeSkinToggle:setSkinData(slot2.id)
		setActive(slot0.btnChangeSkin, not slot0.changeSkinToggle:IsAsmrSkin())
	end

	slot0.contextData.skinIndex = slot1 + 1

	slot0:ShiftSkin(slot2)

	if slot0.prevSkinBtn then
		slot0.prevSkinBtn:UnShift()
	end

	slot3:Shift()

	slot0.prevSkinBtn = slot3
end

slot0_0.InitCommon = function(slot0)
	local slot2
	slot0:LoadSkinBg(slot0.shipGroup:rarity2bgPrintForGet(slot0.showTrans))

	slot5 = slot0.shipGroup
	slot6 = slot5

	setImageSprite(slot0.shipType, GetSpriteFromAtlas("shiptype", slot5.getShipType(slot6, slot0.showTrans)))
	setScrollText(tf(slot0.labelName), slot0.shipGroup:getName(slot0.showTrans))

	slot1 = slot0.shipGroup.shipConfig
	slot2 = pg.ship_data_template[slot1.id].star_max
	slot0.labelEnName.text = slot1.english_name

	for slot6 = 1, slot2 do
		cloneTplTo(slot0.star, slot0.stars)
	end

	slot0:FlushHearts()
	slot0:SetPainting(slot0.shipGroup:GetSkin(slot0.showTrans).id, slot0.showTrans)
end

slot0_0.SetPainting = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1:RecyclePainting()

	if slot2 and slot0_1.shipGroup.trans then
		slot1 = slot0_1.shipGroup.groupConfig.trans_skin
	end

	slot3 = pg.ship_skin_template[slot1].painting

	setPaintingPrefabAsync(slot0_1.painting, slot3, "chuanwu", function ()
		setActive(slot0_1.commonPainting, true)
	end)

	slot0_1.paintingName = slot3

	slot0_1:UpdateCryptolaliaBtn(slot1)
end

slot0_0.RecyclePainting = function(slot0)
	if slot0.paintingName then
		retPaintingPrefab(slot0.painting, slot0.paintingName)
	end
end

slot0_0.FlushHearts = function(slot0)
	local slot1
	slot1 = slot0.shipGroup.hearts

	setText(slot0.labelHeart, slot1 > 999 and "999+" or slot1)

	slot0.labelHeart:GetComponent("Text").color = slot0.shipGroup.iheart and Color.New(1, 0.6, 0.6) or Color.New(1, 1, 1)

	setActive(slot0.btnLikeDisact, not slot0.shipGroup.iheart)
	setActive(slot0.btnLikeAct, slot0.shipGroup.iheart)
end

slot0_0.LoadSkinBg = function(slot0_1, slot1_1)
	local slot6
	slot0_1.bluePintBg = slot0_1.isBluePrintGroup and slot0_1.shipGroup:rarity2bgPrintForGet(slot0_1.showTrans)
	slot0_1.metaMainBg = slot0_1.isMetaGroup and slot0_1.shipGroup:rarity2bgPrintForGet(slot0_1.showTrans)

	if slot0_1.shipSkinBg ~= slot1_1 then
		local slot3_1, slot4_1
		slot0_1.shipSkinBg = slot1_1

		slot3_1 = function()
			local slot0, slot3
			slot0 = PoolMgr.GetInstance()
			slot3 = slot0_1.shipGroup

			slot0:GetUI("raritydesign" .. slot3:getRarity(slot0_1.showTrans), true, function (slot0)
				slot0_1.designBg = slot0
				slot0_1.designName = "raritydesign" .. slot0_1.shipGroup:getRarity(slot0_1.showTrans)

				slot0.transform:SetParent(slot0_1.staticBg, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				SetTFLayerOrder(slot0.transform, LayerWeightConst.PAINTING_RARITY_DESIGN_LAYER)
				setActive(slot0, true)
			end)
		end

		slot4_1 = function()
			local slot0, slot3
			slot0 = PoolMgr.GetInstance()
			slot3 = slot0_1.shipGroup

			slot0:GetUI("raritymeta" .. slot3:getRarity(slot0_1.showTrans), true, function (slot0)
				slot0_1.metaBg = slot0
				slot0_1.metaName = "raritymeta" .. slot0_1.shipGroup:getRarity(slot0_1.showTrans)

				slot0.transform:SetParent(slot0_1.staticBg, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				setActive(slot0, true)
			end)
		end

		slot6 = pg.DynamicBgMgr.GetInstance()

		slot6:LoadBg(slot0_1, slot1_1, slot0_1.bg, slot0_1.staticBg, function (slot0)
			rtf(slot0).localPosition = Vector3(0, 0, 200)
			rtf(slot0).anchorMin = Vector2.zero
			rtf(slot0).anchorMax = Vector2.one
			rtf(slot0).offsetMin = Vector2(0, 0)
			rtf(slot0).offsetMax = Vector2(0, 0)
		end, function (slot0)
			if slot0_1.bluePintBg and slot1_1 == slot0_1.bluePintBg then
				if slot0_1.metaBg then
					setActive(slot0_1.metaBg, false)
				end

				if slot0_1.designBg and slot0_1.designName ~= "raritydesign" .. slot0_1.shipGroup:getRarity(slot0_1.showTrans) then
					PoolMgr.GetInstance():ReturnUI(slot0_1.designName, slot0_1.designBg)

					slot0_1.designBg = nil
				end

				if not slot0_1.designBg then
					slot3_1()
				else
					setActive(slot0_1.designBg, true)
				end
			elseif slot0_1.metaMainBg and slot1_1 == slot0_1.metaMainBg then
				if slot0_1.designBg then
					setActive(slot0_1.designBg, false)
				end

				if slot0_1.metaBg and slot0_1.metaName ~= "raritymeta" .. slot0_1.shipGroup:getRarity(slot0_1.showTrans) then
					PoolMgr.GetInstance():ReturnUI(slot0_1.metaName, slot0_1.metaBg)

					slot0_1.metaBg = nil
				end

				if not slot0_1.metaBg then
					slot4_1()
				else
					setActive(slot0_1.metaBg, true)
				end
			else
				if slot0_1.designBg then
					setActive(slot0_1.designBg, false)
				end

				if slot0_1.metaBg then
					setActive(slot0_1.metaBg, false)
				end
			end
		end)
	end
end

slot0_0.SwitchPage = function(slot0_1, slot1_1)
	if slot0_1.index ~= slot1_1 then
		seriesAsync({
			function (slot0)
				slot0_1:OverlayPanel(slot0_1.blurPanel)
				slot0()
			end,
			function (slot0_2)
				local slot1, slot2_2
				slot1 = slot0_1.pages[slot1_1]
				slot2_2 = slot1_1 == slot0_0.INDEX_PROFILE and not slot1:GetLoaded()

				slot1:ExecuteAction("Update", slot0_1.shipGroup, slot0_1.showTrans, function ()
					if slot2_2 then
						slot0_1:InitSkinList()
					end

					slot0_2()
				end)
			end,
			function (slot0)
				if not slot0_1.index then
					slot0()

					return
				end

				slot0_1.pages[slot0_1.index]:ExecuteAction("ExistAnim", slot1_0)
				slot0()
			end,
			function (slot0)
				local slot1
				slot1 = slot0_1.pages[slot1_1]

				SetParent(slot0_1.bottomTF, slot1._tf)
				setActive(slot0_1.bottomTF, true)
				setAnchoredPosition(slot0_1.bottomTF, {
					z = 0,
					x = -7,
					y = 24
				})
				slot1:ExecuteAction("EnterAnim", slot1_0)
				slot0_1:TweenPage(slot1_1)
				slot0()
			end,
			function (slot0)
				local slot1
				slot0_1.index = slot1_1
				slot1 = slot0_1.contextData.skinIndex
				slot1 = slot1 or 1

				if slot1_1 == slot0_0.INDEX_PROFILE and slot1 <= #slot0_1.skinBtns then
					triggerButton(slot0_1.skinBtns[slot1]._tf)
				end
			end
		})
	end
end

slot0_0.TweenPage = function(slot0, slot1)
	if slot1 == slot0_0.INDEX_DETAIL then
		LeanTween.moveX(rtf(slot0.leftProfile), -700, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(slot0.live2DBtn._tf), -70, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(slot0.spinePaintingBtn), -70, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(slot0.painting), slot0.paintingInitPos.x, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(slot0.name), slot0.nameInitPos.x, slot1_0):setEase(LeanTweenType.easeInOutSine)
	elseif slot1 == slot0_0.INDEX_PROFILE then
		LeanTween.moveX(rtf(slot0.leftProfile), 0, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(slot0.live2DBtn._tf), 60, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveY(rtf(slot0.spinePaintingBtn), 60, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(slot0.painting), slot0.paintingInitPos.x + 50, slot1_0):setEase(LeanTweenType.easeInOutSine)
		LeanTween.moveX(rtf(slot0.name), slot0.nameInitPos.x + 50, slot1_0):setEase(LeanTweenType.easeInOutSine)
	end
end

slot0_0.ShiftSkin = function(slot0_1, slot1)
	local slot2, slot4, slot5
	if slot0_1.index ~= slot0_0.INDEX_PROFILE or slot0_1.skin and slot1.id == slot0_1.skin.id then
		return
	end

	slot0_1.skin = slot1

	slot0_1:SetPainting(slot1.id, false)
	slot0_1:LoadModel(slot1)
	slot0_1.live2DBtn:Disable()
	slot0_1.live2DBtn:Update(slot0_1.paintingName, false)

	slot2 = nil

	LoadSpriteAtlasAsync("ui/share/btn_l2d_atlas", slot1 and slot1.spine_use_live2d == 1 and "spine_painting_bg" or "live2d_bg", function (slot0)
		GetComponent(slot0_1.blurPanel:Find("L2D_btn"), typeof(Image)).sprite = slot0
		GetComponent(slot0_1.blurPanel:Find("L2D_btn/img"), typeof(Image)).sprite = slot0

		GetComponent(slot0_1.blurPanel:Find("L2D_btn"), typeof(Image)):SetNativeSize()
		GetComponent(slot0_1.blurPanel:Find("L2D_btn/img"), typeof(Image)):SetNativeSize()
	end)

	slot0_1.spinePaintingisOn = false

	slot0_1:updateSpinePaintingState()
	slot0_1:DestroySpinePainting()
	slot0_1.pages[slot0_0.INDEX_PROFILE]:ExecuteAction("Flush", slot1, false)

	slot4 = nil
	slot5 = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot0_1.skin.painting, 0) == 0

	slot0_1:LoadSkinBg((not slot0_1.skin.bg_sp or slot0_1.skin.bg_sp == "" or not slot5 or slot0_1.skin.bg_sp) and (not slot0_1.skin.bg or slot0_1.skin.bg == "" or slot0_1.skin.bg) and slot0_1.shipGroup:rarity2bgPrintForGet(slot0_1.showTrans, slot0_1.skin.id))

	slot0_1.haveOp = checkABExist("ui/skinunlockanim/star_level_unlock_anim_" .. slot0_1.skin.id)
end

slot0_0.UpdateCryptolaliaBtn = function(slot0, slot1)
	setActive(slot0.cryptolaliaBtn, getProxy(PlayerProxy):getRawData():ExistCryptolalia(ShipSkin.New({
		id = slot1
	}):getConfig("ship_group")))
end

slot0_0.LoadModel = function(slot0_1, slot1_1)
	local slot3, slot2_1
	if slot0_1.inLoading then
		return
	end

	slot0_1:ReturnModel()

	slot2_1 = slot1_1.prefab
	slot0_1.inLoading = true
	slot3 = SpineAnimChar.New()

	slot3:SetPaint(slot2_1)
	slot3:Load(true, function (slot0)
		slot0_1.inLoading = false

		slot0:SetName(slot2_1)
		slot0:SetLocalPosition(Vector3.zero)
		slot0:SetLocalScale(Vector3(0.8, 0.8, 1))
		slot0:SetParent(slot0_1.modelContainer)
		slot0:SetAction(slot1_1.show_skin or "stand", 0)

		slot0_1.characterModel = slot0
		slot0_1.modelName = slot2_1
	end)
end

slot0_0.ReturnModel = function(slot0)
	if slot0.characterModel then
		slot0.characterModel:Dispose()

		slot0.characterModel = nil
	end
end

slot0_0.CreateLive2D = function(slot0_1)
	local slot2, slot3
	slot0_1.live2DBtn:SetEnable(false)

	if slot0_1.l2dChar then
		slot0_1.l2dChar:Dispose()

		slot0_1.l2dChar = nil
	end

	slot2 = pg.ship_skin_template[slot0_1.skin.id].live2d_offset_profile
	slot3 = nil
	slot3 = slot2 and #slot2 >= 3 and slot2 or {
		0,
		0,
		0,
		52
	}
	slot0_1.l2dChar = Live2DPainting.New(Live2DPainting.GenerateData({
		ship = Ship.New({
			noChangeSkin = true,
			configId = slot0_1.shipGroup:getShipConfigId(),
			skin_id = slot0_1.skin.id,
			propose = slot0_1.shipGroup.married
		}),
		position = Vector3(0, 0, 0),
		offset = slot2,
		parent = slot0_1.l2dRoot
	}), function (slot0)
		slot0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		slot0_1.live2DBtn:SetEnable(true)
	end)

	if isHalfBodyLive2D(slot0_1.skin.prefab) then
		setAnchoredPosition(slot0_1.l2dRoot, {
			y = -77 - (slot0_1.painting.rect.height - slot0_1.l2dRoot.rect.height * 1.5) / 2
		})
	else
		setAnchoredPosition(slot0_1.l2dRoot, {
			y = -40
		})
	end
end

slot0_0.GetModelAction = function(slot0, slot1)
	slot2 = nil

	if not slot1.spine_action or slot1.spine_action == "" then
		return "stand"
	else
		return slot1.spine_action
	end
end

slot0_0.OnCVBtnClick = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	if slot0_1.l2dActioning then
		return
	end

	slot2_1 = slot1_1.voice

	slot3_1 = function()
		local slot0_2, slot1_2
		slot0_2 = nil

		if slot1_1:isEx() then
			slot1_2 = slot2_1.l2d_action .. "_ex"

			if slot0_1.l2dChar and slot0_1.l2dChar:checkActionExist(slot1_2) then
				slot0_2 = slot1_2
			else
				slot0_2 = slot2_1.l2d_action
			end
		else
			slot0_2 = slot2_1.l2d_action
		end

		if slot0_1.l2dBtnOn and slot0_1.l2dChar and not slot0_1.l2dChar:enablePlayAction(slot0_2) then
			return
		end

		slot0_1:UpdatePaintingFace(slot1_1)

		if slot0_1.characterModel then
			slot0_1.characterModel:SetAction(slot0_1:GetModelAction(slot2_1), 0)
		end

		slot1_2 = {
			slot0_0.CHAT_SHOW_TIME
		}

		if slot0_1.live2DBtn.isOn and slot0_1.l2dChar then
			if slot0_1.l2dChar:IsLoaded() then
				slot0_1.l2dActioning = true

				if not slot1_1:L2dHasEvent() then
					parallelAsync({
						function (slot0)
							slot0_1:RemoveLive2DTimer()

							slot0_1.l2dActioning = slot0_1.l2dChar:TriggerAction(slot0_2, slot0)
						end,
						function (slot0)
							slot0_1:PlayVoice(slot1_1, slot1_2)
							slot0_1:ShowDailogue(slot1_1, slot1_2, slot0)
						end
					}, function ()
						slot0_1.l2dActioning = false
					end)
				else
					seriesAsync({
						function (slot0_3)
							local slot2
							slot0_1:RemoveLive2DTimer()

							if slot0_1.l2dChar:checkActionProfile(slot0_2) then
								slot2 = slot0_1.l2dChar
								slot0_1.l2dActioning = slot2:TriggerAction(slot0_2, slot0_3, nil, function (slot0)
									slot0_1:PlayVoice(slot1_1, slot1_2)
									slot0_1:ShowDailogue(slot1_1, slot1_2, slot0_3)
								end)
							else
								slot0_1:PlayVoice(slot1_1, slot1_2)
								slot0_1:ShowDailogue(slot1_1, slot1_2, slot0_3)
							end
						end
					}, function ()
						slot0_1.l2dActioning = false
					end)
				end
			end
		else
			slot0_1:PlayVoice(slot1_1, slot1_2)
			slot0_1:ShowDailogue(slot1_1, slot1_2)
		end
	end

	if slot2_1.key == "unlock" and slot0_1.haveOp then
		slot0_1:playOpening(slot3_1)
	elseif slot1_1.voice.resource_key == "get" then
		slot4 = slot1_1.skin.id

		if PaintingShowScene.GetSkinShowAble(slot4) then
			slot0_1:emit(ShipProfileMediator.OPEN_PAINTING_SHOW, slot4, function ()
				onNextTick(function ()
					slot3_1()
				end)
			end)
		else
			slot3_1()
		end
	else
		slot3_1()
	end
end

slot0_0.UpdatePaintingFace = function(slot0, slot1)
	local slot2, slot4, slot5, slot6
	slot2 = slot1.wordData
	slot4 = slot1.voice.key

	if slot2.mainIndex ~= nil then
		slot4 = "main_" .. slot2.mainIndex
	end

	if slot0.paintingFitter.childCount > 0 then
		ShipExpressionHelper.SetExpression(slot0.paintingFitter:GetChild(0), slot0.paintingName, slot4, slot2.maxfavor, slot1.skin.id)
	end

	if slot0.spinePainting then
		slot5 = nil

		if pg.AssistantInfo.GetAssistantEventsByDialog(slot4) then
			slot5 = pg.AssistantInfo.GetAssistantEventsByDialog(slot4).action
		end

		slot6 = ShipExpressionHelper.GetExpression(slot0.paintingName, slot4, slot2.maxfavor, slot1.skin.id)

		if slot6 ~= "" then
			slot0.spinePainting:SetAction(slot6, 1)

			if slot5 and slot0.spinePainting:getAnimationExist(slot5) then
				slot7 = slot0.spinePainting

				slot7:SetEmptyAction(1)

				slot7 = slot0.spinePainting

				slot7:SetOnceAction(slot5, nil, function ()
				end, true)
			elseif slot0.spinePainting:isInAction() then
				slot0.spinePainting:SetAction(slot0.spinePainting:getIdleName(), 0, true)
				slot0.spinePainting:ClearAction()
			end
		else
			slot0.spinePainting:SetEmptyAction(1)

			if slot5 and slot0.spinePainting:getAnimationExist(slot5) then
				slot7 = slot0.spinePainting

				slot7:SetOnceAction(slot5, nil, function ()
				end, true)
			elseif slot0.spinePainting:isInAction() then
				slot0.spinePainting:SetAction(slot0.spinePainting:getIdleName(), 0, true)
				slot0.spinePainting:ClearAction()
			end
		end
	end
end

slot0_0.PlayVoice = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot1.wordData
	slot4 = slot1.skin
	slot5 = slot1.words

	slot0:RemoveCvTimer()

	if not slot3.cvPath or slot3.cvPath == "" then
		return
	end

	if ShipWordHelper.CV_KEY_REPALCE <= slot5.voice_key or ShipWordHelper.CV_KEY_REPALCE <= slot5.voice_key_2 or slot5.voice_key == ShipWordHelper.CV_KEY_BAN_NEW then
		slot6 = 0

		if slot1.isLive2d and slot0.l2dChar and slot3.voiceCalibrate then
			slot6 = slot3.voiceCalibrate
		end

		slot7 = slot0.cvLoader

		slot7:DelayPlaySound(slot3.cvPath, slot6, function (slot0)
			if slot0 then
				slot2_1[1] = long2int(slot0.length) * 0.001
			end
		end)
	end

	slot6 = slot3.se

	if slot1.isLive2d and slot0.l2dChar and slot6 then
		slot0.cvLoader:RawPlaySound("event:/ui/" .. slot6[1], slot6[2])
	end
end

slot0_0.RemoveCvSeTimer = function(slot0)
	if slot0.cvSeTimer then
		slot0.cvSeTimer:Stop()

		slot0.cvSeTimer = nil
	end
end

slot0_0.RemoveCvTimer = function(slot0)
	if slot0.cvTimer then
		slot0.cvTimer:Stop()

		slot0.cvTimer = nil
	end
end

slot0_0.RemoveLive2DTimer = function(slot0)
	if slot0.Live2DTimer then
		LeanTween.cancel(slot0.Live2DTimer)

		slot0.Live2DTimer = nil
	end
end

slot0_0.ShowDailogue = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7
	slot0_1.dailogueCallback = slot3 or function ()
	end
	slot4 = slot1.wordData.textContent

	if not slot4 or slot4 == "" or slot4 == "nil" then
		if slot0_1.dailogueCallback then
			slot0_1.dailogueCallback()

			slot0_1.dailogueCallback = nil
		end

		return
	end

	slot5 = slot1.wordData.voiceCalibrate
	slot6 = slot0_1.chatText:GetComponent(typeof(Text))

	setText(slot0_1.chatText, SwitchSpecialChar(slot4))

	slot6.alignment = CHAT_POP_STR_LEN < #slot6.text and TextAnchor.MiddleLeft or TextAnchor.MiddleCenter
	slot7 = slot6.preferredHeight + 120
	slot0_1.chatBg.sizeDelta = slot0_1.initChatBgH < slot7 and Vector2.New(slot0_1.chatBg.sizeDelta.x, slot7) or Vector2.New(slot0_1.chatBg.sizeDelta.x, slot0_1.initChatBgH)

	slot0_1:StopDailogue()
	setActive(slot0_1.chatTF, true)
	LeanTween.scale(rtf(slot0_1.chatTF.gameObject), Vector3.New(1, 1, 1), slot0_0.CHAT_ANIMATION_TIME):setEase(LeanTweenType.easeOutBack):setDelay(slot5 and slot5 or 0):setOnComplete(System.Action(function ()
		LeanTween.scale(rtf(slot0_1.chatTF.gameObject), Vector3.New(0, 0, 1), slot0_0.CHAT_ANIMATION_TIME):setEase(LeanTweenType.easeInBack):setDelay(slot0_0.CHAT_ANIMATION_TIME + slot2_1[1]):setOnComplete(System.Action(function ()
			if slot0_1.dailogueCallback then
				slot0_1.dailogueCallback()

				slot0_1.dailogueCallback = nil
			end

			if slot0_1.spinePainting then
				slot0_1.spinePainting:SetEmptyAction(1)
			end
		end))
	end))
end

slot0_0.StopDailogue = function(slot0)
	LeanTween.cancel(slot0.chatTF.gameObject)

	slot0.chatTF.localScale = Vector3(0, 0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.paintingView.isPreview then
		slot0.paintingView:Finish(true)

		return
	end

	triggerButton(slot0.btnBack)
end

slot0_0.playOpening = function(slot0, slot1_1)
	local slot2, slot4
	slot2 = "star_level_unlock_anim_" .. slot0.skin.id

	if checkABExist("ui/skinunlockanim/" .. slot2) then
		slot4 = pg.CpkPlayMgr.GetInstance()

		slot4:PlayCpkMovie(function ()
		end, function ()
			if slot1_1 then
				slot1_1()
			end
		end, "ui/skinunlockanim", slot2, true, false)
	elseif slot1_1 then
		slot1_1()
	end
end

slot0_0.updateSpinePaintingState = function(slot0_1)
	local slot4
	if checkABExist(HXSet.autoHxShiftPath("spinepainting/" .. slot0_1.paintingName)) then
		setActive(slot0_1.spinePaintingBtn, true)

		slot4 = slot0_1.spinePaintingToggle

		setActive(slot4:Find("on"), slot0_1.spinePaintingisOn)

		slot4 = slot0_1.spinePaintingToggle

		setActive(slot4:Find("off"), not slot0_1.spinePaintingisOn)
		removeOnButton(slot0_1.spinePaintingBtn)
		onButton(slot0_1, slot0_1.spinePaintingBtn, function ()
			slot0_1.spinePaintingisOn = not slot0_1.spinePaintingisOn

			setActive(slot0_1.spinePaintingToggle:Find("on"), slot0_1.spinePaintingisOn)
			setActive(slot0_1.spinePaintingToggle:Find("off"), not slot0_1.spinePaintingisOn)

			if slot0_1.spinePaintingisOn then
				slot0_1:CreateSpinePainting()
			end

			setActive(slot0_1.viewBtn, not slot0_1.spinePaintingisOn)
			setActive(slot0_1.rotateBtn, not slot0_1.spinePaintingisOn)
			setActive(slot0_1.commonPainting, not slot0_1.spinePaintingisOn)
			setActive(slot0_1.spinePaintingRoot, slot0_1.spinePaintingisOn)
			setActive(slot0_1.spinePaintingBgRoot, slot0_1.spinePaintingisOn)
			slot0_1:StopDailogue()

			if slot0_1.skin then
				slot0_1.pages[slot0_0.INDEX_PROFILE]:ExecuteAction("Flush", slot0_1.skin, false)
			end
		end, SFX_PANEL)
	else
		setActive(slot0_1.spinePaintingBtn, false)
	end
end

slot0_0.CreateSpinePainting = function(slot0)
	if slot0.skin.id ~= slot0.preSkinId then
		slot0:DestroySpinePainting()

		slot1 = slot0.shipGroup
		slot0.spinePainting = SpinePainting.New(SpinePainting.GenerateData({
			ship = Ship.New({
				noChangeSkin = true,
				configId = slot1:getShipConfigId(),
				skin_id = slot0.skin.id
			}),
			position = Vector3(0, 0, 0),
			parent = slot0.spinePaintingRoot,
			offset = pg.ship_skin_template[slot0.skin.id].spine_offset_profile,
			effectParent = slot0.spinePaintingBgRoot
		}), function ()
		end)
		slot0.preSkinId = slot0.skin.id
	end

	slot0:DisplaySpinePainting(true)
end

slot0_0.clearLive2dPainting = function(slot0)
	if slot0.l2dChar then
		slot0.l2dChar:Dispose()

		slot0.l2dChar = nil
		slot0.l2dActioning = false
		slot0.cvLoader.prevCvPath = nil

		slot0:StopDailogue()
		slot0.cvLoader:StopSound()
	end
end

slot0_0.DestroySpinePainting = function(slot0)
	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end

	slot0.preSkinId = nil
end

slot0_0.onWeddingReview = function(slot0, slot1)
	if not slot1 and slot0.exitLoadL2d then
		slot0.exitLoadL2d = false

		slot0.live2DBtn:Update(slot0.paintingName, true)
	else
		slot0.live2DBtn:Update(slot0.paintingName, false)
	end

	slot0.live2DBtn:SetEnable(not slot1)

	if slot0.l2dChar and slot1 then
		slot0.l2dChar:Dispose()

		slot0.l2dChar = nil
		slot0.l2dActioning = false
		slot0.cvLoader.prevCvPath = nil

		slot0:StopDailogue()
		slot0.cvLoader:StopSound()

		slot0.exitLoadL2d = true
	end

	if slot0.spinePaintingRoot.childCount > 0 then
		setActive(slot0.commonPainting, not slot0.spinePaintingisOn)
	end
end

slot0_0.DisplaySpinePainting = function(slot0, slot1)
	setActive(slot0.spinePaintingRoot, slot1)
	setActive(slot0.spinePaintingBgRoot, slot1)
end

slot0_0.willExit = function(slot0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()
	SetParent(slot0.bottomTF, slot0._tf)

	slot4 = slot0._tf

	slot0:UnOverlayPanel(slot0.blurPanel, slot4)

	for slot4, slot5 in ipairs(slot0.pages) do
		slot5:Destroy()
	end

	if slot0.l2dChar then
		slot0.l2dChar:Dispose()

		slot0.l2dChar = nil
	end

	slot0:DestroySpinePainting()
	slot0.paintingView:Dispose()
	slot0.live2DBtn:Dispose()
	slot0.cvLoader:Dispose()
	slot0:ReturnModel()
	slot0:RecyclePainting()
	_.each(slot0.skinBtns or {}, function (slot0)
		slot0:Dispose()
	end)
	slot0:RemoveCvTimer()
	slot0:RemoveCvSeTimer()
	slot0:RemoveLive2DTimer()
end

return slot0_0
