local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("LevelStageAtelierMaterialToast", import("view.base.BaseSubPanel"))

slot0.getUIName = function(slot0)
	return "LevelStageAtelierMaterialToast"
end

slot0.OnInit = function(slot0)
end

slot0.OnLoaded = function(slot0)
end

slot1_0 = 26
slot2_0 = 47
slot3_0 = 196

slot0.Play = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot6, slot7, slot9
	slot2 = slot0_1.contextData.settings

	setText(slot0_1._tf:Find("Title"), slot2.title)

	slot3 = slot0_1._tf:Find("Desc")
	slot5 = WorldMediaCollectionFileDetailLayer.getTextPreferredHeight(GetComponent(slot3, typeof(Text)), slot3.rect.width, slot2.desc)
	slot6 = 2

	while slot5 > slot1_0 + slot2_0 * (slot6 - 1) do
		slot6 = slot6 + 1
	end

	CustomIndexLayer.Clone2Full(slot0_1._tf:Find("Lines"), slot6 + 1)
	setSizeDelta(slot0_1._tf, {
		x = slot0_1._tf.sizeDelta.x,
		y = slot3_0 + math.max(slot6 - 2, 0) * slot2_0
	})
	setText(slot3, slot2.desc)

	if slot2.icon then
		slot7 = slot2.iconScale
		slot7 = slot7 or 1

		LoadImageSpriteAtlasAsync("ui/ryzaicon_atlas", slot2.icon, slot0_1._tf:Find("Image"))

		slot9 = slot0_1._tf:Find("Image")

		setLocalScale(slot9, {
			x = slot7,
			y = slot7
		})
	end

	if slot2.voice then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2.voice)
	end

	slot7 = slot0_1._go.transform

	slot7:SetParent(pg.UIMgr.GetInstance().OverlayToast, false)

	slot7 = GetComponent(slot0_1._tf, typeof(DftAniEvent))

	slot7:SetEndEvent(function ()
		slot0_1:Destroy()
		existCall(slot1_1)
	end)
end

slot0.OnDestroy = function(slot0)
	LeanTween.cancel(slot0._go)
end

return slot0
