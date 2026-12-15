local slot0_0
TimelineSupport = {}
slot0_0 = TimelineSupport

slot0_0.InitTimeline = function(slot0)
	slot0_0.DynamicBinding(slot0)
	slot0_0.InitHXGroup(slot0)
end

slot0_0.EachDirector = function(slot0, slot1_1)
	slot1_1(slot0)
	eachChild(slot0, function (slot0)
		local slot1
		slot1 = slot0:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))

		if slot1 then
			slot0_0.EachDirector(slot1, slot1_1)
		end
	end)
end

slot0_0.EachTrack = function(slot0, slot1_1)
	table.IpairsCArray(TimelineHelper.GetTimelineTracks(slot0), function (slot0, slot1)
		slot1_1(slot0, slot1)
	end)
end

slot0_0.EachGroupTrack = function(slot0, slot1_1)
	table.IpairsCArray(TimelineHelper.GetGroupTracks(slot0), function (slot0, slot1)
		slot1_1(slot0, slot1)
	end)
end

slot0_0.DynamicBinding = function(slot0)
	local slot1_1
	if TimelineHelper.ApplyManifestBindings(slot0) then
		return
	end

	slot1_1 = _.reduce(pg.dorm3d_timeline_dynamic_binding.all, {}, function (slot0, slot1)
		local slot2
		slot2 = pg.dorm3d_timeline_dynamic_binding[slot1]

		if slot2.track_name then
			slot0[slot2.track_name] = slot2.object_name
		end

		return slot0
	end)

	slot0_0.EachDirector(slot0, function (slot0_2)
		slot0_0.EachTrack(slot0_2, function (slot0, slot1)
			local slot2
			if slot1_1[slot1.name] then
				slot2 = GameObject.Find(slot1_1[slot1.name])

				if slot2 then
					TimelineHelper.SetSceneBinding(slot0_2, slot1, slot2)
				else
					warning(string.format("轨道%s需要绑定的物体%s不存在", slot1.name, slot1_1[slot1.name]))
				end
			end
		end)
	end)
end

slot0_0.InitSubtitle = function(slot0, slot1_1)
	local slot2
	slot2 = GameObject.Find("[subtitle]")

	if slot2 then
		pg.ViewUtils.SetLayer(slot2.transform, Layer.UI)

		slot2:GetComponent(typeof(Canvas)).worldCamera = pg.UIMgr.GetInstance().overlayCameraComp
	end

	BLHXTimeline.SubtitleMixer.func = function(slot0)
		local slot1
		slot1 = tonumber(slot0)

		if not slot1 then
			return slot0
		end

		return HXSet.hxLan(string.gsub(pg.dorm3d_subtitle[slot1].subtitle, "$dorm3d", slot1_1))
	end
end

slot0_0.DisablePlayOnAwake = function(slot0)
	slot0_0.EachDirector(slot0, function (slot0)
		slot0.playOnAwake = false
	end)
end

slot0_0.InitHXGroup = function(slot0)
	slot0_0.EachDirector(slot0, function (slot0)
		local slot1_2
		slot1_2 = false

		slot0_0.EachGroupTrack(slot0, function (slot0, slot1)
			if slot1.name == "HXGroup" and slot1.muted ~= not HXSet.isHx() then
				slot1.muted = not HXSet.isHx()
				slot1_2 = true
			end
		end)

		if slot1_2 then
			slot0:RebuildGraph()
		end
	end)
end
