local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleSkillPlaySFX", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillPlaySFX = slot1_0
slot1_0.__name = "BattleSkillPlaySFX"

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._SFXID = slot0._tempData.arg_list.sound_effect
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	slot0:playSound()
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:playSound()
end

slot1_0.playSound = function(slot0)
	slot0_0.Battle.PlayBattleSFX(slot0._SFXID)
end
