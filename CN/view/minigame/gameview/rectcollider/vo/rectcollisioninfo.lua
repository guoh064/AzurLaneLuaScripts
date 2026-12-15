slot0 = class("RectCollisionInfo")

slot0.Ctor = function(slot0_1, slot1)
	slot0_1.above = false
	slot0_1.below = false
	slot0_1.left = false
	slot0_1.right = false
	slot0_1.fullSliding = false
	slot0_1.climbingSlope = false
	slot0_1.descendingSlope = false
	slot0_1.slidingDownMaxSlope = false
	slot0_1.slopeAngle = 0
	slot0_1.slopeAngleOld = 0
	slot0_1.slopeNormal = Vector3.zero
	slot0_1.horizontalLeftTfs = {}
	slot0_1.horizontalRightTfs = {}
	slot0_1.verticalTopTfs = {}
	slot0_1.verticalBottomTfs = {}
	slot0_1.script = nil
	slot0_1.scriptWeight = nil
	slot0_1.scriptTime = nil
	slot0_1.scriptOverrideAble = nil
	slot0_1.frameRate = 0.016666666666666666
	slot0_1.config = RectCollisionData.New(slot1)
	slot0_1.layerMask = LayerMask.GetMask("Collider", "Character")
	slot0_1.ignoreLayerMask = {
		LayerMask.NameToLayer("Character")
	}
	slot0_1.playerInput = Vector2(0, 0)
	slot0_1.directionalInput = Vector2.zero
	slot0_1._velocity = Vector3.zero
	slot0_1.standingOnPlatform = false
	slot0_1.velocityXSmoothing = 0
	slot0_1.moveAmountOld = 0
	slot0_1.moveAmount = 0
	slot0_1.fallingThroughPlatform = false
	slot0_1.MoveDir = 1
	slot0_1.FaceDir = 1
	slot0_1.LockFaceDir = false
	slot0_1.useJumpTimes = 0
	slot0_1.holdInSlider = false
	slot0_1.lockHorizontalMove = false
	slot0_1.lockVerticalMove = false
	slot0_1.sprint = false
	slot0_1.damaged = false

	slot0_1.wallSliding = function()
		return (slot0_1.left and slot0_1.FaceDir == -1 or slot0_1.right and slot0_1.FaceDir == 1) and not slot0_1.below and slot0_1.fullSliding
	end

	slot0_1.wallSlidingDown = function()
		return slot0_1.wallSliding and slot0_1.moveAmount < 0
	end

	slot0_1.wallDirX = function()
		return slot0_1:getWallDirX()
	end
end

slot0.getVelocity = function(slot0)
	return slot0._velocity
end

slot0.setVelocity = function(slot0, slot1)
	slot0._velocity.x = slot1.x
	slot0._velocity.y = slot1.y
	slot0._velocity.z = slot1.z
end

slot0.changeVelocity = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = slot1 or slot0._velocity.x
	slot0._velocity.x = slot5
	slot5 = slot2 or slot0._velocity.y
	slot0._velocity.y = slot5
	slot0._velocity.z = slot3 or slot0._velocity.z
end

slot0.setPos = function(slot0, slot1)
	slot0._anchoredPosition = slot1
end

slot0.getPos = function(slot0)
	return slot0._anchoredPosition or Vector2.zero
end

slot0.setScript = function(slot0, slot1, slot2, slot3, slot4)
	slot0.script = slot1
	slot0.scriptWeight = slot2
	slot0.scriptTime = slot3
	slot0.scriptOverrideAble = slot4
end

slot0.removeScript = function(slot0)
	if slot0.script then
		slot0.script:active(false)
	end

	slot0.script = nil
	slot0.scriptWeight = nil
	slot0.scriptTime = nil
	slot0.scriptOverrideAble = nil
end

slot0.getWallDirX = function(slot0)
	if slot0.fullSliding then
		if slot0.left then
			return -1
		elseif slot0.right then
			return 1
		end
	end

	return 0
end

slot0.reset = function(slot0)
	slot0.above = false
	slot0.below = false
	slot0.left = false
	slot0.right = false
	slot0.climbingSlope = false
	slot0.descendingSlope = false
	slot0.slidingDownMaxSlope = false
	slot0.lockHorizontalMove = false
	slot0.lockVerticalMove = false
	slot0.fullSliding = false
	slot0.slopeNormal = Vector3.zero
	slot0.slopeAngleOld = slot0.slopeAngle
	slot0.slopeAngle = 0
	slot0.standingOnPlatform = false
	slot0.horizontalLeftTfs = {}
	slot0.horizontalRightTfs = {}
	slot0.verticalTopTfs = {}
	slot0.verticalBottomTfs = {}
end

return slot0
