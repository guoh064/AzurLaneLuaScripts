local slot0_0
slot0_0 = class("EducateCharGroupPage", import("view.base.BaseEventLogic"))

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)
	slot0_0.super.Ctor(slot0, slot2)

	slot0.contextData = slot3
	slot0.tf = slot1
	slot0.go = slot1.gameObject
	slot0.confirmBtn = findTF(slot1, "confirm_btn")
	slot0.cancelBtn = findTF(slot1, "cancel_btn")
	slot0.uiItemList = UIItemList.New(findTF(slot1, "main/list"), findTF(slot1, "main/list/tpl"))
	slot0.tabItemList = UIItemList.New(findTF(slot1, "tab/list"), findTF(slot1, "tab/list/tpl"))
	slot0.profileBtn = findTF(slot1, "right/icon")
	slot0.animation = slot1:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot0.timers = {}

	slot0:RegisterEvent()
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.profileBtn, function ()
		slot0_1:emit(EducateCharDockMediator.GO_PROFILE, slot0_1.selectedCharacterId)
	end, SFX_PANEL)
	slot0_1:bind(EducateCharDockScene.MSG_CLEAR_TIP, function (slot0, slot1)
		slot0_1:FlushList(slot0_1.selectedId)
	end)
end

slot0_0.Update = function(slot0)
	slot0:InitData()
	slot0:InitTabs()
	slot0:InitList()
	slot0:CheckChangeFormShop()
end

slot0_0.Show = function(slot0)
	setActive(slot0.tf, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0.tf, false)
	slot0:RemoveAllTimer()
end

slot0_0.GetSelectedId = function(slot0)
	return getProxy(PlayerProxy):getRawData():GetEducateCharacter()
end

slot0_0.GetSelectedCharacterId = function(slot0)
	slot1 = slot0:GetSelectedId()

	if slot0.contextData.tbSkinId then
		slot1 = NewEducateHelper.GetSecIdBySkinId(slot0.contextData.tbSkinId)
	end

	for slot5, slot6 in ipairs(slot0.characterList) do
		if slot6:IsSelected(slot1) then
			return slot5
		end
	end

	for slot5, slot6 in ipairs(slot0.characterList) do
		if not slot6:IsLock() then
			return slot5
		end
	end
end

slot0_0.InitData = function(slot0)
	slot0.characterList = NewEducateHelper.GetEducateCharacterList()
	slot0.selectedCharacterId = slot0:GetSelectedCharacterId()
	slot0.selectedId = slot0:GetSelectedId()
end

slot0_0.CheckChangeFormShop = function(slot0)
	if not slot0.contextData.tbSkinId then
		return
	end

	slot2 = slot0.characterList[slot0.selectedCharacterId].id
	slot3 = pg.secretary_special_ship[NewEducateHelper.GetSecIdBySkinId(slot0.contextData.tbSkinId)].group

	for slot7, slot8 in ipairs(slot0.characterList) do
		if slot8.id == slot2 then
			slot0:emit(EducateCharDockScene.ON_SELECT, slot8:GetGroupById(slot3), slot0.selectedId)

			return
		end
	end
end

slot0_0.InitTabs = function(slot0_1)
	slot0_1.tabItemList:make(function (slot0, slot1, slot2)
		local slot3_2, slot4_2
		slot3_2 = slot1 + 1
		slot4_2 = slot0_1.characterList[slot3_2]

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("lock"), slot4_2:IsLock())
			setActive(slot2:Find("border/selected"), slot3_2 == slot0_1.selectedCharacterId)
			setActive(slot2:Find("border/normal"), slot3_2 ~= slot0_1.selectedCharacterId)
			setActive(slot2:Find("tip"), slot4_2:ShouldTip())
		elseif slot0 == UIItemList.EventInit then
			GetImageSpriteFromAtlasAsync("qicon/" .. slot4_2:GetDefaultFrame(), "", slot2:Find("frame"))
			onButton(slot0_1, slot2, function ()
				if slot4_2:IsLock() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_character_unlock"))

					return
				end

				if slot3_2 ~= slot0_1.selectedCharacterId then
					slot0_1.selectedCharacterId = slot3_2

					slot0_1.tabItemList:align(#slot0_1.characterList)
					slot0_1:InitList()
				end
			end)
		end
	end)
	slot0_1.tabItemList:align(#slot0_1.characterList)
end

slot0_0.InitList = function(slot0_1)
	local slot1_1
	slot0_1.cards = {}
	slot1_1 = slot0_1.characterList[slot0_1.selectedCharacterId]:GetGroupList()

	table.sort(slot1_1, function (slot0, slot1)
		return slot0:GetSortWeight() < slot1:GetSortWeight()
	end)
	slot0_1:RemoveAllTimer()
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			slot0_1:InitCard(slot2, slot3, slot1)
			slot0_1:UpdateCard(slot2, slot3)

			slot0_1.cards[slot2] = slot3
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
end

slot0_0.FlushList = function(slot0, slot1)
	slot0.selectedId = slot1

	slot0:InitList()
	slot0.tabItemList:align(#slot0.characterList)
end

slot0_0.InitCard = function(slot0_1, slot1, slot2_1, slot3)
	local slot5, slot6, slot7, slot8, slot4_1
	slot4_1 = slot1:Find("anim_root")
	slot5 = slot2_1:IsSp()

	setActive(slot4_1:Find("bg"), not slot5)
	setActive(slot4_1:Find("sp_bg"), slot5)
	setActive(slot4_1:Find("mask"), not slot5)
	setActive(slot4_1:Find("sp_mask"), slot5)
	setActive(slot4_1:Find("sp"), slot5)
	setActive(slot4_1:Find("label"), not slot5)
	setActive(slot4_1:Find("sp_label"), slot5)

	slot6 = slot2_1:GetShowPainting()

	if slot5 then
		slot7 = slot0_1:GetLoader()

		slot7:GetPaintingPrefab({
			slot4_1:Find("sp_mask/painting"),
			slot6,
			"tb2"
		}, true, nil)
	else
		slot7 = slot4_1:Find("label/Text"):GetComponent(typeof(Image))
		slot7.sprite = LoadSprite("ui/EducateDockUI_atlas", slot2_1:GetSpriteName())

		slot7:SetNativeSize()

		slot8 = slot0_1:GetLoader()

		slot8:GetPaintingPrefab({
			slot4_1:Find("mask/painting"),
			slot6,
			"tb2"
		}, true, nil)
	end

	onButton(slot0_1, slot4_1, function ()
		local slot0, slot2, slot4
		if slot0_1.doAnim then
			return
		end

		if slot2_1:IsLock() then
			slot0 = pg.secretary_special_ship[slot2_1.id]

			if slot0.unlock_type == 4 then
				local slot1_2
				slot1_2 = slot0.unlock[1]
				slot2 = pg.ship_skin_template[slot1_2].shop_id

				if slot2 ~= 0 and Goods.Create({
					shop_id = slot2
				}, Goods.TYPE_SKIN):inTime() then
					slot4 = {}

					if PLATFORM_CODE ~= PLATFORM_JP then
						table.insert(slot4, function (slot0)
							local slot1
							slot1 = pg.MsgboxMgr.GetInstance()

							slot1:ShowMsgBox({
								content = i18n("child2_secretary_skin_confirm"),
								onYes = slot0
							})
						end)
					end

					seriesAsync(slot4, function ()
						slot0_1:emit(EducateCharDockMediator.ON_SKIN_SHOP, slot1_2)
					end)

					return
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("child2_secretary_skin_expire"))

				return
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_lock_tip"))

			return
		end

		slot0_1.doAnim = true

		slot0_1.dftAniEvent:SetEndEvent(function (slot0)
			slot0_1.doAnim = nil

			slot0_1.dftAniEvent:SetEndEvent(nil)
			slot0_1:emit(EducateCharDockScene.ON_SELECT, slot2_1, slot0_1.selectedId)
		end)
		slot0_1.animation:Play("anim_educate_chardock_grouppage_out")
	end, SFX_PANEL)
	setActive(slot4_1, false)

	slot0_1.timers[slot3] = Timer.New(function ()
		setActive(slot4_1, true)
		slot4_1:GetComponent(typeof(Animation)):Play("anim_educate_chardock_tpl")
	end, math.max(1e-05, slot3 * 0.066), 1)

	slot0_1.timers[slot3]:Start()
end

slot0_0.UpdateCard = function(slot0, slot1, slot2)
	slot3 = slot1:Find("anim_root")

	setActive(slot3:Find("lock"), slot2:IsLock())
	setActive(slot3:Find("mark"), slot2:IsSelected(slot0.selectedId))
	setScrollText(slot3:Find("lock/desc/Text"), slot2:GetUnlockDesc())
	setActive(slot3:Find("tip"), slot2:ShouldTip())
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()

		slot5 = nil
	end

	slot0.timers = {}
end

slot0_0.Destroy = function(slot0)
	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot7 = slot5:GetShowPainting()

		slot0:GetLoader():RemoveInst(slot5:IsSp() and slot4:Find("sp_mask/painting") or slot4:Find("mask/painting"))
	end

	pg.DelegateInfo.Dispose(slot0)
	slot0.dftAniEvent:SetEndEvent(nil)
	slot0:RemoveAllTimer()
end

return slot0_0
