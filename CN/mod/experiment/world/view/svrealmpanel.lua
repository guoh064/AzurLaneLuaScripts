slot0 = class("SVRealmPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "SVRealmPanel"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot2 = slot1:Find("panel")
	slot0_1.btnBLHX = slot2:Find("blhx")
	slot0_1.btnCSZZ = slot2:Find("cszz")

	setActive(slot0_1.btnBLHX, true)
	setActive(slot0_1.btnCSZZ, true)
	onButton(slot0_1, slot0_1.btnBLHX, function ()
		local slot0
		slot0 = slot0_1

		slot0:PlayAnim(slot0_1.btnBLHX, function ()
			slot0_1:Hide()
			slot0_1.onConfirm(1)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnCSZZ, function ()
		local slot0
		slot0 = slot0_1

		slot0:PlayAnim(slot0_1.btnCSZZ, function ()
			slot0_1:Hide()
			slot0_1.onConfirm(2)
		end)
	end)
end

slot0.OnDestroy = function(slot0)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.Setup = function(slot0, slot1)
	slot0.onConfirm = slot1
end

slot0.PlayAnim = function(slot0, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot1:Find("bg")

	setActive(slot3_1, true)

	slot4 = LeanTween.value(go(slot3_1), 1, 1.2, 0.2)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		slot3_1.localScale = Vector3(slot0, slot0, 1)
	end))

	slot4:setOnComplete(System.Action(function ()
		setActive(slot3_1, false)

		slot3_1.localScale = Vector3(1, 1, 1)

		slot2_1()
	end))
	LeanTween.value(go(slot3_1), 1, 0.7, 0.2)
end

return slot0
