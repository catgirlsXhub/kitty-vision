-- ChainsawCameraPreference: native camera-only accessibility setting for your own Roblox place.
-- Install as a ModuleScript beside the original camera controller.
-- The controller must supply the actual active Masked chainsaw state.
-- Example at the camera-only sensitivity calculation:
-- local cameraMultiplier = preference.Resolve(player, isMaskedChainsawActive, originalCameraMultiplier, allowFreeLook)
-- allowFreeLook must be set by the game developer for the relevant mode.
-- Keep character steering, hit detection, cooldown and server turn limits separate.
-- Do not use this module for a shared camera/character steering multiplier.
local preference = {}
function preference.Resolve(player, isMaskedChainsawActive, originalCameraMultiplier, allowFreeLook)
    if allowFreeLook == true and isMaskedChainsawActive == true
        and player and player:GetAttribute("KittyChainsawFreeLook") == true then
        return 1 -- neutral multiplier; preserve the user's base sensitivity
    end
    return originalCameraMultiplier
end
return preference
