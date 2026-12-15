slot0 = class("LoadBundleRequesetPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	if slot0_1.stopped then
		return
	end

	seriesAsync({
		function (slot0_2)
			local slot1_2
			slot1_2 = pg.UIMgr.GetInstance()

			slot1_2:LoadingOn()

			slot1_2 = slot0_1.path

			xpcall(function ()
				AssetBundleHelper.StoreAssetBundle(slot1_2, true, true, function (slot0)
					pg.UIMgr.GetInstance():LoadingOff()

					if slot0_1.stopped then
						AssetBundleHelper.UnstoreAssetBundle(slot1_2)

						return
					end

					slot0_2(slot0)
				end)
			end, function (...)
				errorMsg(debug.traceback(...))
				pg.UIMgr.GetInstance():LoadingOff()
			end)
		end,
		function (slot0, slot1)
			existCall(slot0_1.onLoaded, slot1)
		end
	})

	return slot0_1
end

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.path = slot1
	slot0.onLoaded = slot2
end

return slot0
