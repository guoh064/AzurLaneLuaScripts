local slot0_0
slot0_0 = class("MainBuySkinGiveGiftMainPage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, "ui/buyskingivegiftactivityui_atlas")

	return slot1
end

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.progressText = slot0.bg:Find("tip/Text")
	slot0.getBtn = slot0.bg:Find("tip")
	slot0.getTip = slot0.bg:Find("tip/red")
	slot0.got = slot0.bg:Find("tip/got")
	slot0.goBtn = slot0.bg:Find("go")
	slot1 = slot0.bg:Find("content")
	slot0.skinList = UIItemList.New(slot1, slot1:Find("tpl"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:GetAward()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.GO_CHANGE_SHOP)
	end, SFX_PANEL)

	slot1 = slot0_1.skinList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("got"), getProxy(ShipSkinProxy):hasNonLimitSkin(slot0_1.activity:GetSkinIds()[slot1 + 1]))
		end
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot4
	slot1 = slot0.activity
	slot4 = slot1:CanGetAward()
	slot5 = slot1:IsAwardGot()

	setText(slot0.progressText, i18n("main_buy_skin_give_gift_tip", slot1:GetOwnedSkinCount(), slot1:GetTargetCount()))
	setActive(slot0.getTip, slot4)
	setActive(slot0.got, slot5)
	setActive(slot0.goBtn, not slot5 and not slot4)
	slot0.skinList:align(#slot1:GetSkinIds())
end

slot0_0.GetAward = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0.activity.id)

	if slot1 and slot1:CanGetAward() then
		pg.m02:sendNotification(GAME.BUY_SKIN_GIVE_GIFT, {
			activity_id = slot1.id
		})
	end
end

return slot0_0
