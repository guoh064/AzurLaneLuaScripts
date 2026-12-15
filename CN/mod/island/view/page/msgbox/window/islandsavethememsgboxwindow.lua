local slot0_0
slot0_0 = class("IslandSaveThemeMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxForSaveTheme"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.icon = slot0._tf:Find("icon")
	slot0.iconRaw = slot0._tf:Find("icon_raw"):GetComponent(typeof(RawImage))
	slot0.inputTr = slot0._tf:Find("input")
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.inputTr)

		if not slot0 or slot0 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_input_theme_name"))

			return
		end

		if slot0_1.onYes then
			slot0_1.onYes(slot0)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	setInputText(slot0.inputTr, i18n("island_custom_theme_name", slot0.settings.id))

	slot0.settings.content = i18n("island_custom_theme_name_tip")

	slot0_0.super.OnShow(slot0)
	slot0:FlushIcon()
end

slot0_0.FlushIcon = function(slot0)
	slot0:LoadRawTex(slot0.settings.id)
end

slot0_0.LoadRawTex = function(slot0, slot1)
	local slot2
	slot2 = AgoraCalc.BuildScreenShootSavePath(slot1)

	if not PathMgr.FileExists(slot2) then
		return
	end

	slot4 = UnityEngine.Texture2D.New(426, 320)

	Tex2DExtension.LoadImage(slot4, System.IO.File.ReadAllBytes(slot2))

	slot0.iconRaw.texture = slot4

	setActive(slot0.iconRaw, true)
	setActive(slot0.icon, false)
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)

	if not IsNil(slot0.iconRaw.texture) then
		Object.Destroy(slot0.iconRaw.texture)

		slot0.iconRaw.texture = nil
	end
end

return slot0_0
