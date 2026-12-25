package game.data.ui.card
{
   import game.data.ConditionalData;
   import game.data.ParamList;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.display.AssetData;
   import game.data.text.TextData;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class CardItemDataEditable extends CardItemData
   {
      
      public var xmlData:XML;
      
      public var classString:String;
      
      public function CardItemDataEditable(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      override public function parse(param1:XML) : void
      {
         var _loc14_:XMLList = null;
         var _loc13_:uint = 0;
         var _loc2_:XMLList = null;
         var _loc9_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:XMLList = null;
         var _loc16_:CardRadioButtonData = null;
         var _loc15_:XMLList = null;
         var _loc10_:XMLList = null;
         var _loc7_:LookData = null;
         var _loc3_:XMLList = null;
         var _loc11_:ConditionalData = null;
         var _loc12_:String = null;
         var _loc5_:* = null;
         var _loc8_:Number = NaN;
         xmlData = param1;
         id = param1.attribute("id");
         if(param1.hasOwnProperty("name"))
         {
            name = DataUtils.getString(param1.name);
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
               _loc4_ = DataUtils.getNumber(param1.radiobuttons.y);
            }
            if(param1.radiobuttons.hasOwnProperty("x"))
            {
               _loc9_ = DataUtils.getNumber(param1.radiobuttons.x);
            }
            _loc6_ = param1.radiobuttons.btn;
            if(_loc6_)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc6_.length())
               {
                  _loc16_ = new CardRadioButtonData(_loc6_[_loc13_]);
                  if(!isNaN(_loc9_))
                  {
                     _loc16_.xPos = _loc9_;
                  }
                  if(!isNaN(_loc4_))
                  {
                     _loc16_.yPos = _loc4_;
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
               classString = DataUtils.getString(param1.contentClass.className);
            }
            else
            {
               classString = DataUtils.getString(param1.contentClass);
            }
            if(classString == "game.ui.card.CharacterContentView")
            {
               classString = "game.ui.card.CharacterContentViewEditable";
            }
            contentClass = ClassUtils.getClassByName(classString);
            if(param1.contentClass.hasOwnProperty("parameters"))
            {
               cardClassParams = new ParamList(XML(param1.contentClass.parameters));
            }
            trace("editable parse");
            if(param1.contentClass.x)
            {
               contentX = param1.contentClass.x;
            }
            if(param1.contentClass.y)
            {
               contentY = param1.contentClass.y;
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
                  _loc7_ = new LookData(_loc10_[_loc13_]);
                  if(!DataUtils.validString(_loc7_.id))
                  {
                     _loc7_.id = String(_loc13_);
                  }
                  looks.push(_loc7_);
                  _loc13_++;
               }
            }
         }
         if(param1.hasOwnProperty("conditionals"))
         {
            _loc3_ = param1.conditionals.conditional;
            if(_loc3_)
            {
               if(!conditionals)
               {
                  conditionals = new Vector.<ConditionalData>();
               }
               _loc13_ = 0;
               while(_loc13_ < _loc3_.length())
               {
                  _loc11_ = new ConditionalData();
                  _loc11_.parse(XML(_loc3_[_loc13_]));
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
               _loc8_ = 0;
               while(_loc8_ < conditionals.length)
               {
                  if(conditionals[_loc8_].id == _loc12_)
                  {
                     value = conditionals[_loc8_];
                     break;
                  }
                  _loc8_++;
               }
            }
            else
            {
               value = DataUtils.getString(param1.value);
            }
         }
      }
      
      public function updateAssetPath(param1:String, param2:String) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:XMLList = xmlData.assets.asset;
         if(_loc4_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length())
            {
               if(_loc4_[_loc3_].@id == param1)
               {
                  _loc4_[_loc3_].assetPath = param2;
                  assetsData[_loc3_].assetPath = param2;
               }
               _loc3_++;
            }
         }
      }
      
      public function updateTextValue(param1:Number, param2:String) : void
      {
         var _loc3_:XMLList = XMLList(xmlData.textfields.text);
         _loc3_[param1].value = param2;
         textData[param1].value = param2;
      }
      
      public function addTextField() : void
      {
         if(!xmlData.hasOwnProperty("textfields"))
         {
            xmlData.appendChild(<textfields></textfields>);
         }
         xmlData.textfields.appendChild(<text><value>NewText</value></text>);
         textData.push(new TextData(<text><value>NewText</value></text>));
      }
      
      public function updateButton(param1:Array, param2:*) : void
      {
         var _loc5_:XMLList = null;
         var _loc4_:Number = Number(param1[1]);
         var _loc3_:XMLList = xmlData.buttons.btn;
         if(param1[0] == "label")
         {
            _loc3_[_loc4_].label = param2;
            buttonData[_loc4_].labelText = param2;
         }
         else if(param1[0] == "action")
         {
            _loc5_ = xmlData.buttons.btn[_loc4_].actions.action;
            _loc5_[0].@type = param2;
            buttonData[_loc4_].actions[0].type = param2;
         }
         else if(param1[0] == "index")
         {
            _loc3_[_loc4_].index = param2;
            buttonData[_loc4_].index = param2;
         }
      }
      
      public function addButton() : void
      {
         if(!xmlData.hasOwnProperty("buttons"))
         {
            xmlData.appendChild(<buttons></buttons>);
         }
         xmlData.buttons.appendChild(<btn><label>NEW BUTTON</label><actions><action type="costumize"/></actions><index>1</index></btn>);
         buttonData.push(new CardButtonData(<btn><label>NEW BUTTON</label><actions><action type="costumize"/></actions><index>1</index></btn>));
      }
      
      public function updateRadioBtn(param1:Number, param2:uint, param3:String) : void
      {
         radioButtonData[param1].color = param2;
         var _loc4_:XMLList = xmlData.radiobuttons.btn;
         _loc4_[param1].color = "0x" + param3;
      }
      
      public function updateRadioBtnValue(param1:Number, param2:String) : void
      {
         radioButtonData[param1].value = param2;
         var _loc3_:XMLList = xmlData.radiobuttons.btn;
         _loc3_[param1].val = param2;
      }
      
      public function addRadioButton() : void
      {
         if(!xmlData.hasOwnProperty("radiobuttons"))
         {
            xmlData.appendChild(<radiobuttons></radiobuttons>);
         }
         xmlData.radiobuttons.appendChild(<btn><color>0x006699</color><val>0</val></btn>);
         radioButtonData.push(new CardRadioButtonData(<btn><color>0x006699</color><val>0</val></btn>));
      }
      
      public function updateLook(param1:int, param2:String, param3:String) : void
      {
         trace(looks[param1] + " --- " + param2 + " --- " + param3);
         looks[param1].applyAspect(new LookAspectData(param2,param3));
         var _loc4_:XMLList = xmlData.looks.look;
         _loc4_[param1][param2] = param3;
         trace(looks[param1].getValue(param2));
      }
      
      public function addLook() : void
      {
         if(!xmlData.hasOwnProperty("looks"))
         {
            xmlData.appendChild(<looks></looks>);
         }
         xmlData.looks.appendChild(<look></look>);
         looks.push(new LookData(<look></look>));
      }
   }
}

