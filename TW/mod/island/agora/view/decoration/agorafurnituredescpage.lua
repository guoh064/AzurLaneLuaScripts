local slot0_0
slot0_0 = class("AgoraFurnitureDescPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandAgoraFurnitureDescUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.width = slot0._tf.rect.width
	slot0.height = slot0._tf.rect.height
	slot0.prantLeftBound = slot0._tf.parent.rect.width / 2
	slot0.nameTxt = slot0._tf:Find("name"):GetComponent(typeof(Text))
	slot0.themeNameTxt = slot0._tf:Find("theme"):GetComponent(typeof(Text))
	slot0.capacityTxt = slot0._tf:Find("capacity/Text"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("icon"):GetComponent(typeof(Image))
	slot0.cntTxt = slot0._tf:Find("cnt/Text"):GetComponent(typeof(Text))

	setActive(slot0._tf:Find("cnt"), false)
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot3
	slot0_0.super.Show(slot0)

	slot0._tf.position = slot2

	if slot0.prantLeftBound < slot0._tf.localPosition.x + slot0.width then
		slot3 = slot0._tf.localPosition
		slot0._tf.localPosition = Vector3(slot3.x - slot0.width, slot3.y, slot3.z)
	end

	slot0:FlushInfo(slot1)
end

slot0_0.FlushInfo = function(slot0_1, slot1)
	local slot2
	slot2 = slot1:GetFirstItem()
	slot0_1.nameTxt.text = slot2:GetName()
	slot0_1.themeNameTxt.text = i18n("agora_belong_theme", slot1:GetThemeName())
	slot0_1.capacityTxt.text = slot2:GetCost()
	slot0_1.descTxt.text = slot2:GetDesc()
	slot0_1.cntTxt.text = slot1:GetAvailableCnt()

	LoadSpriteAsync("island/IslandFurnitureIcon/" .. slot2:GetIcon(), "", function (slot0)
		if not IsNil(slot0_1.icon) then
			slot0_1.icon.sprite = slot0
		end
	end)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
