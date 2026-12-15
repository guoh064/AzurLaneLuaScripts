local slot0_0
slot0_0 = class("AuctionGameEntrancePaintingPanel", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	slot0_1.paintingDefaultAngle = slot0_1.uiPaintingTf.localEulerAngles

	slot0_1:SwitchDisplayPanel(true)

	slot0_1.paintingEventCom = GetComponent(slot0_1._tf, typeof(DftAniEvent))

	onButton(slot0_1, slot0_1.uiDisplayBtn, function ()
		seriesAsync({
			function (slot0)
				slot0_1:SwitchDisplayPanel(true)
				slot0_1.paintingEventCom:SetEndEvent(slot0)
				quickPlayAnimation(slot0_1._tf, "Anim_AuctionGameEntranceUI_leftPanel_in")
			end
		}, function ()
		end)
	end)
	onButton(slot0_1, slot0_1.uiCollapseBtn, function ()
		seriesAsync({
			function (slot0)
				slot0_1.paintingEventCom:SetEndEvent(slot0)
				quickPlayAnimation(slot0_1._tf, "Anim_AuctionGameEntranceUI_leftPanel_out")
			end
		}, function ()
			slot0_1:SwitchDisplayPanel(false)
		end)
	end)
end

slot0_0.didEnter = function(slot0)
	slot0.shipVO = getProxy(BayProxy):GetShipPhantom(getProxy(PlayerProxy):getRawData():GetShipPhantomMarks()[1])

	slot0:RefreshPainting()
end

slot0_0.RefreshPainting = function(slot0)
	local slot1
	slot1 = slot0:GetLoader()

	slot1:GetPaintingPrefab({
		slot0.uiPaintingTf,
		slot0:GetPaintingName(),
		"biandui",
		[6] = {
			skinID = slot0.shipVO:getSkinId(),
			rotateZ = slot0.paintingDefaultAngle.z
		}
	}, true, nil)
end

slot0_0.SwitchDisplayPanel = function(slot0, slot1)
	setActive(slot0.uiDisplayBtn, not slot1)
	setActive(slot0.uiPaintingPanel, slot1)
end

slot0_0.GetPaintingName = function(slot0)
	return slot0.shipVO:getPainting()
end

slot0_0.willExit = function(slot0)
	slot0:detach()
	slot0.paintingEventCom:SetEndEvent(nil)
	slot0:GetLoader():RemoveInst(slot0.uiPaintingTf)
end

return slot0_0
