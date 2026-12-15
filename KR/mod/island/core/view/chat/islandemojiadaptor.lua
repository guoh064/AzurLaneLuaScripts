local slot0_0
slot0_0 = class("IslandEmojiAdaptor", import("..IslandBaseUnit"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.loaded = false
end

slot0_0.Init = function(slot0_1, slot1)
	local slot2_1
	slot0_1.emojiLayer = IslandEmojiLayer.New()

	slot0_1.emojiLayer:bind(BaseUI.ON_CLOSE, function ()
		slot0_1.emojiLayer:exit()

		slot0_1.emojiLayer = nil
		slot0_1.loaded = false
	end)
	slot0_1.emojiLayer:setContextData(slot1)

	slot2_1 = nil

	slot2_1 = function()
		slot0_1.emojiLayer.event:disconnect(BaseUI.LOADED, slot2_1)
		slot0_1.emojiLayer:enter()
		slot0_0.super.Init(slot0_1)

		slot0_1.loaded = true
	end

	slot0_1.emojiLayer.event:connect(BaseUI.LOADED, slot2_1)
	slot0_1.emojiLayer:load()
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	if slot0.loaded then
		slot0.emojiLayer:exit()

		slot0.emojiLayer = nil
	end
end

return slot0_0
