slot0 = class("PreviewTemplatePage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.btnList = slot0.bg:Find("btn_list")
end

slot0.OnFirstFlush = function(slot0_1)
	slot0_1:initBtn()
	eachChild(slot0_1.btnList, function (slot0)
		slot0_1.btnFuncList[slot0.name](slot0)
	end)
end

slot0.initBtn = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = function(slot0)
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityById(slot0)

		if not slot1 or slot1 and slot1:isEnd() then
			return true
		else
			return false
		end
	end

	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:getConfig("config_client")
	slot0_1.btnFuncList = {
		task = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.taskLinkActID and slot1_1(slot2_1.taskLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
					page = "activity"
				})
			end)
		end,
		shop = function (slot0)
			onButton(slot0_1, slot0, function ()
				local slot0, slot1
				if slot2_1.shopLinkActID then
					slot0 = getProxy(ActivityProxy):getActivityById(slot2_1.shopLinkActID)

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
		end,
		build = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.buildLinkActID and slot1_1(slot2_1.buildLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
					page = BuildShipScene.PAGE_BUILD,
					projectName = BuildShipScene.PROJECTS.ACTIVITY
				})
			end)
		end,
		fight = function (slot0)
			onButton(slot0_1, slot0, function ()
				local slot0
				slot0 = slot2_1.fightLinkActID

				if slot0 and slot1_1(slot0) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				if slot0 then
					slot0_1:emit(ActivityMediator.SKIP_ACTIVITY_MAP, slot0)
				else
					slot0_1:emit(ActivityMediator.BATTLE_OPERA)
				end
			end)
		end,
		lottery = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.lotteryLinkActID and slot1_1(slot2_1.lotteryLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.GO_LOTTERY)
			end)
		end,
		memory = function (slot0)
		end,
		activity = function (slot0)
		end,
		mountain = function (slot0)
		end,
		skinshop = function (slot0)
			onButton(slot0_1, slot0, function ()
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
			end)
		end,
		dorm = function (slot0)
			onButton(slot0_1, slot0, function ()
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.COURTYARD)
			end)
		end
	}
end

return slot0
