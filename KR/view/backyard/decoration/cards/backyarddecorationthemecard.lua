local slot0_0
slot0_0 = class("BackYardDecorationThemeCard", import(".BackYardDecorationCard"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.add = findTF(slot0._tf, "bg/Add")
	slot0.rawIcon = findTF(slot0._tf, "bg/icon_raw"):GetComponent(typeof(RawImage))

	setActive(slot0.rawIcon.gameObject, false)
	setActive(slot0.newTF, false)

	slot0.iconTr = findTF(slot0._tf, "bg/icon")
	slot0.pos = findTF(slot0._tf, "bg/pos")
	slot0.posTxt = slot0.pos:Find("new"):GetComponent(typeof(Text))
end

slot0_0.RemoveSizeTag = function(slot0, slot1)
	return string.gsub(string.gsub(slot1, "</size>", ""), "<size=%d+>", "")
end

slot0_0.Update = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6
	slot0_1.themeVO = slot1
	slot3 = slot1.id == ""

	SetActive(slot0_1.add, slot3)
	setActive(slot0_1.iconTr, not slot3)

	if not slot3 then
		slot4 = slot1:IsSystem()

		setActive(slot0_1.iconImg.gameObject, slot4)
		setActive(slot0_1.rawIcon.gameObject, false)

		if not slot4 then
			if BackYardThemeTempalteUtil.FileExists(slot1:GetTextureIconName()) or slot1:IsPushed() then
				BackYardThemeTempalteUtil.GetTexture(slot1:GetTextureIconName(), slot1:GetIconMd5(), function (slot0)
					if not IsNil(slot0_1.rawIcon) and slot0 then
						setActive(slot0_1.rawIcon.gameObject, true)

						slot0_1.rawIcon.texture = slot0
					end
				end)
			else
				setActive(slot0_1.iconImg.gameObject, true)
				LoadSpriteAtlasAsync("furnitureicon/" .. slot1:getIcon(), "", function (slot0)
					slot0_1.iconImg.sprite = slot0
				end)
			end

			slot6 = slot1.pos

			if slot1.pos <= 9 then
				slot6 = "0" .. slot1.pos
			end

			slot0_1.posTxt.text = slot6
		else
			LoadSpriteAsync("furnitureicon/" .. slot1:getIcon(), function (slot0)
				slot0_1.iconImg.sprite = slot0
			end)
		end

		setActive(slot0_1.pos, not slot4)
		setText(slot0_1.comfortableTF, shortenString(slot0_1:RemoveSizeTag(slot1:getName()), 4))
		SetActive(slot0_1.newTF, false)
		slot0_1:UpdateState(slot2)
	else
		setActive(slot0_1.pos, false)
		setText(slot0_1.comfortableTF, "")
	end
end

slot0_0.UpdateState = function(slot0, slot1)
	if slot0.themeVO.id ~= "" then
		SetActive(slot0.maskTF, slot1)

		slot0.showMask = slot1
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	if not IsNil(slot0.rawIcon.texture) then
		Object.Destroy(slot0.rawIcon.texture)

		slot0.rawIcon.texture = nil
	end
end

return slot0_0
