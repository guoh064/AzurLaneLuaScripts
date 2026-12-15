slot0 = class("GetPaintingRequestPackage", import(".RequestPackage"))

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0.name = slot1
	slot0.async = slot2
	slot0.onLoaded = slot3
	slot0.prefix = slot4
end

slot0.OnStart = function(slot0, slot1)
	pg.PoolMgr.GetInstance():GetPoolAsset(HXSet.autoHxShiftPath((slot0.prefix or "painting/") .. slot0.name, ""), "", typeof(GameObject), slot0.async, slot1)
end

slot0.OnLoaded = function(slot0)
	local slot1
	slot1 = slot0.target

	slot1:SetActive(true)

	if ShipExpressionHelper.DefaultFaceless(slot0.name) then
		setActive(tf(slot1):Find("face"), true)
	end
end

slot0.OnReturn = function(slot0)
	local slot1, slot2
	slot1 = slot0.target

	setActiveViaLayer(slot1, true)

	slot2 = tf(slot1):Find("face")

	if slot2 then
		setActive(slot2, false)
	end

	slot1:SetActive(false)
	pg.PoolMgr.GetInstance():ReturnPoolAsset(HXSet.autoHxShiftPath((slot0.prefix or "painting/") .. slot0.name, ""), "", slot1)
end

return slot0
