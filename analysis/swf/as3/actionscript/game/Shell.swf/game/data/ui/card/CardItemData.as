package game.data.ui.card
{
   import game.data.ConditionalData;
   import game.data.ParamList;
   import game.data.ads.CampaignData;
   import game.data.character.LookData;
   import game.data.display.AssetData;
   import game.data.text.TextData;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class CardItemData
   {
      
      public var id:String;
      
      public var name:String;
      
      public var type:String;
      
      public var subType:String;
      
      public var campaignId:String;
      
      public var membersOnly:Boolean;
      
      public var dontBitmap:Boolean;
      
      public var contentClass:Class;
      
      public var contentX:int;
      
      public var contentY:int;
      
      public var cardClassParams:ParamList;
      
      public var specialIds:Vector.<String>;
      
      public var looks:Vector.<LookData>;
      
      public var conditionals:Vector.<ConditionalData>;
      
      public var campaignData:CampaignData;
      
      public var value:*;
      
      public var assetsData:Vector.<AssetData> = new Vector.<AssetData>();
      
      public var buttonData:Vector.<CardButtonData> = new Vector.<CardButtonData>();
      
      public var radioButtonData:Vector.<CardRadioButtonData> = new Vector.<CardRadioButtonData>();
      
      public var textData:Vector.<TextData> = new Vector.<TextData>();
      
      public function CardItemData(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function getLook(param1:* = null) : LookData
      {
         var _loc2_:int = 0;
         if(looks)
         {
            if(DataUtils.validString(param1))
            {
               _loc2_ = 0;
               while(_loc2_ < looks.length)
               {
                  if(looks[_loc2_].id == param1)
                  {
                     return looks[_loc2_];
                  }
                  _loc2_++;
               }
            }
            else
            {
               if(param1 is Number && (param1 < looks.length && param1 > -1))
               {
                  return looks[int(param1)];
               }
               if(looks.length > 0)
               {
                  return looks[0];
               }
            }
         }
         return null;
      }
      
      public function getConditionalValue(param1:String) : *
      {
         var _loc2_:ConditionalData = null;
         var _loc3_:int = 0;
         if(conditionals != null)
         {
            _loc3_ = 0;
            while(_loc3_ < conditionals.length)
            {
               _loc2_ = conditionals[_loc3_];
               if(_loc2_.id == param1)
               {
                  return _loc2_.value;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function parse(param1:XML) : void
      {
         var _loc13_:uint = 0;
         var _loc14_:XMLList = null;
         var _loc2_:XMLList = null;
         var _loc9_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:XMLList = null;
         var _loc16_:CardRadioButtonData = null;
         var _loc15_:XMLList = null;
         var _loc3_:String = null;
         var _loc17_:XMLList = null;
         var _loc10_:XMLList = null;
         var _loc8_:LookData = null;
         var _loc4_:XMLList = null;
         var _loc11_:ConditionalData = null;
         var _loc12_:String = null;
         var _loc6_:* = null;
         id = param1.attribute("id");
         if(param1.hasOwnProperty("name"))
         {
            name = DataUtils.getString(param1.name);
         }
         if(param1.hasOwnProperty("dontBitmap"))
         {
            dontBitmap = DataUtils.getBoolean(param1.dontBitmap);
         }
         if(param1.hasOwnProperty("type"))
         {
            type = DataUtils.getString(param1.type);
         }
         if(param1.hasOwnProperty("subType"))
         {
            subType = DataUtils.getString(param1.subType);
         }
         if(param1.hasOwnProperty("campaignID"))
         {
            campaignId = DataUtils.getString(param1.campaignID);
         }
         if(param1.hasOwnProperty("assets"))
         {
            _loc14_ = param1.assets.asset;
            if(_loc14_)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc14_.length())
               {
                  assetsData.push(new AssetData(_loc14_[_loc13_]));
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("buttons"))
         {
            _loc2_ = param1.buttons.btn;
            if(_loc2_)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc2_.length())
               {
                  buttonData.push(new CardButtonData(_loc2_[_loc13_]));
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("radiobuttons"))
         {
            if(param1.radiobuttons.hasOwnProperty("y"))
            {
               _loc5_ = DataUtils.getNumber(param1.radiobuttons.y);
            }
            if(param1.radiobuttons.hasOwnProperty("x"))
            {
               _loc9_ = DataUtils.getNumber(param1.radiobuttons.x);
            }
            _loc7_ = param1.radiobuttons.btn;
            if(_loc7_)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc7_.length())
               {
                  _loc16_ = new CardRadioButtonData(_loc7_[_loc13_]);
                  if(!isNaN(_loc9_))
                  {
                     _loc16_.xPos = _loc9_;
                  }
                  if(!isNaN(_loc5_))
                  {
                     _loc16_.yPos = _loc5_;
                  }
                  radioButtonData.push(_loc16_);
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("textfields"))
         {
            _loc15_ = XMLList(param1.textfields.text);
            if(_loc15_)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc15_.length())
               {
                  textData.push(new TextData(_loc15_[_loc13_]));
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("contentClass"))
         {
            if(param1.contentClass.hasOwnProperty("className"))
            {
               _loc3_ = DataUtils.getString(param1.contentClass.className);
            }
            else
            {
               _loc3_ = DataUtils.getString(param1.contentClass);
            }
            contentClass = ClassUtils.getClassByName(_loc3_);
            if(param1.contentClass.hasOwnProperty("parameters"))
            {
               cardClassParams = new ParamList(XML(param1.contentClass.parameters));
            }
            if(param1.contentClass.x)
            {
               contentX = param1.contentClass.x;
            }
            if(param1.contentClass.y)
            {
               contentY = param1.contentClass.y;
            }
         }
         if(param1.hasOwnProperty("specials"))
         {
            specialIds = new Vector.<String>();
            _loc17_ = param1.specials.specialAbility;
            _loc13_ = 0;
            while(_loc13_ < _loc17_.length())
            {
               specialIds.push(DataUtils.getString(_loc17_[_loc13_]));
               _loc13_++;
            }
         }
         if(param1.hasOwnProperty("looks"))
         {
            _loc10_ = param1.looks.look;
            if(_loc10_)
            {
               if(!looks)
               {
                  looks = new Vector.<LookData>();
               }
               _loc13_ = 0;
               while(_loc13_ < _loc10_.length())
               {
                  _loc8_ = new LookData(_loc10_[_loc13_]);
                  if(!DataUtils.validString(_loc8_.id))
                  {
                     _loc8_.id = String(_loc13_);
                  }
                  looks.push(_loc8_);
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("conditionals"))
         {
            _loc4_ = param1.conditionals.conditional;
            if(_loc4_)
            {
               if(!conditionals)
               {
                  conditionals = new Vector.<ConditionalData>();
               }
               _loc13_ = 0;
               while(_loc13_ < _loc4_.length())
               {
                  _loc11_ = new ConditionalData();
                  _loc11_.parse(XML(_loc4_[_loc13_]));
                  conditionals.push(_loc11_);
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("value"))
         {
            if(XML(param1.value).hasOwnProperty("conditional"))
            {
               _loc12_ = DataUtils.getString(XML(param1.value.conditional).attribute("id"));
               _loc13_ = 0;
               while(_loc13_ < conditionals.length)
               {
                  if(conditionals[_loc13_].id == _loc12_)
                  {
                     value = conditionals[_loc13_];
                     break;
                  }
                  _loc13_++;
               }
            }
            else
            {
               value = DataUtils.getString(param1.value);
            }
         }
      }
   }
}

