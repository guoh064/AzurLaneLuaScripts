local slot0_0
slot0_0 = class("Dorm3dInsCharPage", import("view.base.BaseEventLogic"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)
	slot0_0.super.Ctor(slot0, slot2)

	slot0.tf = slot1
	slot0.go = slot1.gameObject

	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	local slot1, slot2, slot3
	slot2 = slot0_1.tf

	eachChild(slot2:Find("info"), function (slot0)
		local slot1
		slot1 = slot0.name

		setText(slot0:Find("label"), i18n("dorm3d_privatechat_" .. slot1))

		slot0_1[slot1 .. "Content"] = slot0:Find("val")
	end)

	slot1 = slot0_1.tf
	slot0_1.name = slot1:Find("name/Text")
	slot1 = slot0_1.tf
	slot0_1.avatar = slot1:Find("avatar/img")
	slot1 = slot0_1.tf
	slot0_1.desc = slot1:Find("invite/desc")
	slot2 = slot0_1.tf

	setText(slot2:Find("invite/hint/Text"), i18n("dorm3d_privatechat_room_character"))

	slot1 = slot0_1.tf
	slot0_1.inviteListContainer = slot1:Find("invite/list")
	slot3 = slot0_1.inviteListContainer
	slot0_1.inviteItemList = UIItemList.New(slot0_1.inviteListContainer, slot3:Find("tpl"))
	slot1 = slot0_1.inviteItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateInvite(slot1, slot2)
		end
	end)
end

slot0_0.Flush = function(slot0, slot1)
	slot0.data = slot1
	slot0.charIds, slot0.unlockIds, slot0.roomIds = slot1:GetWelcomeCharList()

	setText(slot0.name, slot1:GetConfig("room"))
	GetImageSpriteFromAtlasAsync(slot1:GetCard(), "", slot0.avatar, true)
	setText(slot0.welcomeContent, #slot0.unlockIds)
	setText(slot0.desc, slot1:GetDesc())
	slot0.inviteItemList:align(#slot0.charIds)
end

slot0_0.UpdateInvite = function(slot0_1, slot1, slot2)
	local slot5, slot3_1, slot6_1
	slot3_1 = slot0_1.charIds[slot1 + 1]
	slot5 = getProxy(Dorm3dInsProxy)
	slot5 = slot5:GetRoomById(slot0_1.roomIds[slot1 + 1])
	slot6_1 = not table.contains(slot0_1.unlockIds, slot3_1)

	GetImageSpriteFromAtlasAsync(slot5:GetIcon(), "", slot2:Find("mask/icon"))
	setActive(slot2:Find("lock"), slot6_1)
	onButton(slot0_1, slot2, function ()
		if not slot6_1 then
			return
		end

		if not slot0_1.data:IsDownloaded() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_privatechat_room_unlock"))

			return
		end

		if not pg.NewStoryMgr.GetInstance():IsPlayed("DORM3D_GUIDE_06") then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_privatechat_room_guide"))

			return
		end

		slot0_1:emit(Dorm3dInsMainMediator.OPEN_ROOM_UNLOCK_WINDOW, slot0_1.data.id, slot3_1)
	end)
end

slot0_0.Show = function(slot0)
	setActive(slot0.tf, true)
end

slot0_0.Hide = function(slot0)
	setActive(slot0.tf, false)
end

slot0_0.Destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0
