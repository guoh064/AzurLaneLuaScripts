local slot0_0
slot0_0 = class("EmojiInfoLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EmojiInfoUI"
end

slot0_0.init = function(slot0)
	slot0.nameTxt = slot0._tf:Find("frame/name"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.emojiContainer = slot0._tf:Find("frame/icon_bg")

	setText(slot0._tf:Find("frame/tip"), i18n("word_click_to_close"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	slot0_1:Flush()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.Flush = function(slot0)
	slot1 = slot0.contextData.id

	assert(slot1)

	slot2 = pg.emoji_template[slot1]
	slot0.nameTxt.text = slot2.item_name
	slot0.descTxt.text = slot2.item_desc

	slot0:ReturnEmoji()
	slot0:LoadEmoji(slot2)
end

slot0_0.LoadEmoji = function(slot0_1, slot1)
	local slot2
	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab("emoji/" .. slot1.pic, slot1.pic, true, function (slot0)
		local slot1
		slot1 = slot0:GetComponent("Animator")

		if slot1 then
			slot1.enabled = true
		end

		setParent(slot0, slot0_1.emojiContainer, false)

		slot0_1.emoji = slot0
	end)

	slot0_1.template = slot1
end

slot0_0.ReturnEmoji = function(slot0)
	if slot0.template and slot0.emoji then
		slot1 = slot0.template

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.pic, slot1.pic, slot0.emoji)

		slot0.template = nil
		slot0.emoji = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:ReturnEmoji()
end

return slot0_0
