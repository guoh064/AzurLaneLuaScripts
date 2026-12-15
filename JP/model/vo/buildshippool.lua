local slot0_0
slot0_0 = class("BuildShipPool", import(".BaseVO"))
slot0_0.BUILD_POOL_MARK_SPECIAL = "special"
slot0_0.BUILD_POOL_MARK_LIGHT = "light"
slot0_0.BUILD_POOL_MARK_HEAVY = "heavy"
slot0_0.BUILD_POOL_MARK_NEW = "new"

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot0.id

	assert(slot1.mark)

	slot0.mark = slot1.mark
end

slot0_0.bindConfigTable = function(slot0)
	return pg.ship_data_create_material
end

slot0_0.GetPoolId = function(slot0)
	return slot0.configId
end

slot0_0.GetSortCode = function(slot0)
	if slot0.mark == slot0_0.BUILD_POOL_MARK_SPECIAL then
		return 4
	elseif slot0.mark == slot0_0.BUILD_POOL_MARK_LIGHT then
		return 2
	elseif slot0.mark == slot0_0.BUILD_POOL_MARK_HEAVY then
		return 3
	elseif slot0.mark == slot0_0.BUILD_POOL_MARK_NEW then
		return 1
	else
		return 5
	end
end

slot0_0.IsActivity = function(slot0)
	return false
end

slot0_0.GetMark = function(slot0)
	return slot0.mark
end

return slot0_0
