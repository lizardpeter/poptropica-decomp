package game.data.character.part
{
   import engine.creators.EntityCreator;
   import game.data.StateData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.util.DataUtils;
   
   public class PartMetaDataParser
   {
      
      public function PartMetaDataParser()
      {
         super();
      }
      
      public function parseMetaData(param1:XML, param2:String) : PartMetaData
      {
         var _loc4_:SpecialAbilityData = null;
         var _loc3_:PartMetaData = new PartMetaData();
         _loc3_.ignoreTimelines = DataUtils.getBoolean(param1.attribute("ignoreTimelines"));
         _loc3_.convertAllTimelines = DataUtils.getBoolean(param1.attribute("convertAllTimelines"));
         _loc3_.ignoreBitmap = DataUtils.getBoolean(param1.attribute("ignoreBitmap"));
         if(DataUtils.validString(param2))
         {
            _loc3_.id = param2;
         }
         else
         {
            trace("Error :: PartMetaDataParser :: parseMetaData :: id was not specified.");
         }
         if(param1.hasOwnProperty("type"))
         {
            _loc3_.partId = DataUtils.getString(param1.type);
         }
         else
         {
            _loc3_.partId = _loc3_.id;
         }
         _loc3_.asset = param1.hasOwnProperty("asset") ? DataUtils.getString(param1.asset) : _loc3_.id;
         _loc3_.gender = param1.hasOwnProperty("gender") ? DataUtils.getString(param1.gender) : "";
         _loc3_.costumizable = param1.hasOwnProperty("costumizable") ? DataUtils.getBoolean(param1.costumizable) : true;
         _loc3_.notPrintable = param1.hasOwnProperty("notPrintable") ? DataUtils.getBoolean(param1.notPrintable) : false;
         _loc3_.membersOnly = param1.hasOwnProperty("membersOnly") ? DataUtils.getBoolean(param1.membersOnly) : false;
         _loc3_.sponsor = param1.hasOwnProperty("sponsor") ? DataUtils.getBoolean(param1.sponsor) : false;
         _loc3_.campaignID = param1.hasOwnProperty("campaignID") ? DataUtils.getNumber(param1.campaignID) : NaN;
         _loc3_.island = param1.hasOwnProperty("island") ? DataUtils.getString(param1.island) : "";
         if(param1.hasOwnProperty("hide"))
         {
            _loc3_.hiddenParts = parseHidden(param1.hide);
         }
         if(param1.hasOwnProperty("colors"))
         {
            _loc3_.colorAspects = parseColors(param1.colors,_loc3_.partId,_loc3_.id);
         }
         if(param1.hasOwnProperty("retrieveColors"))
         {
            _loc3_.retrieveColors = parseRetrieveColor(param1.retrieveColors);
         }
         if(param1.hasOwnProperty("applyColors"))
         {
            _loc3_.applyColors = parseApplyColor(param1.applyColors);
         }
         if(param1.hasOwnProperty("colorables"))
         {
            _loc3_.colorables = parseColorable(param1.colorables);
         }
         if(param1.hasOwnProperty("state"))
         {
            _loc3_.state = new StateData();
            _loc3_.state.parse(XML(param1.state));
         }
         if(param1.hasOwnProperty("applyState"))
         {
            _loc3_.applyStates = parseApplyState(XML(param1.applyState));
         }
         if(param1.hasOwnProperty("components"))
         {
            _loc3_.components = EntityCreator.createComponents(param1);
         }
         if(param1.hasOwnProperty("specialAbility"))
         {
            _loc4_ = new SpecialAbilityData();
            _loc4_.parse(param1.specialAbility[0]);
            _loc3_.special = _loc4_;
         }
         return _loc3_;
      }
      
      private function parseHidden(param1:XMLList) : Vector.<String>
      {
         var _loc4_:uint = 0;
         var _loc2_:XMLList = param1.children();
         var _loc3_:Vector.<String> = new Vector.<String>();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc3_.push(DataUtils.getString(_loc2_[_loc4_]));
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function parseColors(param1:XMLList, param2:String, param3:String) : Vector.<ColorAspectData>
      {
         var _loc4_:XML = null;
         var _loc8_:uint = 0;
         var _loc5_:XMLList = param1.children();
         var _loc7_:Vector.<ColorAspectData> = new Vector.<ColorAspectData>();
         var _loc6_:SkinPartId = new SkinPartId(param2,param3);
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length())
         {
            _loc4_ = _loc5_[_loc8_];
            _loc7_.push(new ColorAspectData(_loc6_,DataUtils.getString(_loc4_.attribute("id")),DataUtils.getNumber(_loc4_)));
            _loc8_++;
         }
         return _loc7_;
      }
      
      private function parseRetrieveColor(param1:XMLList) : Vector.<ColorByPartData>
      {
         var _loc4_:XML = null;
         var _loc2_:ColorByPartData = null;
         var _loc6_:uint = 0;
         var _loc5_:XMLList = param1.children();
         var _loc3_:Vector.<ColorByPartData> = new Vector.<ColorByPartData>();
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length())
         {
            _loc4_ = _loc5_[_loc6_];
            _loc2_ = new ColorByPartData();
            _loc2_.partId = DataUtils.getString(_loc4_.attribute("id"));
            _loc2_.partColorId = DataUtils.getString(_loc4_.attribute("partColor"));
            _loc2_.colorId = DataUtils.getString(_loc4_);
            _loc3_.push(_loc2_);
            _loc6_++;
         }
         return _loc3_;
      }
      
      private function parseApplyColor(param1:XMLList) : Vector.<ColorByPartData>
      {
         var _loc9_:XML = null;
         var _loc3_:ColorByPartData = null;
         var _loc4_:String = null;
         var _loc7_:XML = null;
         var _loc10_:uint = 0;
         var _loc5_:XMLList = null;
         var _loc8_:uint = 0;
         var _loc2_:Vector.<ColorByPartData> = new Vector.<ColorByPartData>();
         var _loc6_:XMLList = param1.children();
         _loc10_ = 0;
         while(_loc10_ < _loc6_.length())
         {
            _loc9_ = _loc6_[_loc10_];
            _loc4_ = DataUtils.getString(_loc9_.attribute("id"));
            _loc5_ = _loc9_.children();
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length())
            {
               _loc7_ = _loc5_[_loc8_];
               _loc3_ = new ColorByPartData();
               _loc3_.colorId = _loc4_;
               _loc3_.partId = DataUtils.getString(_loc7_.attribute("id"));
               _loc3_.partColorId = DataUtils.getString(_loc7_);
               if(DataUtils.validString(_loc4_) && !DataUtils.validString(_loc3_.partColorId))
               {
                  _loc3_.partColorId = _loc3_.colorId;
               }
               _loc2_.push(_loc3_);
               _loc8_++;
            }
            _loc10_++;
         }
         return _loc2_;
      }
      
      private function parseColorable(param1:XMLList) : Vector.<ColorableData>
      {
         var _loc6_:XML = null;
         var _loc7_:ColorableData = null;
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:XMLList = param1.children();
         var _loc3_:Vector.<ColorableData> = new Vector.<ColorableData>();
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length())
         {
            _loc6_ = _loc2_[_loc8_];
            _loc7_ = new ColorableData();
            _loc7_.colorId = DataUtils.getString(_loc6_.attribute("id"));
            _loc7_.darken = DataUtils.getNumber(_loc6_.attribute("darken"));
            _loc4_ = _loc6_.children();
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length())
            {
               _loc5_ = _loc4_[_loc9_];
               _loc7_.instances.push(new InstanceData(DataUtils.getString(_loc5_.attribute("instanceName"))));
               _loc9_++;
            }
            _loc3_.push(_loc7_);
            _loc8_++;
         }
         return _loc3_;
      }
      
      private function parseApplyState(param1:XML) : Vector.<StateByPartData>
      {
         var _loc5_:StateByPartData = null;
         var _loc2_:String = null;
         var _loc4_:XML = null;
         var _loc6_:uint = 0;
         var _loc7_:Vector.<StateByPartData> = new Vector.<StateByPartData>();
         _loc2_ = DataUtils.getString(param1.attribute("id"));
         var _loc3_:XMLList = param1.children();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length())
         {
            _loc4_ = _loc3_[_loc6_];
            _loc5_ = new StateByPartData();
            _loc5_.stateId = _loc2_;
            _loc5_.partId = DataUtils.getString(_loc4_.attribute("id"));
            _loc5_.partStateId = DataUtils.getString(_loc4_);
            if(DataUtils.validString(_loc2_) && !DataUtils.validString(_loc5_.partStateId))
            {
               _loc5_.partStateId = _loc5_.stateId;
            }
            _loc7_.push(_loc5_);
            _loc6_++;
         }
         return _loc7_;
      }
   }
}

