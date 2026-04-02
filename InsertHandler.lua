--[[
Use these simple snippets only to insert a model, from within studio directly. (Command Bar)
Not to be used inside a script, as it should be expanded and fixed (adding features and security checks)

If the insertion is failing, verify if you have permission to insert the model.
If you don't, you won't be able to insert it through the command bar either.

Make sure to verify you don't see any sdort of permission request in the output bar.
Enjoy.
--]]

--SERVICES A& VARIABLES
local test = game.Workspace
local insertService = game:GetService("InsertService")

--FUNCTIONS
local function insertAsset(assetId)

	local asset = insertService:LoadAsset(assetId)
	asset.Parent = workspace

	if asset then
		--Quick print status
		print('Asset Inserted: Status OK')
	else
		--Quick print status
		print('Asset NOT inserted: Status ISSUE')
	end
end

--FUNCTION CALLS
insertAsset(0) --Insert ID
