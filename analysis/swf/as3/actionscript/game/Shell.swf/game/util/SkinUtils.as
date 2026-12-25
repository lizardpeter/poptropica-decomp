package game.util
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import engine.util.Command;
   import game.components.entity.character.Profile;
   import game.components.entity.character.Rig;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.timeline.Timeline;
   import game.data.character.LookAspectData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PartDefaults;
   import game.data.character.PlayerLook;
   
   public class SkinUtils
   {
      
      public static const GENDER:String = "gender";
      
      public static const SKIN_COLOR:String = "skinColor";
      
      public static const HAIR_COLOR:String = "hairColor";
      
      public static const EYE_STATE:String = "eyeState";
      
      public static const EYES:String = "eyes";
      
      public static const MARKS:String = "marks";
      
      public static const MOUTH:String = "mouth";
      
      public static const FACIAL:String = "facial";
      
      public static const HAIR:String = "hair";
      
      public static const PANTS:String = "pants";
      
      public static const SHIRT:String = "shirt";
      
      public static const OVERPANTS:String = "overpants";
      
      public static const OVERSHIRT:String = "overshirt";
      
      public static const ITEM:String = "item";
      
      public static const ITEM2:String = "item2";
      
      public static const PACK:String = "pack";
      
      public static const BODY:String = "body";
      
      public static const HEAD:String = "head";
      
      public static const FOOT1:String = "foot1";
      
      public static const FOOT2:String = "foot2";
      
      public static const HAND1:String = "hand1";
      
      public static const HAND2:String = "hand1";
      
      public static const GENDER_MALE:String = "male";
      
      public static const GENDER_FEMALE:String = "female";
      
      public static const LOOK_ASPECTS:Vector.<String> = Vector.<String>(["gender","skinColor","hairColor","eyeState","eyes","marks","mouth","facial","hair","pants","shirt","overpants","overshirt","item","pack"]);
      
      public static const PARTS:Vector.<String> = Vector.<String>(["eyes","marks","mouth","facial","hair","pants","shirt","overpants","overshirt","item","pack"]);
      
      public static const PARTS_REQUIRED:Vector.<String> = Vector.<String>(["eyes","mouth","hair","pants","shirt"]);
      
      public function SkinUtils()
      {
         super();
      }
      
      public static function applyLook(param1:Entity, param2:LookData, param3:Boolean = true, param4:Function = null) : void
      {
         var _loc5_:Rig = null;
         var _loc8_:Entity = null;
         var _loc6_:SkinPart = null;
         var _loc7_:Skin = param1.get(Skin) as Skin;
         if(_loc7_)
         {
            _loc7_.applyLook(param2,param3);
            if(param4 != null)
            {
               _loc7_.partsLoading.length = 0;
               _loc7_.lookLoadComplete.addOnce(Command.create(param4,param1));
               _loc5_ = param1.get(Rig) as Rig;
               for each(var _loc9_:LookAspectData in param2.lookAspects)
               {
                  _loc8_ = _loc5_.getPart(_loc9_.id);
                  if(_loc8_)
                  {
                     _loc6_ = _loc8_.get(SkinPart);
                     if(_loc6_)
                     {
                        if(_loc6_._invalidate)
                        {
                           _loc7_.partsLoading.push(_loc6_.id);
                           _loc6_.loaded.addOnce(_loc7_.partLoaded);
                        }
                     }
                  }
               }
            }
         }
      }
      
      public static function getLook(param1:Entity, param2:Boolean = true) : LookData
      {
         var _loc3_:Skin = null;
         var _loc4_:LookData = null;
         if(param1 != null)
         {
            _loc3_ = param1.get(Skin) as Skin;
            if(_loc3_)
            {
               _loc4_ = new LookData();
               _loc4_.applySkin(_loc3_,param2);
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function getPlayerLook(param1:Group, param2:Boolean = true) : LookData
      {
         var _loc5_:LookData = null;
         var _loc4_:PlayerLook = null;
         var _loc3_:Skin = param1.shellApi.player.get(Skin) as Skin;
         if(_loc3_)
         {
            _loc5_ = new LookData();
            _loc5_.applySkin(_loc3_,param2);
            return _loc5_;
         }
         _loc4_ = param1.shellApi.profileManager.active.look;
         if(_loc4_)
         {
            return new LookConverter().lookDataFromPlayerLook(_loc4_);
         }
         return null;
      }
      
      public static function getLookAspect(param1:Entity, param2:String, param3:Boolean = true) : LookAspectData
      {
         var _loc4_:SkinPart = null;
         var _loc5_:Skin = param1.get(Skin) as Skin;
         if(_loc5_)
         {
            _loc4_ = _loc5_.getSkinPart(param2);
            if(_loc4_)
            {
               if(param3)
               {
                  return new LookAspectData(param2,_loc4_.permanent);
               }
               return new LookAspectData(param2,_loc4_.value);
            }
         }
         return null;
      }
      
      public static function removeLook(param1:Entity, param2:LookData, param3:Boolean = true) : void
      {
         var _loc4_:Skin = param1.get(Skin);
         if(_loc4_)
         {
            _loc4_.revertRemoveLook(param2,param3);
         }
      }
      
      public static function saveLook(param1:Entity) : void
      {
         var _loc3_:LookData = null;
         var _loc2_:Profile = param1.get(Profile) as Profile;
         if(_loc2_)
         {
            _loc3_ = SkinUtils.getLook(param1,true);
            if(_loc3_)
            {
               _loc2_.saveLook(_loc3_);
            }
         }
      }
      
      public static function getSkinPart(param1:Entity, param2:String) : SkinPart
      {
         return Skin(param1.get(Skin)).getSkinPart(param2);
      }
      
      public static function getSkinPartEntity(param1:Entity, param2:String) : Entity
      {
         return Skin(param1.get(Skin)).getSkinPartEntity(param2);
      }
      
      public static function hasSkinValue(param1:Entity, param2:String, param3:*) : Boolean
      {
         return SkinPart(Skin(param1.get(Skin)).getSkinPart(param2)).value == param3;
      }
      
      public static function hideSkinParts(param1:Entity, param2:Array, param3:Boolean = true) : void
      {
         var _loc4_:Entity = null;
         var _loc6_:Display = null;
         for each(var _loc5_:String in param2)
         {
            _loc4_ = Skin(param1.get(Skin)).getSkinPartEntity(_loc5_);
            if(_loc4_)
            {
               _loc6_ = _loc4_.get(Display);
               if(_loc6_)
               {
                  _loc6_.visible = !param3;
               }
            }
         }
      }
      
      public static function setSkinPart(param1:Entity, param2:String, param3:*, param4:Boolean = true, param5:Function = null, param6:Boolean = false) : Boolean
      {
         var _loc9_:Entity = null;
         var _loc8_:Timeline = null;
         var _loc7_:SkinPart = Skin(param1.get(Skin)).getSkinPart(param2);
         if(_loc7_)
         {
            if(param5 != null)
            {
               _loc7_.loaded.addOnce(param5);
            }
            _loc7_.setValue(param3,param4);
            if(param6)
            {
               _loc7_.lock = param6;
            }
            if(_loc7_._invalidate)
            {
               _loc9_ = Rig(param1.get(Rig)).getPart(param2);
               if(_loc9_)
               {
                  _loc8_ = _loc9_.get(Timeline);
                  if(_loc8_)
                  {
                     _loc8_.lock = true;
                  }
               }
            }
            return true;
         }
         trace("Error :: SkinUtils :: setSkinPart :: No SkinPart with id: " + param2 + " has been defined.");
         return true;
      }
      
      public static function emptySkinPart(param1:Entity, param2:String, param3:Boolean = true) : void
      {
         if(param2 == "facial" || param2 == "item" || param2 == "item2" || param2 == "marks" || param2 == "overpants" || param2 == "overshirt" || param2 == "pack")
         {
            setSkinPart(param1,param2,"empty",param3);
         }
         else
         {
            trace("SkinUtils :: emptySkinPart :: cannot empty skin part of type: " + param2 + ".");
         }
      }
      
      public static function setRandomSkin(param1:Entity, param2:PartDefaults = null, param3:String = "") : LookData
      {
         if(!param2)
         {
            param2 = new PartDefaults();
         }
         var _loc4_:LookData = new LookData();
         param2.randomLookData(_loc4_,param3);
         param1.get(Skin).applyLook(_loc4_);
         return _loc4_;
      }
      
      public static function setRandomSkinColors(param1:Entity) : void
      {
         var _loc2_:PartDefaults = new PartDefaults();
         var _loc3_:Skin = param1.get(Skin);
         _loc3_.getSkinPart("hairColor").setValue(ArrayUtils.getRandomElement(_loc2_.hairColors));
         _loc3_.getSkinPart("skinColor").setValue(ArrayUtils.getRandomElement(_loc2_.skinColors));
      }
      
      public static function setEyeStates(param1:Entity, param2:String = "", param3:* = null, param4:Boolean = false) : Boolean
      {
         var _loc7_:Eyes = null;
         var _loc6_:Boolean = false;
         var _loc5_:Rig = param1.get(Rig);
         if(_loc5_ && _loc5_.getPart("eyes"))
         {
            _loc7_ = Eyes(param1.get(Rig).getPart("eyes").get(Eyes));
            _loc6_ = false;
            if(_loc7_)
            {
               if(DataUtils.validString(param2))
               {
                  if(param2 == "previous")
                  {
                     _loc7_.state = _loc7_.state;
                  }
                  else if(param2 == "default")
                  {
                     _loc7_.state = SkinUtils.getSkinPart(param1,"eyeState").permanent;
                  }
                  else
                  {
                     _loc7_.state = param2;
                  }
                  _loc6_ = true;
               }
               if(DataUtils.isValidStringOrNumber(param3))
               {
                  if(param2 == "previous")
                  {
                     _loc7_.pupilState = _loc7_.pupilState;
                  }
                  else
                  {
                     _loc7_.pupilState = param3;
                  }
                  _loc6_ = true;
               }
            }
         }
         return _loc6_;
      }
      
      public static function lookToString(param1:LookData) : String
      {
         var _loc3_:uint = 0;
         var _loc2_:LookAspectData = null;
         var _loc4_:String = "0,0,0,0, \"specific\", ";
         _loc3_ = 0;
         while(_loc3_ < LOOK_ASPECTS.length)
         {
            _loc2_ = param1.getAspect(LOOK_ASPECTS[_loc3_]);
            if(_loc2_ != null)
            {
               if(Number(_loc2_.value))
               {
                  _loc4_ += _loc2_.value;
               }
               else if(_loc2_.value == "female")
               {
                  _loc4_ += "0";
               }
               else if(_loc2_.value == "male")
               {
                  _loc4_ += "1";
               }
               else
               {
                  _loc4_ += "\"" + _loc2_.value + "\"";
               }
            }
            else if(LOOK_ASPECTS[_loc3_] == "gender" || LOOK_ASPECTS[_loc3_] == "hairColor" || LOOK_ASPECTS[_loc3_] == "skinColor")
            {
               _loc4_ += "a." + LOOK_ASPECTS[_loc3_];
            }
            else if(LOOK_ASPECTS[_loc3_] == "eyeState")
            {
               _loc4_ += "a.eyesFrame";
            }
            else
            {
               _loc4_ += "1";
            }
            if(LOOK_ASPECTS[_loc3_] == "gender")
            {
               _loc4_ += ", null";
            }
            _loc4_ += ", ";
            _loc3_++;
         }
         if(_loc4_.length - 2 == _loc4_.lastIndexOf(","))
         {
            _loc4_ = _loc4_.slice(0,_loc4_.length - 2);
         }
         return _loc4_;
      }
      
      public static function getDefaultPart(param1:String, param2:String = "") : String
      {
         var _loc3_:String = "";
         switch(param1)
         {
            case "facial":
            case "marks":
            case "overpants":
            case "overshirt":
            case "item":
            case "item2":
            case "pack":
               _loc3_ = "empty";
               break;
            case "mouth":
               _loc3_ = "1";
               break;
            case "hair":
               if(param2 == "male")
               {
                  _loc3_ = "wwprisoner";
               }
               else if(param2 == "female")
               {
                  _loc3_ = "mthtownie02 ";
               }
               else
               {
                  _loc3_ = "1";
               }
               break;
            case "shirt":
               _loc3_ = "2";
               break;
            case "pants":
               _loc3_ = "2";
               break;
            case "eyes":
               _loc3_ = "eyes";
         }
         return _loc3_;
      }
   }
}

