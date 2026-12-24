local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleScaleBullet = class("BattleScaleBullet", slot0.Battle.BattleBullet)
slot0.Battle.BattleScaleBullet.__name = "BattleScaleBullet"
slot1_0 = slot0.Battle.BattleScaleBullet

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.TraceLifecycle = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	if not slot2 and slot0._factory then
		slot4 = slot0._factory
		slot5 = slot4
		slot2 = slot4.GetSceneMediator(slot5)
	end

	slot4 = slot0._bulletData

	if slot4 then
		slot6 = slot4
		slot5 = slot4.GetUniqueID(slot6)
	end

	if slot4 then
		slot7 = slot4
		slot6 = slot4.GetTemplate(slot7)
	end

	slot7 = slot2 and slot2._bulletList
	slot8 = slot2 and slot2._dataProxy

	if slot8 then
		slot10 = slot8
		slot9 = slot8.GetBulletList(slot10)
	end

	slot10 = slot7 and slot7[slot5]
	slot11 = slot9 and slot9[slot5]

	originalPrint(string.format("[ScaleBulletTrace] stage=%s frame=%s uid=%s template=%s view=%s data=%s disposed=%s dataDisposed=%s go=%s goNil=%s tf=%s tfNil=%s temp=%s scene=%s sceneView=%s sceneMatch=%s dataEntry=%s dataMatch=%s", slot1, tostring(Time.frameCount), tostring(slot5), tostring(slot6 and slot6.id), tostring(slot0), tostring(slot4), tostring(slot0._disposed), tostring(slot4 and slot4._disposed), tostring(slot0._go), tostring(IsNil(slot0._go)), tostring(slot0._tf), tostring(IsNil(slot0._tf)), tostring(slot0._isTempGO), tostring(slot2), tostring(slot10), tostring(slot10 == slot0), tostring(slot11), tostring(slot4 ~= nil and slot11 == slot4)))

	if slot3 then
		originalPrint(debug.traceback("[ScaleBulletTrace] " .. slot1, 2))
	end
end

slot1_0.AddModel = function(slot0, slot1)
	local slot2
	slot0:TraceLifecycle("model.begin")

	slot2 = slot1_0.super.AddModel(slot0, slot1)

	slot0:TraceLifecycle("model.end")

	return slot2
end

slot1_0.AddTempModel = function(slot0, slot1)
	slot1_0.super.AddTempModel(slot0, slot1)
	slot0:TraceLifecycle("temp.ready")
end

slot1_0.Dispose = function(slot0)
	slot0:TraceLifecycle("dispose.begin", nil, true)
	slot1_0.super.Dispose(slot0)
	slot0:TraceLifecycle("dispose.end")
end

slot1_0.Update = function(slot0, slot1)
	slot1_0.super.Update(slot0, slot1)
	slot0:updateModelScale()
end

slot1_0.updateModelScale = function(slot0)
	if not slot0._scaleTraceInvalidLogged and (slot0._disposed or not slot0._bulletData or IsNil(slot0._go) or IsNil(slot0._tf)) then
		slot0._scaleTraceInvalidLogged = true

		slot0:TraceLifecycle("update.invalid", nil, true)
	end

	slot2 = slot0._tf.localScale
	slot2.x = slot0._bulletData:GetBoxSize().x * 2
	slot0._tf.localScale = slot2
end
