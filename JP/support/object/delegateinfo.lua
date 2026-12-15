local slot1_0
pg = pg or {}
slot1_0 = class("DelegateInfo")
pg.DelegateInfo = slot1_0
slot1_0.ClientsInfo = {}

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.ClientsInfo[slot1] = slot0
	slot0.events = {}
end

slot1_0.Add = function(slot0, slot1)
	local slot2
	if slot0 == nil then
		return
	end

	slot2 = slot1_0.ClientsInfo[slot0]

	assert(slot2, "没有初始化委托处理" .. slot0.__cname)

	if slot2 then
		slot2:AddEventOb(slot1)
	end
end

slot1_0.AddEventOb = function(slot0, slot1)
	slot0.events[slot1] = true
end

slot1_0.Dispose = function(slot0)
	local slot1
	slot1 = slot1_0.ClientsInfo[slot0]

	assert(slot1, "没有初始化委托处理" .. slot0.__cname)

	if slot1 then
		slot1:Clear()
	end

	slot1_0.ClientsInfo[slot0] = nil
end

slot1_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0.events) do
		slot4:RemoveAllListeners()
	end

	slot0.events = nil
end
