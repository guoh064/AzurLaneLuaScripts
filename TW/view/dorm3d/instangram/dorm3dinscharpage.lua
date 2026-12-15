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
	eachChild(slot0_1.tf:Find("entrance"), function (slot0)
		local slot1
		slot1 = slot0.name
		slot0_1[slot1 .. "Btn"] = slot0
		slot0_1[slot1 .. "Content"] = slot0:Find("content")
		slot0_1[slot1 .. "Tip"] = slot0:Find("tip")

		setText(slot0:Find("label"), i18n("dorm3d_privatechat_" .. slot1))
	end)
	onButton(slot0_1, slot0_1.insBtn, function ()
		slot0_1:emit(Dorm3dInsMainLayer.OPEN_INS)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.chatBtn, function ()
		slot0_1:emit(Dorm3dInsMainLayer.OPEN_CHAT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.phoneBtn, function ()
		slot0_1:emit(Dorm3dInsMainLayer.OPEN_PHONE)
	end, SFX_PANEL)

	slot0_1.name = slot0_1.tf:Find("name/Text")
	slot0_1.avatar = slot0_1.tf:Find("avatar/mask/img")
	slot0_1.likeBtn = slot0_1.tf:Find("avatar/like_bottom")
	slot0_1.like = slot0_1.likeBtn:Find("like")

	onButton(slot0_1, slot0_1.likeBtn, function ()
		if not slot0_1.data:IsDownloaded() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_privatechat_room_unlock"))

			return
		end

		setActive(slot0_1.like, not slot0_1.data:IsCare())
		slot0_1.data:SetCare(slot0_1.data:IsCare() and 0 or 1)
		slot0_1:emit(Dorm3dInsMainLayer.FLUSH_LEFT)
	end)
	eachChild(slot0_1.tf:Find("info"), function (slot0)
		local slot1
		slot1 = slot0.name

		setText(slot0:Find("label"), i18n("dorm3d_privatechat_" .. slot1))

		slot0_1[slot1 .. "Content"] = slot0:Find("val")
	end)
	setText(slot0_1.tf:Find("block/Text"), i18n("secretary_closed"))
	setActive(slot0_1.tf:Find("entrance/phone"), not DORM_LOCK_INS_PHONE)
	setActive(slot0_1.tf:Find("block"), DORM_LOCK_INS_PHONE)
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot2
	slot0_1.data = slot1

	setText(slot0_1.name, slot1:GetName())
	GetImageSpriteFromAtlasAsync(slot1:GetCard(), "", slot0_1.avatar, true)
	setText(slot0_1.favorContent, slot1:GetFavorLevel())
	setText(slot0_1.furnitureContent, slot1:GetFurnitureNum())
	setText(slot0_1.visitContent, slot1:GetLastVisit())
	setText(slot0_1.giftContent, slot1:GetGiftNum())

	slot2 = function(slot0, slot1, slot2)
		setActive(slot0_1[slot0 .. "Tip"], slot1)
		setText(slot0_1[slot0 .. "Content"], slot1 and setColorStr(slot2, "#32a6e8") or slot2)
	end

	slot2("ins", slot1:GetInsContent())
	slot2("chat", slot1:GetChatContent())
	slot2("phone", slot1:GetPhoneContent())
	setActive(slot0_1.like, slot1:IsCare())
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
