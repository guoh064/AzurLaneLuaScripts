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
	requestPainting = "table",
	skelegraph = "userdata",
	requestLoad = "table",
	shipVO = "table"
}
slot0_0.EventLoaded = "UIStrikeAnim.EventLoaded"

slot0_0.Setup = function(slot0, slot1, slot2)
	slot0.prefab = slot1
	slot0.shipVO = slot2
end

slot0_0.LoadBack = function(slot0)
	if slot0.transform and slot0.painting and slot0.char and slot0.char:isComplete() then
		slot0:Init()
		slot0:DispatchEvent(slot0_0.EventLoaded)
	end
end

slot0_0.Load = function(slot0_1)
	if slot0_1.requestLoad then
		slot0_1:GetLoader():CancelRequest(slot0_1.requestLoad)

		slot0_1.requestLoad = nil
	end

	slot0_1.requestLoad = slot0_1:GetLoader():GetPrefab("ui/" .. slot0_1.prefab, "", true, function (slot0)
		slot0_1.transform = slot0.transform

		slot0_1:LoadBack()
	end)

	slot0_1:ReloadShip(slot0_1.shipVO)
end

slot0_0.ReloadShip = function(slot0_1, slot1_1)
	local slot2
	slot0_1.shipVO = slot1_1
	slot0_1.aniEvent = nil
	slot0_1.painting = nil
	slot0_1.char = nil

	assert(not slot0_1.requestPainting)

	slot2 = slot0_1:GetLoader()
	slot0_1.requestPainting = slot2:GetPainting(slot1_1:getPainting(), true, function (slot0)
		slot0_1.painting = slot0

		ShipExpressionHelper.SetExpression(slot0_1.painting, slot1_1:getPainting())
		slot0_1:LoadBack()
	end)
	slot0_1.char = SpineAnimChar.New()
	slot2 = slot0_1.char

	slot2:SetPaint(slot1_1:getPrefab())

	slot2 = slot0_1.char

	slot2:Load(true, function (slot0)
		slot0_1.char = slot0

		slot0_1.char:SetLocalScale(Vector3.one)
		slot0_1:LoadBack()
	end)
end

slot0_0.UnloadShipVO = function(slot0)
	slot1 = slot0.shipVO

	if slot0.requestPainting then
		slot0:GetLoader():CancelRequest(slot0.requestPainting)

		slot0.requestPainting = nil
	end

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
