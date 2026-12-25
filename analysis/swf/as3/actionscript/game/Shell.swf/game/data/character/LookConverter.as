package game.data.character
{
   import ash.core.Entity;
   import engine.ShellApi;
   import flash.net.SharedObject;
   import game.components.entity.character.Skin;
   import game.data.character.part.PartKeyLibrary;
   import game.data.profile.ProfileData;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class LookConverter
   {
      
      public function LookConverter()
      {
         super();
      }
      
      public function playerLookFromLookData(param1:LookData, param2:PlayerLook = null) : PlayerLook
      {
         if(param2 == null)
         {
            param2 = new PlayerLook();
         }
         if(param1.getAspect("gender") != null)
         {
            param2.gender = param1.getAspect("gender").value == "male" ? 1 : 0;
         }
         param2.skinColor = param1.getValue("skinColor");
         param2.hairColor = param1.getValue("hairColor");
         param2.eyeState = param1.getValue("eyeState");
         param2.marks = param1.getValue("marks");
         param2.mouth = param1.getValue("mouth");
         param2.facial = param1.getValue("facial");
         param2.hair = param1.getValue("hair");
         param2.pants = param1.getValue("pants");
         param2.shirt = param1.getValue("shirt");
         param2.overpants = param1.getValue("overpants");
         param2.overshirt = param1.getValue("overshirt");
         param2.item = param1.getValue("item");
         param2.pack = param1.getValue("pack");
         param2.eyes = param1.getValue("eyes");
         param2.item2 = param1.getValue("item2");
         return param2;
      }
      
      public function lookDataFromPlayerLook(param1:PlayerLook, param2:LookData = null) : LookData
      {
         if(param2 == null)
         {
            param2 = new LookData();
         }
         var _loc3_:String = param1.gender == 1 ? "male" : "female";
         param2.applyLook(_loc3_,param1.skinColor,param1.hairColor,param1.eyeState,param1.marks,param1.mouth,param1.facial,param1.hair,param1.pants,param1.shirt,param1.overpants,param1.overshirt,param1.item,param1.pack,param1.eyes,param1.item2);
         return param2;
      }
      
      public function assertLookString(param1:ShellApi) : String
      {
         var _loc2_:Entity = param1.player;
         if(_loc2_ && _loc2_.get(Skin))
         {
            return this.getLookString(_loc2_);
         }
         return this.getLookStringFromLookData(this.lookDataFromPlayerLook(param1.profileManager.active.look));
      }
      
      public function getLookString(param1:Entity) : String
      {
         var _loc2_:LookData = SkinUtils.getLook(param1);
         var _loc3_:String = "";
         _loc3_ += "female" == _loc2_.getValue("gender") ? "0" : "1";
         _loc3_ += "," + _loc2_.getValue("skinColor");
         _loc3_ += "," + _loc2_.getValue("hairColor");
         _loc3_ += "," + CharUtils.getPartColor(param1,"leg1");
         _loc3_ += ",100";
         _loc3_ += "," + eyeFrameFromEyeState(_loc2_.getValue("eyeState"));
         _loc3_ += "," + checkEmpty(_loc2_.getValue("marks"),false);
         _loc3_ += "," + _loc2_.getValue("pants");
         _loc3_ += ",4";
         _loc3_ += "," + _loc2_.getValue("shirt");
         _loc3_ += "," + checkEmptyHair(_loc2_.getValue("hair"),false);
         _loc3_ += "," + _loc2_.getValue("mouth");
         _loc3_ += "," + checkEmpty(_loc2_.getValue("item"),false);
         _loc3_ += "," + checkEmpty(_loc2_.getValue("pack"),false);
         _loc3_ += "," + checkEmpty(_loc2_.getValue("facial"),false);
         _loc3_ += "," + checkEmpty(_loc2_.getValue("overshirt"),false);
         _loc3_ += "," + checkEmpty(_loc2_.getValue("overpants"),false);
         return _loc3_ + ",none:";
      }
      
      public function getLookStringFromLookData(param1:LookData, param2:Entity = null) : String
      {
         var _loc3_:String = "";
         _loc3_ += "female" == param1.getValue("gender") ? "0" : "1";
         _loc3_ += "," + param1.getValue("skinColor");
         _loc3_ += "," + param1.getValue("hairColor");
         if(param2)
         {
            _loc3_ += "," + CharUtils.getPartColor(param2,"leg1");
         }
         else
         {
            _loc3_ += "," + param1.getValue("skinColor");
         }
         _loc3_ += ",100";
         _loc3_ += "," + eyeFrameFromEyeState(param1.getValue("eyeState"));
         _loc3_ += "," + checkEmpty(param1.getValue("marks"),false);
         _loc3_ += "," + param1.getValue("pants");
         _loc3_ += ",4";
         _loc3_ += "," + param1.getValue("shirt");
         _loc3_ += "," + checkEmptyHair(param1.getValue("hair"),false);
         _loc3_ += "," + param1.getValue("mouth");
         _loc3_ += "," + checkEmpty(param1.getValue("item"),false);
         _loc3_ += "," + checkEmpty(param1.getValue("pack"),false);
         _loc3_ += "," + checkEmpty(param1.getValue("facial"),false);
         _loc3_ += "," + checkEmpty(param1.getValue("overshirt"),false);
         _loc3_ += "," + checkEmpty(param1.getValue("overpants"),false);
         return _loc3_ + ",none:";
      }
      
      public function applyLookDataToAS2LSO(param1:LookData, param2:Entity, param3:SharedObject) : void
      {
         var _loc4_:String = "";
         param3.data.gender = "female" == param1.getValue("gender") ? "0" : "1";
         param3.data.skinColor = param1.getValue("skinColor");
         param3.data.hairColor = param1.getValue("hairColor");
         if(param2 != null)
         {
            param3.data.lineColor = CharUtils.getPartColor(param2,"leg1");
         }
         param3.data.marksFrame = checkEmpty(param1.getValue("marks"),false);
         param3.data.pantsFrame = param1.getValue("pants");
         param3.data.shirtFrame = param1.getValue("shirt");
         param3.data.hairFrame = checkEmptyHair(param1.getValue("hair"),false);
         param3.data.mouthFrame = param1.getValue("mouth");
         param3.data.itemFrame = checkEmpty(param1.getValue("item"),false);
         param3.data.packFrame = checkEmpty(param1.getValue("pack"),false);
         param3.data.facialFrame = checkEmpty(param1.getValue("facial"),false);
         param3.data.overshirtFrame = checkEmpty(param1.getValue("overshirt"),false);
         param3.data.overpantsFrame = checkEmpty(param1.getValue("overpants"),false);
      }
      
      public function lookDataFromLookString(param1:String, param2:LookData = null, param3:PartKeyLibrary = null, param4:Boolean = false) : LookData
      {
         if(param2 == null)
         {
            param2 = new LookData();
         }
         var _loc6_:Array = param1.split(",");
         var _loc5_:String = _loc6_[0] == "1" ? "male" : "female";
         if(param4)
         {
            replaceLimited(_loc6_,6,"empty");
            replaceLimited(_loc6_,14,"empty");
            replaceLimited(_loc6_,11,"6");
            replaceLimited(_loc6_,7,"6");
            if(_loc5_ == "male")
            {
               replaceLimited(_loc6_,10,"sears5");
               replaceLimited(_loc6_,9,"brandxpand_defaultboy");
            }
            else
            {
               replaceLimited(_loc6_,10,"sponsor_selenag");
               replaceLimited(_loc6_,9,"brandxpand_defaultgirl");
            }
            replaceLimited(_loc6_,16,"empty");
            replaceLimited(_loc6_,15,"empty");
            replaceLimited(_loc6_,12,"empty");
            replaceLimited(_loc6_,13,"empty");
         }
         if(param3)
         {
            param2.applyLook(_loc5_,parseInt(_loc6_[1]),parseInt(_loc6_[2]),eyeStateFromEyeFrame(_loc6_[5]),param3.checkForLabel("marks",checkEmpty(String(_loc6_[6]).toLowerCase())),checkMouth(param3.checkForLabel("mouth",String(_loc6_[11]).toLowerCase())),param3.checkForLabel("facial",checkEmpty(String(_loc6_[14]).toLowerCase())),param3.checkForLabel("hair",checkEmptyHair(String(_loc6_[10]).toLowerCase())),param3.checkForLabel("pants",String(_loc6_[7]).toLowerCase()),param3.checkForLabel("shirt",String(_loc6_[9]).toLowerCase()),param3.checkForLabel("overpants",checkEmpty(String(_loc6_[16]).toLowerCase())),param3.checkForLabel("overshirt",checkEmpty(String(_loc6_[15]).toLowerCase())),param3.checkForLabel("item",checkEmpty(String(_loc6_[12]).toLowerCase())),param3.checkForLabel("pack",checkEmpty(String(_loc6_[13]).toLowerCase())),"");
         }
         else
         {
            param2.applyLook(_loc5_,parseInt(_loc6_[1]),parseInt(_loc6_[2]),eyeStateFromEyeFrame(_loc6_[5]),checkEmpty(_loc6_[6].toLowerCase()),checkMouth(_loc6_[11].toLowerCase()),checkEmpty(_loc6_[14].toLowerCase()),checkEmptyHair(_loc6_[10].toLowerCase()),_loc6_[7].toLowerCase(),_loc6_[9].toLowerCase(),checkEmpty(_loc6_[16].toLowerCase()),checkEmpty(_loc6_[15].toLowerCase()),checkEmpty(_loc6_[12].toLowerCase()),checkEmpty(_loc6_[13].toLowerCase()),"");
         }
         return param2;
      }
      
      private function replaceLimited(param1:Array, param2:int, param3:String) : void
      {
         if(param1[param2].toLowerCase().indexOf("limited") != -1)
         {
            param1[param2] = param3;
         }
      }
      
      public function playerLookFromLookString(param1:ShellApi, param2:String, param3:PlayerLook = null, param4:PartKeyLibrary = null, param5:ProfileData = null) : PlayerLook
      {
         if(param3 == null)
         {
            param3 = new PlayerLook();
         }
         var _loc6_:Array = param2.split(",");
         param3.gender = parseInt(_loc6_[0]);
         param3.skinColor = parseInt(_loc6_[1]);
         param3.hairColor = parseInt(_loc6_[2]);
         param3.eyeState = eyeStateFromEyeFrame(_loc6_[5]);
         if(param4)
         {
            param3.marks = param4.checkForLabel("marks",checkEmpty(String(_loc6_[6]).toLowerCase()));
            param3.mouth = checkMouth(param4.checkForLabel("mouth",String(_loc6_[11]).toLowerCase()));
            param3.facial = param4.checkForLabel("facial",checkEmpty(String(_loc6_[14]).toLowerCase()));
            param3.hair = param4.checkForLabel("hair",checkEmptyHair(String(_loc6_[10]).toLowerCase()));
            param3.pants = param4.checkForLabel("pants",String(_loc6_[7]).toLowerCase());
            param3.shirt = param4.checkForLabel("shirt",String(_loc6_[9]).toLowerCase());
            param3.overpants = param4.checkForLabel("overpants",checkEmpty(String(_loc6_[16]).toLowerCase()));
            param3.overshirt = param4.checkForLabel("overshirt",checkEmpty(String(_loc6_[15]).toLowerCase()));
            param3.item = param4.checkForLabel("item",checkEmpty(String(_loc6_[12]).toLowerCase()));
            param3.pack = param4.checkForLabel("pack",checkEmpty(String(_loc6_[13]).toLowerCase()));
         }
         else
         {
            param3.marks = checkEmpty(String(_loc6_[6]).toLowerCase());
            param3.mouth = checkMouth(String(_loc6_[11]).toLowerCase());
            param3.facial = checkEmpty(String(_loc6_[14]).toLowerCase());
            param3.hair = checkEmptyHair(String(_loc6_[10]).toLowerCase());
            param3.pants = String(_loc6_[7]).toLowerCase();
            param3.shirt = String(_loc6_[9]).toLowerCase();
            param3.overpants = checkEmpty(String(_loc6_[16]).toLowerCase());
            param3.overshirt = checkEmpty(String(_loc6_[15]).toLowerCase());
            param3.item = checkEmpty(String(_loc6_[12]).toLowerCase());
            param3.pack = checkEmpty(String(_loc6_[13]).toLowerCase());
         }
         param3.eyes = "";
         return param3;
      }
      
      public function playerLookFromJSON(param1:String) : PlayerLook
      {
         return PlayerLook.instanceFromJSON(param1);
      }
      
      public function JSONFromPlayerLook(param1:PlayerLook) : String
      {
         return param1.toJSONString();
      }
      
      private function checkEmpty(param1:String, param2:Boolean = true) : *
      {
         if(param2)
         {
            if(param1 == "1")
            {
               param1 = "empty";
            }
         }
         else if(param1 == "empty")
         {
            param1 = "1";
         }
         return param1;
      }
      
      private function checkEmptyHair(param1:String, param2:Boolean = true) : *
      {
         if(param2)
         {
            if(param1 == "bald")
            {
               param1 = "empty";
            }
         }
         else if(param1 == "empty")
         {
            param1 = "bald";
         }
         return param1;
      }
      
      private function checkMouth(param1:String) : String
      {
         if(param1 == "closed")
         {
            return "2";
         }
         return param1;
      }
      
      private function eyeFrameFromEyeState(param1:String) : int
      {
         if(param1 == "squint")
         {
            return 1;
         }
         if(param1 == "open")
         {
            return 3;
         }
         return 1;
      }
      
      private function eyeStateFromEyeFrame(param1:int) : String
      {
         if(param1 == 1)
         {
            return "squint";
         }
         if(param1 == 3)
         {
            return "open";
         }
         return "squint";
      }
   }
}

