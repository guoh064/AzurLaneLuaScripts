slot0 = class("GetSpineRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	local slot2
	if slot0_1.stopped then
		return
	end

	slot0_1.spineChar = SpineAnimChar.New()
	slot2 = slot0_1.spineChar

	slot2:SetPaint(slot0_1.name)

	slot2 = slot0_1.spineChar

	slot2:Load(true, function (slot0)
		if slot0_1.stopped then
			slot0:Dispose()

			return
		end

		if slot0_1.onLoaded then
			slot0_1.onLoaded(slot0)
		end
	end)

	return slot0_1
end

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.name = slot1
	slot0.path = "Spine"
	slot0.onLoaded = slot2
end

return slot0
