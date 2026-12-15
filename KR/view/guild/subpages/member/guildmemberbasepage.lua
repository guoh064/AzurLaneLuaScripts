local slot0_0
slot0_0 = class("GuildMemberBasePage", import("....base.BaseSubView"))

slot0_0.SetCallBack = function(slot0, slot1, slot2)
	slot0.onShowCallBack = slot1
	slot0.onHideCallBack = slot2
end

slot0_0.OnLoaded = function(slot0)
	slot0.buttonContainer = slot0._tf:Find("frame/opera")
	slot2 = pg.UIMgr.GetInstance().OverlayMain.transform:InverseTransformPoint(slot0.buttonContainer.position)
	slot0.buttonPos = Vector3(slot2.x, slot2.y, 0)
end

slot0_0.Show = function(slot0, slot1, slot2, slot3, slot4)
	if slot4 then
		slot4()
	end

	slot0.guildVO = slot1
	slot0.playerVO = slot2
	slot0.memberVO = slot3

	if not slot0:ShouldShow() then
		return
	end

	slot0:OnShow()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
	slot0._tf:SetAsLastSibling()
	slot0.onShowCallBack(slot0.buttonPos)
end

slot0_0.Hide = function(slot0)
	local slot1
	if slot0:isShowing() then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end

	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end

	slot0_0.super.Hide(slot0)
	slot0.onHideCallBack()
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

slot0_0.ShouldShow = function(slot0)
	return true
end

slot0_0.OnShow = function(slot0)
end

return slot0_0
