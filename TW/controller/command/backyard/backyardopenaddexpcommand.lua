slot0 = class("BackYardOpenAddExpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2
	slot2 = slot1:getBody()

	if slot2 == 1 then
		getProxy(DormProxy):OnEnterBackyard()
	elseif slot2 == 0 then
		getProxy(DormProxy):OnExitBackyard()
	end
end

return slot0
