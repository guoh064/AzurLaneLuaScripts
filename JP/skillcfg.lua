local slot0_0
slot0_0 = {}
pg.skillCfg = setmetatable({}, {
	__index = function (slot0_1, slot1_1)
		local slot2
		if slot0_0[slot1_1] then
			return nil
		else
			slot0_0[slot1_1] = true
			slot2 = {
				"GameCfg.skill." .. slot1_1
			}

			if LUA_CONFIG_EXTRA then
				table.insert(slot2, "GameCfg.battle_lua.skill_extra." .. slot1_1)
			end

			for slot6, slot7_1 in ipairs(slot2) do
				if pcall(function ()
					slot0_1[slot1_1] = require(slot7_1)
				end) then
					return slot0_1[slot1_1]
				end
			end

			if IsUnityEditor then
				warning("找不到技能配置: " .. "GameCfg.skill." .. slot1_1)
			end

			return nil
		end
	end
})

ys.Battle.BattleDataFunction.ConvertSkillTemplate()
