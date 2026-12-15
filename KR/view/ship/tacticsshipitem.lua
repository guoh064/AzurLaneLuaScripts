local slot0_0
slot0_0 = class("TacticsShipItem", import(".DockyardShipItem"))

slot0_0.Ctor = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot6
	slot0_1.isLoaded = false

	if IsNil(slot2) then
		local slot5_1
		slot5_1 = function(slot0)
			slot0.name = "ShipCardTpl"

			setParent(slot0, slot1_1)

			slot0.transform.localScale = Vector3(1.28, 1.28, 1)
			slot0.transform.localPosition = Vector3(0, 251, 0)

			slot0_0.super.Ctor(slot0_1, slot0, slot3_1, slot4_1)

			slot0_1.isLoaded = true

			if slot0_1.cacheShipVO then
				slot0_1:update(slot0_1.cacheShipVO)
			end
		end

		slot6 = ResourceMgr.Inst

		slot6:getAssetAsync("template/shipcardtpl", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			slot5_1(Instantiate(slot0))
		end), true, true)

		return
	end

	slot0_0.super.Ctor(slot0_1, slot2, slot3_1, slot4_1)

	slot0_1.isLoaded = true
end

slot0_0.update = function(slot0, slot1)
	if not slot0.isLoaded then
		slot0.cacheShipVO = slot1
	else
		slot0_0.super.update(slot0, slot1)
	end
end

slot0_0.UpdateExpBuff = function(slot0)
end

return slot0_0
