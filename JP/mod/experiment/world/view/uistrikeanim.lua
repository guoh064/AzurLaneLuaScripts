local slot0_0
slot0_0 = class("UIStrikeAnim", import(".UIAnim"))
slot0_0.Fields = {
	char = "table",
	aniEvent = "userdata",
	painting = "userdata",
	playing = "boolean",
	transform = "userdata",
	prefab = "string",
	onTrigger = "function",
	onStart = "function",
	onEnd = "function",
	skelegraph = "userdata",
	shipVO = "table"
}
slot0_0.EventLoaded = "UIStrikeAnim.EventLoaded"

slot0_0.Setup = function(slot0, slot1, slot2)
	slot0.prefab = slot1
	slot0.shipVO = slot2
end

slot0_0.LoadBack = function(slot0)
	if slot0.transform and slot0.painting and slot0.char then
		slot0:Init()
		slot0:DispatchEvent(slot0_0.EventLoaded)
	end
end

slot0_0.Load = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.prefab
	slot2_1 = PoolMgr.GetInstance()

	slot2_1:GetUI(slot1_1, true, function (slot0)
		if slot1_1 == slot0_1.prefab then
			slot0_1.transform = slot0.transform

			slot0_1:LoadBack()
		else
			slot2_1:ReturnUI(slot1_1, slot0)
		end
	end)
	slot0_1:ReloadShip(slot0_1.shipVO)
end

slot0_0.ReloadShip = function(slot0_1, slot1_1)
	local slot3
	slot0_1.shipVO = slot1_1
	slot0_1.aniEvent = nil
	slot0_1.painting = nil
	slot0_1.char = nil
	slot3 = PoolMgr.GetInstance().GetInstance()

	slot3:GetPainting(slot1_1:getPainting(), true, function (slot0)
		slot0_1.painting = slot0

		ShipExpressionHelper.SetExpression(slot0_1.painting, slot1_1:getPainting())
		slot0_1:LoadBack()
	end)

	slot0_1.char = SpineAnimChar.New()
	slot3 = slot0_1.char

	slot3:SetPaint(slot1_1:getPrefab())

	slot3 = slot0_1.char

	slot3:Load(true, function (slot0)
		slot0_1.char = slot0

		slot0_1.char:SetLocalScale(Vector3.one)
		slot0_1:LoadBack()
	end)
end

slot0_0.UnloadShipVO = function(slot0)
	retPaintingPrefab(slot0.transform:Find("mask/painting"), slot0.shipVO:getPainting())
	slot0.char:Dispose()

	slot0.shipVO = nil
	slot0.painting = nil
	slot0.char = nil
end

slot0_0.Play = function(slot0_1, slot1)
	slot0_1.playing = true

	slot0_1.onStart = function(slot0)
		slot0_1.char:SetAction("attack", 0)

		slot0_1.skelegraph.freeze = true
	end

	slot0_1.onTrigger = function(slot0)
		slot0_1.skelegraph.freeze = false

		slot0_1.char:SetActionCallBack(function (slot0)
			if slot0 == "action" then
				-- Nothing
			elseif slot0 == "finish" then
				slot0_1.skelegraph.freeze = true
			end
		end)
	end

	slot0_1.onEnd = slot1

	slot0_1:Update()
end

slot0_0.Stop = function(slot0)
	slot0.playing = false

	slot0:Update()

	if slot0.skelegraph then
		slot0.skelegraph.freeze = false
	end

	slot0:UnloadShipVO()
end

slot0_0.Init = function(slot0)
	local slot1
	setActive(slot0.transform, false)

	slot1 = slot0.transform:Find("torpedo")
	slot3 = slot0.transform:Find("ship")

	setParent(slot0.painting, slot0.transform:Find("mask/painting"):Find("fitter"), false)
	slot0.char:SetParent(slot3)
	setActive(slot3, false)
	setActive(slot1, false)

	slot0.skelegraph = slot0.char:GetSkeletonGraphic()
	slot0.aniEvent = slot0.transform:GetComponent("DftAniEvent")

	slot0:Update()
end

return slot0_0
