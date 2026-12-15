local slot1_0, slot2_0
slot1_0 = {
	{
		"S",
		"N"
	},
	{
		"E",
		"W"
	}
}
slot2_0 = math.sin(math.pi / 8)

return {
	ALL_GAME_TIME = 120,
	GRASS_CHAGNE_RATE = 0.2,
	TIME_INTERVAL = 0.016666666666666666,
	MIN_MAP_SIZE = {
		20,
		20
	},
	SOIL_RANDOM_CONFIG = {
		spacer_rate = 0.25,
		size_rate = {
			0.5,
			0.7
		},
		cancel_rate = {
			0.2,
			0.3
		}
	},
	SOIL_SPRITES_DIC = {
		[55.0] = "Soil_4",
		[126.0] = "Soil_2",
		[236.0] = "Soil_3",
		[205.0] = "Soil_6",
		[238.0] = "Soil_2",
		[204.0] = "Soil_3",
		[239.0] = "Soil_11",
		[217.0] = "Soil_9",
		[119.0] = "Soil_4",
		[102.0] = "Soil_1",
		[237.0] = "Soil_6",
		[191.0] = "Soil_12",
		[118.0] = "Soil_1",
		[51.0] = "Soil_7",
		[137.0] = "Soil_9",
		[153.0] = "Soil_9",
		[251.0] = "Soil_8",
		[219.0] = "Soil_8",
		[187.0] = "Soil_8",
		[155.0] = "Soil_8",
		[38.0] = "Soil_1",
		[255.0] = "Soil_5",
		[223.0] = "Soil_13",
		[254.0] = "Soil_2",
		[54.0] = "Soil_1",
		[253.0] = "Soil_6",
		[221.0] = "Soil_6",
		[127.0] = "Soil_10",
		[110.0] = "Soil_2",
		[76.0] = "Soil_3",
		[179.0] = "Soil_7",
		[147.0] = "Soil_7",
		[108.0] = "Soil_3",
		[247.0] = "Soil_4",
		[19.0] = "Soil_7",
		[183.0] = "Soil_4",
		[201.0] = "Soil_9"
	},
	ENEMY_TYPE_LIST = {
		"Scavenger",
		"Chaser",
		"Smasher",
		"Conductor",
		"Navigator",
		"BOSS_Scavenger",
		"BOSS_Conductor",
		"BOSS_Chaser",
		"BOSS_Navigator",
		"BOSS_Smasher"
	},
	FREE_MAP_BOSS_LIMIT = {
		2,
		2,
		3,
		3,
		3,
		4,
		4
	},
	CreateInfo = function (slot0)
		local slot1_1
		slot1_1 = {}

		switch(slot0, {
			Item = function ()
				slot1_1.targetClass = TargetItem
				slot1_1.path = "object/Item"
				slot1_1.parent = "object"
			end,
			Bomb = function ()
				slot1_1.targetClass = ObjectBomb
				slot1_1.path = "object/Bomb"
				slot1_1.parent = "object"
			end,
			Bush = function ()
				slot1_1.targetClass = ObjectBush
				slot1_1.path = "object/Bush"
				slot1_1.parent = "object"
			end,
			Box = function ()
				slot1_1.targetClass = ObjectBreakable
				slot1_1.path = "object/Box"
				slot1_1.parent = "object"
			end,
			Grass = function ()
				slot1_1.targetClass = ObjectBreakable
				slot1_1.path = "object/Grass"
				slot1_1.parent = "object"
			end,
			Taru = function ()
				slot1_1.targetClass = ObjectBreakable
				slot1_1.path = "object/Taru"
				slot1_1.parent = "object"
			end,
			Rock_A = function ()
				slot1_1.targetClass = TargetObject
				slot1_1.path = "object/Rock_A"
				slot1_1.parent = "object"
			end,
			Rock_B = function ()
				slot1_1.targetClass = ObjectRockB
				slot1_1.path = "object/Rock_B"
				slot1_1.parent = "object"
			end,
			Tree_L = function ()
				slot1_1.targetClass = TargetObject
				slot1_1.path = "object/Tree_L"
				slot1_1.parent = "object"
			end,
			Tree_S = function ()
				slot1_1.targetClass = TargetObject
				slot1_1.path = "object/Tree_S"
				slot1_1.parent = "object"
			end,
			Treasure_N = function ()
				slot1_1.targetClass = ObjectTreasureN
				slot1_1.path = "object/Treasure_N"
				slot1_1.parent = "object"
			end,
			Treasure_R = function ()
				slot1_1.targetClass = ObjectTreasureR
				slot1_1.path = "object/Treasure_R"
				slot1_1.parent = "object"
			end,
			Fire = function ()
				slot1_1.targetClass = EffectFire
				slot1_1.path = "effect/Fire"
				slot1_1.parent = "effect"
				slot1_1.order = "low"
			end,
			Impack = function ()
				slot1_1.targetClass = EffectImpack
				slot1_1.path = "effect/Impack"
				slot1_1.parent = "effect"
			end,
			Bullet = function ()
				slot1_1.targetClass = EffectBullet
				slot1_1.path = "effect/Bullet"
				slot1_1.parent = "effect"
			end,
			Laser = function ()
				slot1_1.targetClass = EffectLaser
				slot1_1.path = "effect/Laser"
				slot1_1.parent = "effect"
			end,
			Ryza = function ()
				slot1_1.targetClass = MoveRyza
				slot1_1.path = "character/Ryza"
				slot1_1.parent = "character"
			end,
			Scavenger = function ()
				slot1_1.targetClass = EnemyScavenger
				slot1_1.path = "character/Scavenger"
				slot1_1.parent = "character"
			end,
			BOSS_Scavenger = function ()
				slot1_1.targetClass = EnemyBossScavenger
				slot1_1.path = "character/BOSS_Scavenger"
				slot1_1.parent = "character"
			end,
			Chaser = function ()
				slot1_1.targetClass = EnemyChaser
				slot1_1.path = "character/Chaser"
				slot1_1.parent = "character"
			end,
			BOSS_Chaser = function ()
				slot1_1.targetClass = EnemyBossChaser
				slot1_1.path = "character/BOSS_Chaser"
				slot1_1.parent = "character"
			end,
			Smasher = function ()
				slot1_1.targetClass = EnemySmasher
				slot1_1.path = "character/Smasher"
				slot1_1.parent = "character"
			end,
			BOSS_Smasher = function ()
				slot1_1.targetClass = EnemyBossSmasher
				slot1_1.path = "character/BOSS_Smasher"
				slot1_1.parent = "character"
			end,
			Conductor = function ()
				slot1_1.targetClass = EnemyConductor
				slot1_1.path = "character/Conductor"
				slot1_1.parent = "character"
			end,
			BOSS_Conductor = function ()
				slot1_1.targetClass = EnemyBossConductor
				slot1_1.path = "character/BOSS_Conductor"
				slot1_1.parent = "character"
			end,
			Navigator = function ()
				slot1_1.targetClass = EnemyNavigator
				slot1_1.path = "character/Navigator"
				slot1_1.parent = "character"
			end,
			BOSS_Navigator = function ()
				slot1_1.targetClass = EnemyBossNavigator
				slot1_1.path = "character/BOSS_Navigator"
				slot1_1.parent = "character"
			end
		})

		return slot1_1.targetClass, slot1_1.path, slot1_1.parent
	end,
	GetEightDirMark = function (slot0)
		local slot1, slot6
		slot1 = {}

		for slot5, slot6 in ipairs({
			slot0.y,
			slot0.x
		}) do
			if slot6 * slot6 < slot2_0 * slot2_0 then
				slot6 = 0
			end

			if slot6 > 0 then
				slot1[slot5] = slot1_0[slot5][1]
			elseif slot6 < 0 then
				slot1[slot5] = slot1_0[slot5][2]
			else
				slot1[slot5] = ""
			end
		end

		return slot1[1] .. slot1[2]
	end,
	GetFourDirMark = function (slot0)
		local slot1, slot2
		slot1 = {}
		slot2 = slot0.y * slot0.y < slot0.x * slot0.x and {
			0,
			slot0.x
		}
		slot2 = slot2 or {
			slot0.y,
			0
		}

		for slot6, slot7 in ipairs(slot2) do
			if slot7 > 0 then
				slot1[slot6] = slot1_0[slot6][1]
			elseif slot7 < 0 then
				slot1[slot6] = slot1_0[slot6][2]
			else
				slot1[slot6] = ""
			end
		end

		return slot1[1] .. slot1[2]
	end,
	GetDestroyPoint = function (slot0)
		local slot1_1
		slot1_1 = 0

		if slot0.class == TargetItem then
			switch(slot0.type, {
				bomb = function ()
					slot1_1 = 50
				end,
				power = function ()
					slot1_1 = 50
				end,
				speed = function ()
					slot1_1 = 50
				end,
				hp1 = function ()
					slot1_1 = 100
				end,
				hp2 = function ()
					slot1_1 = 200
				end,
				spirit = function ()
					slot1_1 = 300
				end
			})
		elseif isa(slot0, TargetObject) then
			switch(slot0.class, {
				[ObjectBreakable] = function ()
					slot1_1 = 20
				end,
				[ObjectRockB] = function ()
					slot1_1 = 50
				end,
				[ObjectTreasureN] = function ()
					slot1_1 = 200
				end,
				[ObjectTreasureR] = function ()
					slot1_1 = 500
				end
			})
		elseif isa(slot0, MoveEnemy) then
			switch(slot0.class, {
				[EnemyScavenger] = function ()
					slot1_1 = 100
				end,
				[EnemyBossScavenger] = function ()
					slot1_1 = 300
				end,
				[EnemyChaser] = function ()
					slot1_1 = 100
				end,
				[EnemyBossChaser] = function ()
					slot1_1 = 500
				end,
				[EnemyNavigator] = function ()
					slot1_1 = 150
				end,
				[EnemyBossNavigator] = function ()
					slot1_1 = 600
				end,
				[EnemySmasher] = function ()
					slot1_1 = 150
				end,
				[EnemyBossSmasher] = function ()
					slot1_1 = 500
				end,
				[EnemyConductor] = function ()
					slot1_1 = 200
				end,
				[EnemyBossConductor] = function ()
					slot1_1 = 600
				end
			})
		end

		return slot1_1
	end,
	GetPassGamePoint = function (slot0)
		return math.floor(10000 / math.log(slot0))
	end,
	ReSetDir = function (slot0)
		local slot3, slot4
		if slot0.x ~= 0 and slot0.y ~= 0 then
			slot1 = math.sign(slot0.x)
			slot2 = math.sign(slot0.y)
			slot3 = math.abs(slot0.x)
			slot4 = math.abs(slot0.y)

			if slot4 < slot3 then
				slot0.x = math.ceil(slot3) * slot1
				slot0.y = 0
			else
				slot0.x = 0
				slot0.y = math.ceil(slot4) * slot2
			end
		end

		return slot0
	end
}
