package game.creators.entity
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.Group;
   import game.components.entity.State;
   import game.components.entity.character.ColorSet;
   import game.components.entity.character.Rig;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.SkinPart;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.character.part.PartMetaDataParser;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   
   public class SkinCreator
   {
      
      public static const DARKEN_SKIN:Number = 0.15;
      
      public static const CHANGE_COLOR:String = "changeColor";
      
      public static const CHANGE_STATE:String = "changeState";
      
      public static const CHANGE_ASSET:String = "changeAsset";
      
      private var _metaDataParser:PartMetaDataParser;
      
      public function SkinCreator()
      {
         super();
         _metaDataParser = new PartMetaDataParser();
      }
      
      public function create(param1:Group, param2:Entity, param3:Rig, param4:XML) : Skin
      {
         var _loc11_:XMLList = null;
         var _loc9_:XML = null;
         var _loc16_:* = null;
         var _loc17_:Entity = null;
         var _loc12_:SkinPart = null;
         var _loc13_:ColorSet = null;
         var _loc18_:* = null;
         var _loc14_:State = null;
         var _loc5_:* = null;
         var _loc15_:Id = null;
         var _loc10_:MetaPart = null;
         var _loc7_:uint = 0;
         var _loc8_:int = 0;
         var _loc6_:Skin = param2.get(Skin);
         if(_loc6_ == null)
         {
            _loc6_ = new Skin();
         }
         if(param4.hasOwnProperty("skinParts"))
         {
            _loc11_ = XMLList(param4.skinParts).children();
            _loc7_ = 0;
            for(; _loc7_ < _loc11_.length(); _loc7_++)
            {
               _loc9_ = XML(_loc11_[_loc7_]);
               _loc12_ = new SkinPart();
               _loc12_.id = DataUtils.getString(_loc9_.attribute("id"));
               if(_loc9_.hasOwnProperty("value"))
               {
                  if(DataUtils.getBoolean(_loc9_.value.attribute("numeric")))
                  {
                     _loc12_.setValue(DataUtils.getNumber(_loc9_.value));
                  }
                  else
                  {
                     _loc12_.setValue(DataUtils.getString(_loc9_.value));
                  }
               }
               if(_loc9_.hasOwnProperty("part"))
               {
                  _loc17_ = param3.getPart(DataUtils.getString(_loc9_.part));
                  if(_loc17_ == null)
                  {
                     continue;
                  }
               }
               else
               {
                  _loc17_ = new Entity();
                  _loc10_ = new MetaPart(_loc12_.id,_loc12_.id);
                  if(_loc9_.hasOwnProperty("metaData"))
                  {
                     _loc10_.nextData = _metaDataParser.parseMetaData(XML(_loc9_.metaData),_loc12_.id);
                     _loc10_.hasPart = false;
                     if(_loc10_.nextData.state)
                     {
                        _loc14_ = new State();
                        _loc14_.updateComplete.add(_loc6_.partsMetaComplete);
                        _loc17_.add(_loc14_);
                     }
                  }
                  _loc17_.add(_loc10_);
                  EntityUtils.addParentChild(_loc17_,param2);
                  _loc15_ = new Id();
                  _loc15_.id = _loc12_.id;
                  _loc17_.add(_loc15_);
                  param1.addEntity(_loc17_);
               }
               _loc17_.add(_loc12_);
               if(_loc9_.hasOwnProperty("colorSet"))
               {
                  _loc13_ = parseColorSet(XML(_loc9_.colorSet));
                  _loc13_.updateComplete.add(_loc6_.partsMetaComplete);
                  _loc17_.add(_loc13_);
               }
               _loc17_.add(_loc6_);
               _loc6_.addSkinPartEntity(_loc17_,_loc12_.id);
            }
         }
         param2.add(_loc6_);
         return _loc6_;
      }
      
      public function parseColorSet(param1:XML) : ColorSet
      {
         var _loc2_:ColorSet = new ColorSet();
         if(param1.hasOwnProperty("darken"))
         {
            _loc2_.darkenPercent = DataUtils.getNumber(param1.darken);
            if(isNaN(_loc2_.darkenPercent))
            {
               _loc2_.darkenPercent = 0.15;
            }
         }
         return _loc2_;
      }
      
      public function parseLookData(param1:XML) : LookData
      {
         var _loc3_:XMLList = null;
         var _loc2_:XML = null;
         var _loc6_:LookAspectData = null;
         var _loc5_:uint = 0;
         var _loc4_:LookData = new LookData();
         if(param1.hasOwnProperty("skinParts"))
         {
            _loc3_ = XMLList(param1.skinParts).children();
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length())
            {
               _loc2_ = XML(_loc3_[_loc5_]);
               if(_loc2_.hasOwnProperty("value"))
               {
                  _loc6_ = new LookAspectData();
                  if(DataUtils.getBoolean(_loc2_.value.attribute("numeric")))
                  {
                     _loc6_.value = DataUtils.getNumber(_loc2_.value);
                  }
                  else
                  {
                     _loc6_.value = DataUtils.getString(_loc2_.value);
                  }
                  _loc6_.id = DataUtils.getString(_loc2_.attribute("id"));
                  _loc4_.applyAspect(_loc6_);
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
   }
}

