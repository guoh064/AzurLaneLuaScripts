local slot0_0
pg = pg or {}
ys = ys or {}
cs = cs or {}

slot0_0 = function(slot0)
	return string.gsub(slot0 or "", "<%[(.-)%]>", function (slot0)
		local slot1
		slot1 = pg.equip_data_code[slot0]

		return slot1 and slot1.text
	end)
end

confNEO = confNEO or {
	__index = function (slot0_1, slot1)
		local slot4, slot5, slot2_1, slot3_1, slot6_1, slot7_1
		slot2_1 = rawget(slot0_1, "__name")
		slot3_1 = nil
		slot4 = rawget(slot0_1, "__sub__") or {
			slot2_1
		}
		slot5 = rawget(slot0_1, "__stream__")

		for slot9, slot10 in ipairs(slot4) do
			if slot5 and cs[slot10][slot1] and not pg.base[slot10][slot1] then
				LuaHelper.SetConfVal(slot10, cs[slot10][slot1][1], cs[slot10][slot1][2])
			end

			slot3_1 = pg.base[slot10][slot1]

			if slot3_1 then
				break
			end
		end

		if slot3_1 == nil then
			return nil
		end

		slot6_1 = rawget(slot0_1, "__namecode__")
		slot7_1 = rawget(slot3_1, "base")
		slot7_1 = slot7_1 or nil
		slot0_1[slot1] = setmetatable({}, {
			__index = function (slot0, slot1)
				local slot2
				slot2 = slot3_1[slot1]

				if slot2 == nil and slot7_1 then
					slot2 = slot0_1[slot7_1][slot1]
				end

				if type(slot2) == "string" then
					if slot2_1 == "equip_data_statistics" then
						slot2 = slot0_0(slot2)
					end

					if slot6_1 then
						slot2 = HXSet.hxLan(slot2)
					end
				end

				slot0[slot1] = slot2

				return slot2
			end
		})

		return slot0_1[slot1]
	end
}

require("localConfig")
require("const")
require("config")
setmetatable(pg, {
	__index = function (slot0, slot1)
		local slot2, slot3
		slot2 = "ShareCfg." .. slot1

		if ShareCfg[slot2] then
			require(slot2)
		else
			slot3 = 1

			while ShareCfg[slot2 .. "_" .. slot3] do
				require(slot2 .. "_" .. slot3)

				slot3 = slot3 + 1
			end
		end

		return rawget(pg, slot1)
	end
})

ERROR_MESSAGE = setmetatable({}, {
	__index = function (slot0, slot1)
		if pg.error_message[slot1] then
			return pg.error_message[slot1].desc
		else
			return "none"
		end
	end
})
BVCurIndex = 1
BVLastIndex = 1

require("Framework/Include")
require("Support/Include")
require("classes")
require("Net/Include")
require("Mgr/Include")
require("GameCfg/Include")
require("Mod/Battle/Include")
require("skillCfg")
require("buffCfg")
require("cardCfg")
require("genVertify")
require("buffFXPreloadList")
require("nodecanvas/Include")
