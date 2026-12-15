slot0 = class("MainReceiveBossRushAwardsSequence")

slot0.Execute = function(slot0, slot1)
	seriesAsync({
		function (slot0)
			local slot1_2
			slot1_2 = getProxy(ActivityProxy):GetBossRushActivitity(false)
			slot1_2 = slot1_2 or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB)

			if not slot1_2 or slot1_2:isEnd() or not slot1_2:HasAwards() then
				slot0()

				return
			end

			seriesAsync({
				function (slot0)
					pg.m02:sendNotification(GAME.BOSSRUSH_SETTLE, {
						actId = slot1_2.id,
						callback = slot0
					})
				end,
				function (slot0, slot1)
					local slot2
					slot2 = slot1.awards

					if #slot2 > 0 then
						LoadContextCommand.LoadLayerOnTopContext(Context.New({
							mediator = AwardInfoMediator,
							viewComponent = AwardInfoLayer,
							data = {
								items = slot2,
								removeFunc = slot0
							}
						}))

						return
					end

					slot0()
				end,
				slot0
			})
		end,
		slot1
	})
end

return slot0
