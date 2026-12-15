slot0 = class("ChatBubblePublic")

slot0.Ctor = function(slot0, slot1)
	local slot2
	slot0.tf = tf(slot1)
	slot0.richText = findTF(slot0.tf, "text"):GetComponent("RichText")
	slot2 = findTF(slot0.tf, "channel")

	if not IsNil(slot2) then
		slot0.channel = slot2:GetComponent("Image")
	end
end

slot0.update = function(slot0_1, slot1)
	local slot2
	if slot0_1.data == slot1 then
		return
	end

	slot0_1.data = slot1
	slot0_1.richText.supportRichText = true

	ChatProxy.InjectPublic(slot0_1.richText, slot1)

	slot2 = slot0_1.richText

	slot2:AddListener(function (slot0, slot1)
		slot0_1:clickItem(slot0, slot1)
	end)

	if slot0_1.channel then
		slot0_1.channel.sprite = GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot1.type) .. "_1920")

		slot0_1.channel:SetNativeSize()
	end
end

slot0.clickItem = function(slot0, slot1, slot2)
	if slot1 == "clickPlayer" then
		print("click player : ")
	elseif slot1 == "clickShip" then
		print("click ship : ")
	end
end

slot0.dispose = function(slot0)
	slot0.richText:RemoveAllListeners()
end

return slot0
