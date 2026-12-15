local slot1_0
pg = pg or {}
slot1_0 = class("ViewUtils")
pg.ViewUtils = slot1_0

slot1_0.SetLayer = function(slot0, slot1)
	if IsNil(go(slot0)) then
		return
	end

	go(slot0).layer = slot1

	for slot6 = 0, slot0.childCount - 1 do
		slot1_0.SetLayer(slot0:GetChild(slot6), slot1)
	end
end

slot1_0.SetSortingOrder = function(slot0, slot1)
	local slot3
	slot0 = tf(slot0)

	for slot6, slot7 in ipairs(slot0:GetComponents(typeof(Renderer)):ToTable()) do
		slot7.sortingOrder = slot1
	end

	slot3 = slot0:GetComponent(typeof(Canvas))

	if slot3 then
		slot3.sortingOrder = slot1
	end

	for slot7 = 0, slot0.childCount - 1 do
		slot1_0.SetSortingOrder(slot0:GetChild(slot7), slot1)
	end
end

slot1_0.AddSortingOrder = function(slot0, slot1)
	local slot3
	slot0 = tf(slot0)

	for slot6, slot7 in ipairs(slot0:GetComponents(typeof(Renderer)):ToTable()) do
		slot7.sortingOrder = slot7.sortingOrder + slot1
	end

	slot3 = slot0:GetComponent(typeof(Canvas))

	if slot3 then
		slot3.sortingOrder = slot3.sortingOrder + slot1
	end

	for slot7 = 0, slot0.childCount - 1 do
		slot1_0.AddSortingOrder(slot0:GetChild(slot7), slot1)
	end
end
