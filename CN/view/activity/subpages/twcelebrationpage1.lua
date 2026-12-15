slot0 = class("TWCelebrationPage1", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.shop = slot0.bg:Find("go")
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.shop, function ()
		local slot0, slot1
		if configClinet.shopLinkActID then
			slot0 = getProxy(ActivityProxy):getActivitiesById(configClinet.shopLinkActID)

			if not slot0 then
				slot1 = getProxy(ActivityProxy)
				slot0 = underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
					return not slot0:isEnd()
				end)
			end
		end

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot0.id
		})
	end)
end

return slot0
