slot0 = class("NewSystemSubmarineRunResultGradePage", import("..dodgem.NewDodgemResultGradePage"))

slot0.GetFlagShip = function(slot0)
	return Ship.New({
		id = 9999,
		configId = 900180,
		skin_id = 900180
	})
end

slot0.RegisterEvent = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_1:LoadPainitingContainer(slot0)
		end,
		function (slot0)
			slot0_1:MovePainting(slot0)
		end
	}, function ()
		onButton(slot0_1, slot0_1._tf, function ()
			slot1_1()
		end, SFX_PANEL)
	end)
end

slot0.GetGetObjectives = function(slot0)
	return {}
end

return slot0
