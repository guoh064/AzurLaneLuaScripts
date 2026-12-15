local slot0, slot1, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot0.Battle.BattlePopNum = class("BattlePopNum")
slot0.Battle.BattlePopNum.__name = "BattlePopNum"
slot2_0 = slot0.Battle.BattlePopNum
slot2_0.NUM_INIT_OFFSET = Vector3(0, 1.6, 0)
slot3_0 = Vector3(10000, 10000)
slot4_0 = Vector2(1, 1)

slot2_0.Ctor = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	slot0_1.bundle = slot2.bundle
	slot0_1.pool = slot1_1
	slot3 = Object.Instantiate(slot2.template)
	slot0_1._go = slot3
	slot0_1._tf = slot3.transform

	slot0_1:SetParent(slot2.parentTF)

	slot0_1._animator = slot3:GetComponent(typeof(Animator))
	slot4 = slot0_1._tf:Find("text")

	if slot4 then
		slot0_1.textCom = slot4:GetComponent(typeof(Text))
	end

	slot3:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		slot1_1:Recycle(slot0_1)
	end)

	slot0_1._offsetVector = Vector3.zero
end

slot2_0.SetParent = function(slot0, slot1)
	slot0._tf:SetParent(slot1, false)
end

slot2_0.SetText = function(slot0, slot1)
	slot0.textCom.text = tostring(slot1)
end

slot2_0.SetReferenceCharacter = function(slot0, slot1, slot2)
	local slot3
	slot0._offsetVector.x = slot2.x
	slot3 = slot1:GetReferenceVector(slot0._offsetVector)

	slot3:Add(slot2_0.NUM_INIT_OFFSET)

	slot0._tf.position = slot3
end

slot2_0.Play = function(slot0)
	slot0._animator.enabled = true
end

slot2_0.SetScale = function(slot0, slot1)
	slot0._tf.localScale = Vector2(slot1, slot1)
end

slot2_0.Init = function(slot0)
	slot0._go:SetActive(true)
end

slot2_0.Recycle = function(slot0)
	slot0._animator.enabled = false
	slot0._tf.position = slot3_0
	slot0._tf.localScale = slot4_0
end

slot2_0.Dispose = function(slot0)
	slot0._go:SetActive(false)

	slot0._go = nil
	slot0._tf = nil
end
