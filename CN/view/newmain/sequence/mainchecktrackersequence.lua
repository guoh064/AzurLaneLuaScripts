local slot0, slot1_0
slot0 = class("MainCheckTrackerSequence")
slot1_0 = nil

slot0.Execute = function(slot0, slot1)
	if slot1_0 ~= pg.proxyRegister.loginMark then
		slot1_0 = pg.proxyRegister.loginMark

		PlayerConst.CheckMedalAllCollectionTrack()
		Apartment.CheckAllCollectionTrack()
		EducateConst.CheckAllCollectionTrack()
	end

	slot1()
end

return slot0
