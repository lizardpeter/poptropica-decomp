package game.scene.template.ui
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.ui.CardItem;
   import game.creators.ui.ButtonCreator;
   import game.data.text.TextData;
   import game.data.text.TextStyleData;
   import game.data.ui.card.CardButtonData;
   import game.data.ui.card.CardItemDataEditable;
   import game.util.ColorUtil;
   import game.util.DataUtils;
   import game.util.TextUtils;
   
   public class CardGroupEditable extends CardGroup
   {
      
      private static const FORMAT_TITLE:TextFormat = new TextFormat("Billy Serif",24,16777215);
      
      public var firstTextload:Boolean = true;
      
      public var firstBtnLoad:Boolean = true;
      
      public var bgObject:DisplayObject;
      
      public var textFields:Vector.<TextField> = new Vector.<TextField>();
      
      public var buttons:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public var radioButtons:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var dropShadow:DropShadowFilter = new DropShadowFilter(2,45,0,1,2,2,1,1);
      
      public function CardGroupEditable()
      {
         super();
      }
      
      override public function onCardDataXmlLoaded(param1:XML, param2:CardItem, param3:Boolean, param4:Function = null) : void
      {
         var _loc5_:String = null;
         try
         {
            if(param1 == null)
            {
               _loc5_ = " Cardgroup :: Card XML not found.";
               if(param4 != null)
               {
                  param4(null);
               }
               throw new Error(_loc5_);
            }
            if(!param2.cardData)
            {
               param2.cardData = new CardItemDataEditable();
            }
            param2.cardData.parse(param1);
            super.onCardDataLoaded(param2,param3,param4);
         }
         catch(e:Error)
         {
            "Error :: CardGroup : " + e;
         }
      }
      
      override public function createText(param1:CardItem) : void
      {
         var _loc3_:TextData = null;
         var _loc4_:TextField = null;
         var _loc9_:* = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc7_:TextStyleData = null;
         var _loc8_:int = 0;
         for each(var _loc2_:TextField in textFields)
         {
            if(param1.bitmapHolder.contains(_loc2_))
            {
               param1.bitmapHolder.removeChild(_loc2_);
            }
         }
         textFields = new Vector.<TextField>();
         _loc8_ = 0;
         for(; _loc8_ < param1.cardData.textData.length; _loc8_++)
         {
            _loc3_ = param1.cardData.textData[_loc8_];
            if(_loc3_.conditional)
            {
               if(!super.checkCondition(param1.cardData,_loc3_.conditional))
               {
                  continue;
               }
            }
            _loc4_ = new TextField();
            _loc4_.embedFonts = true;
            _loc4_.wordWrap = true;
            _loc4_.antiAliasType = "normal";
            _loc4_.text = _loc3_.value;
            _loc4_.mouseEnabled = false;
            _loc4_.filters = _loc3_.effectData.filters;
            _loc4_.width = param1.bounds.width * 0.9;
            _loc4_.height = param1.bounds.height * 0.2;
            param1.bitmapHolder.addChild(_loc4_);
            if(!_loc3_.id)
            {
               _loc3_.id = _loc8_ == 0 ? "title" : "instructions";
            }
            _loc6_ = DataUtils.validString(_loc3_.styleFamily) ? _loc3_.styleId : "card";
            _loc4_.x = !isNaN(_loc3_.xPos) ? _loc3_.xPos : -_loc4_.width / 2;
            if(!isNaN(_loc3_.yPos))
            {
               _loc4_.y = _loc3_.yPos;
            }
            else if(_loc6_ == "card")
            {
               switch(_loc3_.id)
               {
                  case "title":
                  case "campaigntitle":
                  case "membertitle":
                     _loc4_.y = param1.bounds.top * 0.99;
                     break;
                  case "instructions":
                  case "memberinstructions":
                     _loc4_.y = param1.bounds.bottom * 0.4;
                     break;
                  case "limited":
                     _loc4_.y = param1.bounds.top * 1.16;
                     break;
                  case "subtitle":
                  case "adsubtitle":
                     _loc4_.y = param1.bounds.top * 1.02;
                     break;
                  case "adtitle":
                     _loc4_.y = param1.bounds.top * 0.92;
                     break;
                  case "ad":
                     _loc4_.y = param1.bounds.top * 0.8;
                     break;
                  case "copyright":
                     _loc4_.y = param1.bounds.bottom * 0.73;
               }
            }
            _loc5_ = DataUtils.validString(_loc3_.styleId) ? _loc3_.styleId : _loc3_.id;
            _loc7_ = super.shellApi.textManager.getStyleData(_loc6_,_loc5_);
            if(_loc7_ != null)
            {
               TextUtils.applyStyle(_loc7_,_loc4_);
            }
            textFields.push(_loc4_);
         }
         param1.currentElement = 0;
         if(firstTextload)
         {
            if(param1.cardData.radioButtonData.length > 0)
            {
               super.loadRadioButton(param1);
            }
            else
            {
               loadButton(param1);
            }
         }
      }
      
      override protected function loadButton(param1:CardItem) : void
      {
         var _loc3_:CardButtonData = null;
         var _loc2_:Boolean = false;
         if(param1.currentElement < param1.cardData.buttonData.length)
         {
            _loc3_ = param1.cardData.buttonData[param1.currentElement];
            _loc2_ = true;
            if(_loc3_.conditional)
            {
               if(!super.checkCondition(param1.cardData,_loc3_.conditional))
               {
                  _loc2_ = false;
               }
            }
            super.shellApi.loadFile(shellApi.assetPrefix + "ui/card/card_btn.swf",buttonLoaded,param1,_loc3_,_loc2_);
         }
         else if(firstBtnLoad)
         {
            super.cardItemLoaded(param1);
         }
      }
      
      public function updateBG(param1:CardItem, param2:DisplayObject) : void
      {
         param1.bitmapHolder.removeChild(bgObject);
         param2.x = -param1.bounds.width / 2;
         param2.y = -param1.bounds.height / 2;
         param1.bitmapHolder.addChildAt(param2,0);
         bgObject = param2;
      }
      
      public function updateText(param1:Number, param2:String) : void
      {
         textFields[param1].text = param2;
      }
      
      public function updateButton(param1:CardItem, param2:Array, param3:*) : void
      {
         if(param2[0] == "label")
         {
            buttons[Number(param2[1])].textContainer.removeChildAt(0).text;
            ButtonCreator.addLabel(buttons[Number(param2[1])].textContainer,param3,FORMAT_BUTTON,"centered");
         }
         else if(param2[0] == "index")
         {
            reloadButtons(param1);
         }
         else if(param2[0] == "visible")
         {
            buttons[Number(param2[1])].visible = param3;
         }
      }
      
      public function reloadButtons(param1:CardItem) : void
      {
         for each(var _loc2_:MovieClip in buttons)
         {
            if(param1.spriteHolder.contains(_loc2_))
            {
               param1.spriteHolder.removeChild(_loc2_);
            }
         }
         buttons = new Vector.<MovieClip>();
         param1.currentElement = 0;
         firstBtnLoad = false;
         loadButton(param1);
      }
      
      public function updateRadioBtn(param1:Number, param2:uint) : void
      {
         ColorUtil.colorize(radioButtons[param1].colorClip,param2);
      }
      
      public function reloadRadioButtons(param1:CardItem) : void
      {
         for each(var _loc2_:MovieClip in radioButtons)
         {
            if(param1.radioButtonHolder)
            {
               if(param1.radioButtonHolder.contains(_loc2_))
               {
                  param1.radioButtonHolder.removeChild(_loc2_);
               }
            }
         }
         radioButtons = new Vector.<MovieClip>();
         param1.currentElement = 0;
         super.loadRadioButton(param1,false);
      }
   }
}

