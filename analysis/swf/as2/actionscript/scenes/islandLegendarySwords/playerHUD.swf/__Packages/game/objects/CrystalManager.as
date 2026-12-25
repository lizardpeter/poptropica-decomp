class game.objects.CrystalManager
{
   static var playerCrystalNum;
   static var savedCrystalNum;
   static var storedCrystals;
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
         playerCrystalNum = _root.camera.scene.char.avatar.FunBrain_so.data.LS_crystalNum;
      }
      else
      {
         playerCrystalNum = 0;
      }
      return playerCrystalNum;
   }
   static function GetCrystalHits($scene, $name)
   {
      if(_root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $scene + $name])
      {
         return _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $scene + $name];
      }
      return -1;
   }
   static function SaveCrystal($soName)
   {
      var _loc2_ = 0;
      while(_loc2_ < storedCrystals.length)
      {
         storedCrystals.push({name:$soName,num:_root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + $soName]});
         _loc2_ = _loc2_ + 1;
      }
   }
   static function RevertCrystals()
   {
      var _loc2_ = 0;
      while(_loc2_ < storedCrystals.length)
      {
         _root.camera.scene.char.avatar.FunBrain_so.data["LS_crystal_" + storedCrystals[_loc2_].name] = storedCrystals[_loc2_].num;
         _loc2_ = _loc2_ + 1;
      }
   }
}
