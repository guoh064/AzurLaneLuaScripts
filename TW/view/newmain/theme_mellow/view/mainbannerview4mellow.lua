local slot0_0
slot0_0 = class("MainBannerView4Mellow", import("...theme_classic.view.MainBannerView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.scrollSnap = BannerScrollRect4Mellow.New(findTF(slot1, "mask/content"), findTF(slot1, "dots"))
end

slot0_0.LayoutBannerItem = function(slot0, slot1)
	local slot2, slot4, slot5, slot6
	slot2 = slot1.transform
	slot3 = slot2.parent
	slot4 = slot1:GetComponent(typeof(Image))

	if IsNil(slot4) or IsNil(slot4.sprite) then
		return
	end

	slot2.localScale = Vector3.one
	slot2.anchorMin = Vector2(0.5, 0.5)
	slot2.anchorMax = Vector2(0.5, 0.5)
	slot2.anchoredPosition = Vector2.zero

	slot4:SetNativeSize()

	slot5 = slot3.rect
	slot6 = slot2.rect

	if slot5.width <= 0 or slot5.height <= 0 or slot6.width <= 0 or slot6.height <= 0 then
		return
	end

	slot9 = math.max(slot5.width / slot6.width, slot5.height / slot6.height)
	slot2.localScale = Vector3(slot9, slot9, 1)
end

slot0_0.WhenRecycleBanner = function(slot0, slot1)
	slot2 = slot1.transform
	slot2.localScale = Vector3.one
	slot2.anchorMin = Vector2(0.5, 0.5)
	slot2.anchorMax = Vector2(0.5, 0.5)
	slot2.anchoredPosition = Vector2.zero
end

slot0_0.GetDirection = function(slot0)
	return Vector2.zero
end

return slot0_0
