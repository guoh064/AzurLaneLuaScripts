local slot0_0
slot0_0 = class("CryptolaliaResDeleteWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CryptolaliaResDeleteWindowui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.contentTxt = slot0._tf:Find("window/content/Text"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("window/content/cover/icon"):GetComponent(typeof(Image))
	slot0.signature = slot0._tf:Find("window/content/cover/signature"):GetComponent(typeof(Image))
	slot0.name = slot0._tf:Find("window/content/cover/name"):GetComponent(typeof(Text))
	slot0.shipname = slot0._tf:Find("window/content/cover/shipname"):GetComponent(typeof(Text))
	slot0.cancelBtn = slot0._tf:Find("window/button_container/cancel")
	slot0.confirmBtn = slot0._tf:Find("window/button_container/confirm")

	setText(slot0._tf:Find("window/top/title"), i18n("cryptolalia_delete_res_title"))
	setText(slot0.cancelBtn:Find("Text"), i18n("text_cancel"))
	setText(slot0.confirmBtn:Find("Text"), i18n("text_confirm"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot0_0.super.Show(slot0_1)

	slot3 = pg.UIMgr.GetInstance()

	slot3:BlurPanel(slot0_1._tf)

	slot0_1.contentTxt.text = i18n("cryptolalia_delete_res_tip", slot1_1:GetResSize(slot2_1))
	slot0_1.name.text = slot1_1:GetName()
	slot0_1.shipname.text = slot1_1:GetShipName()

	LoadSpriteAtlasAsync("CryptolaliaShip/" .. slot1_1:GetShipGroupId(), "cd", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.icon.sprite = slot0

		slot0_1.icon:SetNativeSize()
	end)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if IsUnityEditor then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_open"))

			return
		end

		slot0_1:Delete(slot1_1, slot2_1)
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Delete = function(slot0, slot1, slot2)
	local slot5, slot6
	if slot1 and slot1:IsPlayableState(slot2) then
		slot3 = slot1:GetCpkName(slot2)
		slot5 = Cryptolalia.BuildSubtitlePath(slot3)
		slot6 = pg.CipherGroupMgr.GetInstance()

		slot6:DelFile({
			Cryptolalia.BuildCpkPath(slot3),
			slot5
		})
		slot0:emit(CryptolaliaScene.ON_DELETE)
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true
end

return slot0_0
