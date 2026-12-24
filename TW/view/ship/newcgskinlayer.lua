local slot0_0
slot0_0 = class("NewCgSkinLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewCgSkinUI"
end

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.getResource = function(slot0)
	local slot2
	slot2 = {
		"ui/getrole"
	}

	table.insertto(slot2, CgSkin.GetCgPrint(slot0.contextData.cg_list))

	return table.insertto(slot2, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1)
	if slot1 then
		slot1()
	end
end

slot0_0.init = function(slot0)
	slot0.cgList = slot0.contextData.cg_list
	slot0.isInView = false
end

slot0_0.didEnter = function(slot0_1)
	slot0_1._shake = slot0_1._tf:Find("shake_panel")
	slot0_1._shade = slot0_1._tf:Find("shade")
	slot0_1._bg = slot0_1._shake:Find("bg")
	slot0_1._staticBg = slot0_1._bg:Find("static_bg")
	slot0_1._paintingTF = slot0_1._shake:Find("paint")
	slot0_1._left = slot0_1._shake:Find("left_panel")
	slot0_1._right = slot0_1._shake:Find("right_panel")
	slot0_1._viewBtn = slot0_1._left:Find("view_btn")
	slot0_1._shareBtn = slot0_1._left:Find("share_btn")
	slot0_1.clickTF = slot0_1._shake:Find("click")

	onButton(slot0_1, slot0_1._viewBtn, function ()
		slot0_1:paintView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clickTF, function ()
		if slot0_1.isInView then
			slot0_1:paintView()

			return
		end

		if slot0_1.isLoading then
			return
		end

		if slot0_1.cgIndex <= #slot0_1.cgList then
			slot0_1:SetCgSkin(slot0_1.cgList[slot0_1.cgIndex])

			return
		end

		slot0_1:closeView()
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)

	slot0_1.cgIndex = 1

	slot0_1:SetCgSkin(slot0_1.cgList[slot0_1.cgIndex])
end

slot0_0.SetCgSkin = function(slot0, slot1)
	if slot0.isLoading then
		return
	end

	slot0:clearPainting()

	slot0.cg = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.cg.alpha = 0
	slot2 = pg.ship_skin_illustration[slot1]

	slot0:shadeEffect()
	slot0:loadingPainting(slot2.prefab)
	setText(findTF(slot0._right, "name_card/ship_name"), slot2.name)
	setText(findTF(slot0._right, "name_card/cg_name"), slot2.name_illustration)

	slot0.cgIndex = slot0.cgIndex + 1
end

slot0_0.clearPainting = function(slot0)
	if slot0.paintingName then
		slot0:GetLoader():RemoveInst(findTF(slot0._paintingTF, "fitter"))

		slot0.paintingGo = nil
		slot0.paintingName = nil
	end
end

slot0_0.shadeEffect = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = LoadAny("ui/getrole", "", typeof(GameObject))
	slot1_1.layer = LayerMask.NameToLayer("UI")
	slot1_1.transform.localPosition = Vector3(0, 0, -10)

	setParent(slot1_1, slot0_1._tf, false)
	setActive(slot1_1, false)
	onNextTick(function ()
		setActive(slot1_1, true)
		setActive(slot0_1._shade, false)
	end)

	slot0_1.cg.alpha = 1
	slot2 = slot0_1._shade
	slot2:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)

	onButton(slot0_1, slot0_1._shareBtn, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewSkin)
	end, SFX_PANEL)
end

slot0_0.loadingPainting = function(slot0_1, slot1_1)
	local slot3, slot5, slot4_1
	slot0_1.isLoading = true
	slot3 = GetOrAddComponent(findTF(slot0_1._paintingTF, "fitter"), "PaintingScaler")
	slot3.FrameName = "mainNormal"
	slot3.Tween = 1
	slot4_1 = slot1_1
	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()

	slot5 = slot0_1:GetLoader()

	slot5:GetPaintingPrefab({
		slot0_1._paintingTF,
		slot1_1,
		"mainNormal"
	}, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()
		ShipExpressionHelper.SetExpression(slot0, slot4_1)
		setActive(slot0, false)
		setActive(slot0, true)

		slot0_1.paintingName = slot1_1
		slot0_1.paintingGo = slot0
		slot0_1.isLoading = false
	end)
end

slot0_0.paintView = function(slot0)
	slot0.isInView = not slot0.isInView

	setActive(slot0._right, not slot0.isInView)
	setActive(slot0._left, not slot0.isInView)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isLoading then
		return
	end

	triggerButton(slot0.clickTF)
end

slot0_0.recyclePainting = function(slot0)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
