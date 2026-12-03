local ArkInventoryCharacterRules = ArkInventoryRules:NewModule( "ArkInventoryCharacterRules" )

function ArkInventoryCharacterRules:OnEnable( )
	local registered
	registered = ArkInventoryRules.Register( self, "PLAYERNAME", ArkInventoryCharacterRules.PlayerName )
	registered = ArkInventoryRules.Register( self, "CLASS", ArkInventoryCharacterRules.Class )
    registered = ArkInventoryRules.Register( self, "SPEC", ArkInventoryCharacterRules.Spec )
    registered = ArkInventoryRules.Register( self, "ROLE", ArkInventoryCharacterRules.Spec )
end

function ArkInventoryCharacterRules.Class( ... )
	local ac = select( '#', ... )

	if ac == 0 then
		error( string.format( ArkInventory.Localise["RULE_FAILED_ARGUMENT_NONE_SPECIFIED"], "class" ), 0 )
	end

    local playerClass, englishClass = UnitClass("player");

	for ax = 1, ac do
		local arg = select( ax, ... ) 

        if arg == playerClass or arg == englishClass then
            return true
        end
	end

	return false

end

function ArkInventoryCharacterRules.PlayerName( ... )
	local ac = select( '#', ... )

	if ac == 0 then
		error( string.format( ArkInventory.Localise["RULE_FAILED_ARGUMENT_NONE_SPECIFIED"], "playername" ), 0 )
	end

	local playerName = UnitName("player")
	
	for ax = 1, ac do
		local arg = select( ax, ... ) 

        if arg == playerName then
            return true
        end
	end
	
	return false

end

function ArkInventoryCharacterRules.Spec( ... )
	local ac = select( '#', ... )

	if ac == 0 then
		error( string.format( ArkInventory.Localise["RULE_FAILED_ARGUMENT_NONE_SPECIFIED"], "spec" ), 0 )
	end

	local getSpec = C_SpecializationInfo and C_SpecializationInfo.GetSpecialization or GetSpecialization
	local getSpecInfo = C_SpecializationInfo and C_SpecializationInfo.GetSpecializationInfo or GetSpecializationInfo

	if not getSpec or not getSpecInfo then
		return false
	end

	local currentSpec = getSpec()
	if not currentSpec then
		return false
	end

	local id, name, _, _, role = getSpecInfo(currentSpec)
	if not id then
		return false
	end

	local specId = tostring(id)
	local specName = name and string.lower(name) or nil
	local rawRole = (type(role) == "string" and role) or (GetSpecializationRoleByID and GetSpecializationRoleByID(id))
	local roleName = rawRole and string.lower(rawRole) or nil

	for ax = 1, ac do
		local arg = string.lower(tostring(select( ax, ... )))

		if (roleName and arg == roleName) or arg == specId or (specName and arg == specName) then
			return true
		end
	end
	
	return false

end


