slot0 = class("BackYardDecorationCard")

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0._bg = findTF(slot0._tf, "bg")
	slot0.maskTF = findTF(slot0._tf, "bg/mask")
	slot0.iconImg = findTF(slot0._tf, "bg/icon"):GetComponent(typeof(Image))
	slot0.comfortableTF = findTF(slot0._tf, "bg/comfortable")
	slot0.newTF = findTF(slot0._tf, "bg/new_bg")
	slot0.countTxt = findTF(slot0._tf, "bg/count")
	slot0.mark = findTF(slot0._tf, "bg/mark")
	slot0.animation = slot0._tf:GetComponent(typeof(Animation))
end

slot0.Update = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot7
	slot0_1.furniture = slot1

	LoadSpriteAtlasAsync("furnitureicon/" .. slot1:getConfig("icon"), "", function (slot0)
		if IsNil(slot0_1.iconImg) then
			return
		end

		slot0_1.iconImg.sprite = slot0
	end)
	setText(slot0_1.comfortableTF, shortenString(HXSet.hxLan(slot1:getConfig("name")), 4))

	slot7 = slot1:GetOwnCnt()
	slot0_1.showMask = slot7 <= slot2

	SetActive(slot0_1.maskTF, slot0_1.showMask)
	setText(slot0_1.maskTF:Find("Text"), i18n("courtyard_label_using", slot3))
	slot0_1:UpdateMark(slot4)

	if slot1:getConfig("count") > 1 then
		setText(slot0_1.countTxt, slot2 .. "/" .. slot7)
		SetActive(slot0_1.maskTF, slot2 == slot7)
	else
		setText(slot0_1.countTxt, "")
	end

	SetActive(slot0_1.newTF, slot1.newFlag)
end

slot0.PlayEnterAnimation = function(slot0)
	slot0.animation:Play("anim_backyard_furniture_itemin")
end

slot0.UpdateMark = function(slot0, slot1)
	if not slot0.furniture then
		setActive(slot0.mark, false)

		return
	end

	setActive(slot0.mark, slot1 and slot1 == slot0.furniture.id)
end

slot0.Flush = function(slot0, slot1, slot2, slot3)
	if slot1.id == slot0.furniture.id then
		slot0:Update(slot1, slot2, slot3)
	else
		slot0:Update(slot0.furniture, slot2, slot3)
	end
end

slot0.HasMask = function(slot0)
	return slot0.showMask
end

slot0.Dispose = function(slot0)
end

return slot0
