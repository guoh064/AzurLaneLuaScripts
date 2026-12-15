local slot0_0
slot0_0 = class("IslandThemeMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxForTheme"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.iconRaw = slot0._tf:Find("icon_raw"):GetComponent(typeof(RawImage))
	slot0.icon = slot0._tf:Find("icon"):GetComponent(typeof(Image))
	slot0.delBtn = slot0._tf:Find("delete")

	setText(slot0.delBtn:Find("Text"), i18n("island_btn_label_del"))
	setText(slot0._tf:Find("confirm/Text"), i18n("island_word_place"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.delBtn, function ()
		if slot0_1.settings.onDel then
			slot0_1.settings.onDel()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	slot0.settings.content = slot0.settings.theme.name

	slot0_0.super.OnShow(slot0)
	slot0:FlushIcon()
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)

	if not IsNil(slot0.iconRaw.texture) then
		Object.Destroy(slot0.iconRaw.texture)

		slot0.iconRaw.texture = nil
	end
end

slot0_0.FlushBtn = function(slot0, slot1)
end

slot0_0.FlushIcon = function(slot0)
	local slot1
	slot1 = slot0.settings.theme

	if isa(slot1, AgoraTheme) then
		slot0:LoadRawTex(slot1.id)
	else
		slot0:LoadImage(slot1.id)
	end
end

slot0_0.LoadRawTex = function(slot0, slot1)
	local slot2
	slot2 = AgoraCalc.BuildScreenShootSavePath(slot1)

	if not PathMgr.FileExists(slot2) then
		slot0:LoadImage(0)

		return
	end

	slot4 = UnityEngine.Texture2D.New(426, 320)

	Tex2DExtension.LoadImage(slot4, System.IO.File.ReadAllBytes(slot2))

	slot0.iconRaw.texture = slot4

	setActive(slot0.iconRaw, true)
	setActive(slot0.icon, false)
end

slot0_0.LoadImage = function(slot0_1, slot1)
	LoadSpriteAsync("island/IslandThemeIcon/" .. slot1, "", function (slot0)
		slot0_1.icon.sprite = slot0

		slot0_1.icon:SetNativeSize()
	end)
	setActive(slot0_1.iconRaw, false)
	setActive(slot0_1.icon, true)
end

return slot0_0
