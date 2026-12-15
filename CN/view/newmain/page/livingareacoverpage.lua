local slot0_0
slot0_0 = class("LivingAreaCoverPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LivingAreaCoverUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.tpl = slot0._tf:Find("bg/tpl")

	setActive(slot0.tpl, false)

	slot0.frameTF = slot0._tf:Find("bg/frame")
	slot0.contentTF = slot0.frameTF:Find("view/content")
	slot0.unlockTF = slot0.contentTF:Find("unlock")

	setText(slot0.unlockTF:Find("title/Text"), i18n("word_unlock"))

	slot0.unlockUIList = UIItemList.New(slot0.unlockTF:Find("list"), slot0.tpl)
	slot0.lockTF = slot0.contentTF:Find("lock")

	setText(slot0.lockTF:Find("title/Text"), i18n("word_lock"))

	slot0.lockUIList = UIItemList.New(slot0.lockTF:Find("list"), slot0.tpl)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:CheckSet()
	end, SFX_PANEL)

	slot3 = slot0_1.frameTF

	onButton(slot0_1, slot3:Find("close"), function ()
		slot0_1:CheckSet()
	end, SFX_PANEL)

	slot1 = slot0_1.unlockUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot1, slot2, "unlock")
		end
	end)

	slot1 = slot0_1.lockUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot1, slot2, "lock")
		end
	end)
end

slot0_0.updateItem = function(slot0_1, slot1, slot2, slot3)
	local slot9, slot4_1, slot5_1, slot6_1
	slot4_1 = slot1 + 1
	slot5_1 = slot3 == "unlock"

	if slot5_1 then
		slot6_1 = slot0_1.unlockList[slot4_1]

		if not slot6_1 then
			slot6_1 = slot0_1.lockList[slot4_1]
		end
	end

	LoadImageSpriteAsync(slot6_1:GetIcon(), "", slot2:Find("icon"), true)
	setText(slot2:Find("lock/Image/Text"), slot6_1:GetUnlockText())
	setActive(slot2:Find("lock"), not slot5_1)
	setActive(slot2:Find("selected"), slot5_1)
	onButton(slot0_1, slot2, function ()
		if not slot5_1 then
			return
		end

		if slot0_1.selectedIdx ~= slot4_1 then
			if slot6_1:IsNew() then
				slot6_1:ClearNew()
				getProxy(LivingAreaCoverProxy):UpdateCover(slot6_1)
			end

			slot0_1.selectedIdx = slot4_1

			slot0_1.unlockUIList:align(#slot0_1.unlockList)

			if slot0_1.contextData and slot0_1.contextData.onSelected then
				slot0_1.contextData.onSelected(slot6_1)
			end
		end
	end, SFX_CONFIRM)
	setActive(slot2:Find("new"), slot6_1:IsNew())

	slot9 = slot2

	setActive(slot2.Find(slot9, "selected"), slot5_1 and slot0_1.selectedIdx == slot4_1)
end

slot0_0.Show = function(slot0)
	local slot1
	slot0_0.super.Show(slot0)

	slot1 = getProxy(LivingAreaCoverProxy)
	slot0.coverId = slot1:GetCoverId()
	slot0.unlockList = slot1:GetUnlockList()
	slot0.lockList = slot1:GetLockList()

	slot0:Sort()

	slot0.selectedIdx = 1

	slot0.unlockUIList:align(#slot0.unlockList)
	slot0.lockUIList:align(#slot0.lockList)
	quickPlayAnimation(slot0._tf, "anim_dorm3d_areacover_in")
end

slot0_0.Sort = function(slot0_1)
	table.sort(slot0_1.unlockList, CompareFuncs({
		function (slot0)
			return slot0.id == slot0_1.coverId and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
	table.sort(slot0_1.lockList, CompareFuncs({
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.CheckSet = function(slot0_1)
	local slot1
	slot1 = slot0_1.unlockList[slot0_1.selectedIdx].id

	if slot1 ~= slot0_1.coverId then
		pg.m02:sendNotification(GAME.CHANGE_LIVINGAREA_COVER, {
			coverId = slot1,
			callback = function ()
				slot0_1:Hide()
			end
		})
	else
		slot0_1:Hide()
	end
end

slot0_0.Hide = function(slot0_1)
	if slot0_1:isShowing() and not slot0_1.inExitAnim then
		slot0_1.inExitAnim = nil

		quickPlayAnimation(slot0_1._tf, "anim_dorm3d_areacover_out")
		onDelayTick(function ()
			slot0_1.inExitAnim = nil

			if slot0_1.contextData and slot0_1.contextData.onHide then
				slot0_1.contextData.onHide()
			end

			slot0_0.super.Hide(slot0_1)
		end, 0.2)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
