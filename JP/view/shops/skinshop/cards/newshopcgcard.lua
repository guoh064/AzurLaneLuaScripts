slot0 = class("NewShopCgCard")

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0._tf.anchoredPosition = Vector2(0, 0)
	slot0._content = slot0._tf:Find("frame/content")
	slot0._icon = slot0._tf:Find("frame/content/main/bg/mask/icon"):GetComponent(typeof(Image))
	slot0.tagImg = slot0._tf:Find("frame/content/top/tag_activity"):GetComponent(typeof(Image))
	slot0.isSelected = false
end

slot0.Update = function(slot0_1, slot1_1, slot2)
	local slot3
	if PLATFORM_CODE == PLATFORM_JP then
		-- Nothing
	end

	slot0_1.commodity = slot1_1

	LoadSpriteAsync("cgpaintingshopicon/" .. slot1_1:getCgConfig("prefab"), function (slot0)
		if IsNil(slot0_1._icon) or slot0_1.commodity ~= slot1_1 then
			return
		end

		slot0_1._icon.sprite = slot0
	end)
	slot0_1:UpdateSelected(slot2)

	slot3 = nil

	if slot1_1:getBuyCount() > 0 then
		slot3 = "yigoumai"
	elseif slot1_1:isOwn() then
		slot3 = "yigoumai"
	end

	slot0_1.tagImg.enabled = slot3 and slot3 ~= "" or false

	if slot0_1.tagImg.enabled then
		slot0_1.tagImg.sprite = LoadSprite("ui/SkinShopUI_atlas", "tag_" .. slot3)

		slot0_1.tagImg:SetNativeSize()
	end

	setActive(slot0_1.tagImg.gameObject, slot0_1.tagImg.enabled)
end

slot0.UpdateSelected = function(slot0, slot1)
	if slot0.isSelected ~= slot1 then
		slot0.isSelected = slot1
		slot0._content.localPosition = Vector3(0, slot1 and -7.8 or -61, 0)
	end
end

slot0.Dispose = function(slot0)
	slot0:UpdateSelected(false)

	slot0._go = nil
	slot0._tf = nil
end

return slot0
