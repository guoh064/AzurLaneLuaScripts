local slot0_0
slot0_0 = class("EducateCharSelectPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "EducateCharDockSelectUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.titleTxt = slot0._tf:Find("title/Text"):GetComponent(typeof(Text))
	slot0.labelTxt = slot0._tf:Find("left/label/icon"):GetComponent(typeof(Image))
	slot0.paintingTr = slot0._tf:Find("left/print/mask/painting")
	slot0.scrollrect = slot0._tf:Find("list")
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("list/content"), slot0._tf:Find("list/content/tpl"))
	slot0.dotUIItemList = UIItemList.New(slot0._tf:Find("list/dots"), slot0._tf:Find("list/dots/tpl"))
	slot0.confirmBtn = slot0._tf:Find("confirm_btn")
	slot0.nextArr = slot0._tf:Find("prints/next")
	slot0.prevArr = slot0._tf:Find("prints/prev")
	slot0.nextPrint = slot0._tf:Find("prints/print1")
	slot0.prevPrint = slot0._tf:Find("prints/print2")
	slot0.animation = slot0._tf:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0._tf:GetComponent(typeof(DftAniEvent))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		if slot0_1.doAnim then
			return
		end

		if not slot0_1.selectedId then
			return
		end

		slot0 = slot0_1

		slot0:emit(EducateCharDockScene.ON_SELECTED, slot0_1.selectedId)

		slot0_1.doAnim = true
		slot0 = slot0_1

		slot0:Back(function ()
			slot0_1.doAnim = nil

			slot0_1:emit(EducateCharDockScene.ON_CONFIRM, slot0_1.selectedId)
		end)
	end, SFX_PANEL)
	slot0_1:bind(EducateCharDockScene.MSG_CLEAR_TIP, function (slot0, slot1)
	end)
end

slot0_0.Back = function(slot0_1, slot1_1)
	slot0_1.dftAniEvent:SetEndEvent(function (slot0)
		slot0_1.dftAniEvent:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.animation:Play("anim_educate_chardockselect_out")
end

slot0_0.Update = function(slot0, slot1, slot2)
	slot0.group = slot1

	if slot1:IsSelected(slot2) then
		slot0.selectedId = slot2
	end

	slot0.timers = {}

	slot0:FlushPainting(slot1:GetShowPainting())
	slot0:InitLabel()
	slot0:UpdateTitle()
	slot0:InitList()
	slot0:UpdateDots()
	slot0:Show()
end

slot0_0.UpdateTitle = function(slot0)
	slot0.titleTxt.text = slot0.group:GetTitle()
end

slot0_0.InitLabel = function(slot0)
	slot0.labelTxt.sprite = GetSpriteFromAtlas("ui/EducateDockUI_atlas", slot0.group:GetSpriteName())

	slot0.labelTxt:SetNativeSize()
end

slot0_0.FlushPainting = function(slot0, slot1)
	slot0:ReturnPainting()
	setPaintingPrefabAsync(slot0.paintingTr, slot1, "tb1")

	slot0.paintingName = slot1
end

slot0_0.InitList = function(slot0_1)
	local slot3, slot2_1
	slot2_1 = slot0_1.group:GetCharIdList()

	slot0_1:ReturnCardList()

	slot0_1.cards = {}

	slot0_1:RemoveAllTimer()
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			slot0_1:UpdateCard(slot2, slot3, slot1)

			slot0_1.cards[slot3] = slot2
		end
	end)
	slot0_1.uiItemList:align(#slot2_1)

	slot3 = #slot2_1 > 2

	setActive(slot0_1.nextArr, slot3)
	setActive(slot0_1.prevArr, slot3)
	setActive(slot0_1.nextPrint, not slot3)
	setActive(slot0_1.prevPrint, not slot3)
	scrollTo(slot0_1.scrollrect, 0, 0)
end

slot0_0.UpdateDots = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.group:GetCharIdList()

	slot0_1.dotUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Image"), slot2_1[slot1 + 1] == slot0_1.selectedId)
		end
	end)
	slot0_1.dotUIItemList:align(#slot2_1)
end

slot0_0.IsLockCard = function(slot0, slot1)
	return not table.contains(NewEducateHelper.GetAllUnlockSecretaryIds(), slot1)
end

slot0_0.UpdateCard = function(slot0_1, slot1, slot2_1, slot3)
	local slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = slot1:Find("anim_root")
	slot5_1 = pg.secretary_special_ship[slot2_1]

	setPaintingPrefab(slot4_1:Find("mask/painting"), slot5_1.prefab, "tb")
	setActive(slot4_1:Find("lock"), slot0_1:IsLockCard(slot5_1.id))
	setScrollText(slot4_1:Find("lock/desc/Text"), slot5_1.unlock_desc)

	slot6_1 = function()
		setActive(slot4_1:Find("tip"), getProxy(SettingsProxy):_ShouldEducateCharTip(slot2_1))
	end

	slot6_1()

	slot7_1 = function()
		setActive(slot4_1:Find("mark"), true)

		slot0_1.selectedId = slot2_1

		slot0_1:UpdateDots()
		slot0_1:FlushPainting(slot5_1.painting)

		slot0_1.prevSelected = slot4_1

		slot0_1.animation:Stop()
		slot0_1.animation:Play("anim_educate_chardockselect_change")
	end

	onButton(slot0_1, slot4_1, function ()
		if slot0_1:IsLockCard(slot2_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_lock_tip"))

			return
		end

		if getProxy(SettingsProxy):ClearEducateCharTip(slot2_1) then
			slot6_1()
		end

		slot0_1:ClearPrevSelected()

		if slot0_1.selectedId == slot2_1 then
			slot0_1.selectedId = 0

			slot0_1:UpdateDots()

			return
		end

		slot7_1()
	end, SFX_PANEL)

	if slot0_1.selectedId == slot2_1 then
		slot7_1()
	end

	setActive(slot4_1, false)

	slot0_1.timers[slot3] = Timer.New(function ()
		setActive(slot4_1, true)
		slot4_1:GetComponent(typeof(Animation)):Play("anim_educate_chardockselect_tpl")
	end, math.max(1e-05, slot3 * 0.066), 1)

	slot0_1.timers[slot3]:Start()
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()

		slot5 = nil
	end

	slot0.timers = {}
end

slot0_0.ClearPrevSelected = function(slot0)
	if slot0.prevSelected then
		setActive(slot0.prevSelected:Find("mark"), false)

		slot0.prevSelected = nil
	end
end

slot0_0.ReturnPainting = function(slot0)
	if slot0.paintingName then
		retPaintingPrefab(slot0.paintingTr, slot0.paintingName)

		slot0.paintingName = nil
	end
end

slot0_0.ReturnCardList = function(slot0)
	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		retPaintingPrefab(slot5:Find("mask/painting"), pg.secretary_special_ship[slot4].prefab)
	end

	slot0.cards = {}
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ClearPrevSelected()

	slot0.selectedId = nil

	slot0:ReturnCardList()
	slot0:RemoveAllTimer()
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveAllTimer()
	slot0:ReturnPainting()
	slot0:ReturnCardList()
	slot0.dftAniEvent:SetEndEvent(nil)
end

return slot0_0
