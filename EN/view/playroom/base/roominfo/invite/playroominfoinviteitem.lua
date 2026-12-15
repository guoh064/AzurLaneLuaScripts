local slot0_0
slot0_0 = class("PlayRoomInfoInviteItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	setText(slot0.uiOnlineText, i18n("island_btn_label_online"))
end

slot0_0.didEnter = function(slot0_1, slot1_1)
	local slot3, slot4
	setText(slot0_1.uiNameText, slot1_1.name)
	setText(slot0_1.uiLevelText, slot1_1.level)
	LoadSpriteAsync("qicon/" .. Ship.New({
		configId = slot1_1.icon
	}):getPrefab(), "", function (slot0)
		slot0_1.uiIcon.sprite = slot0
	end)

	slot3 = slot1_1:isOnline()

	setActive(slot0_1.uiOnlineTf, slot3)
	setActive(slot0_1.uiOfflineTf, not slot3)

	if not slot3 then
		setText(slot0_1.uiOfflineText, getOfflineTimeStamp(slot1_1.preOnLineTime))
	else
		setText(slot0_1.uiOnlineText, i18n("island_btn_label_online"))
	end

	setText(slot0_1.uiInviteText, i18n("island_btn_label_invitation"))
	setText(slot0_1.uiCancelText, i18n("island_btn_label_invitation_already"))
	onButton(slot0_1, slot0_1.uiInviteBtn, function ()
		slot0_1:emit(PlayRoomInfoInviteMediator.ON_CLICK_INVITE, {
			id = slot1_1.id
		})
	end, SFX_PANEL)

	slot4 = getProxy(PlayRoomProxy):GetInviteRecordByID(slot1_1.id)

	setActive(slot0_1.uiInviteBtn, slot4 == nil)
	setActive(slot0_1.uiCancelBtn, slot4 ~= nil)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
