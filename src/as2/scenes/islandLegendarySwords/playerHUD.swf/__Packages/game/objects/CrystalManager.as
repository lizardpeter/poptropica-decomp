class game.objects.CrystalManager
{
   function CrystalManager()
   {
   }
   function CrystalStorage()
   {
   }
   static function GetCrystalNum()
   {
      if(_root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum)
      {
         game.objects.CrystalManager.playerCrystalNum = _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum;
      }
      else
      {
         game.objects.CrystalManager.playerCrystalNum = 0;
      }
      return game.objects.CrystalManager.playerCrystalNum;
   }
   static function GetCrystalHits($scene, $name)
   {
      if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $scene + $name])
      {
         return _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $scene + $name];
      }
      else
      {
         return -1;
      }
   }
   static function SaveCrystal($soName) /*: 6 5 */
   {
      for(var _loc2_ = 0; _loc2_ < game.objects.CrystalManager.storedCrystals.length; _loc2_++)
      {
         game.objects.CrystalManager.storedCrystals.push({name: $soName, num: _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $soName]});
      }
   }
   static function RevertCrystals()
   {
      for(var _loc2_ = 0; _loc2_ < game.objects.CrystalManager.storedCrystals.length; _loc2_++)
      {
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + game.objects.CrystalManager.storedCrystals[_loc2_].name] = game.objects.CrystalManager.storedCrystals[_loc2_].num;
      }
   }
}
