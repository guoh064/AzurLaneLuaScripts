local slot0_0
slot0_0 = class("GuildEventBasePage", import("....base.BaseSubView"))

slot0_0.Show = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot0_1:UpdateData(slot1, slot2, slot3)
	slot0_0.super.Show(slot0_1)
	assert(slot0_1._tf)

	slot4 = pg.UIMgr.GetInstance()

	slot4:BlurPanel(slot0_1._tf)
	slot0_1:OnShow()

	slot0_1.inAnim = true

	slot0_1:EnterAnim(function ()
		slot0_1.inAnim = false
	end)
end

slot0_0.SetHideCallBack = function(slot0, slot1)
	slot0.exitCallback = slot1
end

slot0_0.UpdateData = function(slot0, slot1, slot2, slot3)
	slot0.guild = slot1
	slot0.player = slot2
	slot0.extraData = slot3
end

slot0_0.Hide = function(slot0_1, slot1_1)
	local slot2
	slot2 = function()
		slot0_1.inAnim = false

		slot0_0.super.Hide(slot0_1)
		assert(slot0_1._tf)
		assert(slot0_1._parentTf)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)

		if not slot1_1 and slot0_1.exitCallback then
			slot0_1.exitCallback()
		end
	end

	if not slot1_1 then
		slot0_1.inAnim = true

		slot0_1:ExistAnim(slot2)
	else
		slot2()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide(true)
end

slot0_0.emit = function(slot0, ...)
	if slot0.inAnim then
		return
	end

	slot0_0.super.emit(slot0, ...)
end

slot0_0.EnterAnim = function(slot0, slot1)
	slot1()
end

slot0_0.ExistAnim = function(slot0, slot1)
	slot1()
end

slot0_0.OnShow = function(slot0)
end

return slot0_0
