package game.managers
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.Manager;
   import engine.util.Command;
   import flash.net.SharedObject;
   import game.components.entity.character.Player;
   import game.data.specialAbility.SpecialAbilityData;
   import game.proxy.DataStoreRequest;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   
   public class SpecialAbilityManager extends Manager
   {
      
      public function SpecialAbilityManager()
      {
         super();
      }
      
      public function addSpecialAbilityById(param1:Entity, param2:String, param3:Boolean = false) : SpecialAbilityData
      {
         var _loc4_:SpecialAbilityData = new SpecialAbilityData();
         shellApi.loadFileWithServerFallback(shellApi.dataPrefix + "entity/character/abilities/" + param2 + ".xml",Command.create(abilityDataLoaded,_loc4_,param1,param3));
         return _loc4_;
      }
      
      private function abilityDataLoaded(param1:XML, param2:SpecialAbilityData, param3:Entity, param4:Boolean) : void
      {
         var _loc5_:SpecialAbilityData = null;
         if(param1)
         {
            param2.parse(param1);
            if(!param2.triggerable)
            {
               param4 = true;
            }
            if(param2.isValidIsland(shellApi.island))
            {
               _loc5_ = CharUtils.addSpecialAbility(param3,param2,param4);
               if(param3.has(Player) && param2.saveToProfile)
               {
                  if(_loc5_)
                  {
                     removeSpecialAbility(param3,_loc5_.id);
                  }
                  if(shellApi.profileManager.active.specialAbilities.indexOf(param2.id) == -1)
                  {
                     shellApi.profileManager.active.specialAbilities.push(param2.id);
                     shellApi.profileManager.save();
                     syncAbilities();
                  }
               }
            }
         }
         else
         {
            trace("SpecialAbilityManager :: XML was null :: the id passed to be added does not have a corresponding xml file.");
         }
      }
      
      public function removeSpecialAbility(param1:Entity, param2:String) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         CharUtils.removeSpecialAbilityById(param1,param2);
         if(param1.has(Player))
         {
            _loc3_ = shellApi.profileManager.active.specialAbilities;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(DataUtils.getString(_loc3_[_loc4_]) == param2)
               {
                  _loc3_.splice(_loc4_,1);
                  shellApi.profileManager.save();
                  break;
               }
               _loc4_++;
            }
            syncAbilities();
         }
      }
      
      public function restore(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(shellApi.player)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               addSpecialAbilityById(shellApi.player,param1[_loc2_],true);
               _loc2_++;
            }
         }
      }
      
      private function syncAbilities() : void
      {
         var _loc1_:ProfileManager = null;
         var _loc2_:SharedObject = null;
         if(AppConfig.storeToExternal)
         {
            _loc1_ = shellApi.profileManager;
            shellApi.siteProxy.store(DataStoreRequest.userFieldStorageRequest("specialAbilities",_loc1_.active.specialAbilities,null));
            if(PlatformUtils.inBrowser)
            {
               _loc2_ = ProxyUtils.getAS2LSO("Char");
               _loc2_.data.userData.specialAbilities = _loc1_.active.specialAbilities;
            }
         }
      }
   }
}

