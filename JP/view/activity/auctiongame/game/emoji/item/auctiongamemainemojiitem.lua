local slot0_0
slot0_0 = class("AuctionGameMainEmojiItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBtn, function ()
		local slot0
		slot0 = getProxy(AuctionGameProxy)

		if slot0:GetSwitchEmojiFlag() == 1 then
			return
		end

		if pg.TimeMgr.GetInstance():GetServerTime() < slot0:GetSendEmojiTimestamp() + pg.gameset.auction_emoji_duration.key_value then
			pg.TipsMgr.GetInstance():ShowTips(i18n("donot_send_emoji_frequently"))

			return
		end

		slot0_1:emit(AuctionGameMainEmojiMediator.ON_CLICK_EMOJI, slot0_1.id)
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2_1
	slot0_1:ReturnEmoji()

	slot0_1.id = slot1
	slot2_1 = pg.emoji_template[slot1]

	PoolMgr.GetInstance():GetPrefab("emoji/" .. slot2_1.pic, slot2_1.pic, true, function (slot0)
		local slot1, slot2
		if not IsNil(slot0_1._tf) then
			slot0.name = slot2_1.pic
			slot1 = slot0:GetComponent(typeof(Image))

			if slot1 then
				slot1.preserveAspect = true
			end

			tf(slot0).anchoredPosition = Vector2.zero
			rtf(slot0).sizeDelta = Vector2.New(210, 210)
			slot2 = slot0:GetComponent("Animator")

			if slot2 then
				slot2.enabled = false
			end

			slot2 = slot0:GetComponent("CriManaEffectUI")

			if slot2 then
				slot2:Pause(true)
			end

			setParent(slot0, slot0_1._tf)

			slot0_1.emojiTf = slot0
		else
			PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot2_1.pic, slot2_1.pic, slot0)
		end
	end)
	slot0_1:Show(true)
end

slot0_0.ReturnEmoji = function(slot0)
	if not slot0.id then
		return
	end

	if not IsNil(slot0.emojiTf) then
		slot1 = pg.emoji_template[slot0.id]

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.pic, slot1.pic, slot0.emojiTf)

		slot0.emojiTf = nil
	end
end

slot0_0.Show = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

slot0_0.willExit = function(slot0)
	slot0:ReturnEmoji()
	slot0:detach()
	Object.Destroy(slot0._go)
end

return slot0_0
