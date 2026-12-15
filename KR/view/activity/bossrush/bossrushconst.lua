slot0 = class("BossRushConst")

slot0.GetPassedLayer = function(slot0_1)
	return switch(slot0_1, {
		[ActivityConst.ALVIT_BOSS_RUSH_ID] = function ()
			return BossRushAlvitPassedLayer
		end,
		[ActivityConst.ZENGKEHAIJUNSHANGJIANG_BOSS_RUSH_ID] = function ()
			return BossRushSardiniaPassedLayer
		end,
		[ActivityConst.ESCAPE_BOSS_RUSH_ID] = function ()
			return BossRushEscapeManorPassedLayer
		end,
		[ActivityConst.VERITASACADEMY_BOSS_RUSH_ACT_ID] = function ()
			return BossRushVeritasAcademyPassedLayer
		end
	}, function ()
		local slot0
		slot0 = checkExist(pg.activity_template[slot0_1], {
			"config_client"
		}, {
			"passed"
		})

		return slot0 and _G[slot0] or BossRushPassedCombatLoadLayer
	end)
end

slot0.GetEXBattleResultLayer = function(slot0_1)
	return switch(slot0_1, {
		[ActivityConst.ALVIT_BOSS_RUSH_ID] = function ()
			return BossRushAlvitEXBattleResultLayer
		end,
		[ActivityConst.ZENGKEHAIJUNSHANGJIANG_BOSS_RUSH_ID] = function ()
			return BossRushVerZenkerEXBattleResultLayer
		end,
		[ActivityConst.ESCAPE_BOSS_RUSH_ID] = function ()
			return BossRushEscapeManorBattleResultLayer
		end,
		[ActivityConst.VERITASACADEMY_BOSS_RUSH_ACT_ID] = function ()
			return BossRushVeritasAcademyBattleResultLayer
		end
	}, function ()
		local slot0
		slot0 = checkExist(pg.activity_template[slot0_1], {
			"config_client"
		}, {
			"result"
		})

		return slot0 and _G[slot0] or BossRushEXBattleResultLayer
	end)
end

return slot0
