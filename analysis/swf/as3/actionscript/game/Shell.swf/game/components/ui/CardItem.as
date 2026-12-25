package game.components.ui
{
   import ash.core.Component;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.data.display.BitmapWrapper;
   import game.data.ui.card.CardItemData;
   import game.data.ui.card.CardItemDataEditable;
   import game.ui.elements.MultiStateToggleButton;
   import game.util.DisplayUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class CardItem extends Component
   {
      
      public var disableButtons:Boolean = false;
      
      public var loadComplete:Signal;
      
      public var cardReady:Signal;
      
      public var buttonPress:Signal;
      
      public var valueUpdate:Signal;
      
      public var cardData:CardItemData;
      
      public var cardDataEditable:CardItemDataEditable;
      
      public var spriteHolder:Sprite;
      
      public var spriteIsPlaceholder:Boolean = true;
      
      public var radioButtonHolder:Sprite;
      
      public var bitmapWrapper:BitmapWrapper;
      
      public var bitmapData:BitmapData;
      
      public var bounds:Rectangle;
      
      public var itemId:String;
      
      public var itemIdNoPrefix:String;
      
      public var listIndex:int;
      
      public var pathPrefix:String;
      
      private var _value:*;
      
      public var isLoading:Boolean = false;
      
      public var loadBase:Boolean = false;
      
      public var displayLoaded:Boolean = false;
      
      public var currentElement:int = 0;
      
      public var bitmapHolder:Sprite;
      
      public var radioButtons:Vector.<MultiStateToggleButton>;
      
      public var currentRadioBtnValue:*;
      
      public function CardItem()
      {
         super();
         loadComplete = new Signal();
         buttonPress = new Signal();
         valueUpdate = new Signal();
         cardReady = new Signal();
      }
      
      public static function instanceFromIntializer(param1:Object) : CardItem
      {
         return Utils.overlayObjectProperties(param1,new CardItem()) as CardItem;
      }
      
      public function get value() : *
      {
         return _value;
      }
      
      public function set value(param1:*) : void
      {
         if(_value != param1)
         {
            _value = param1;
            valueUpdate.dispatch(_value);
         }
      }
      
      public function resetSpriteHolder() : void
      {
         displayLoaded = false;
         if(!spriteHolder)
         {
            spriteHolder = new Sprite();
            bitmapHolder = new Sprite();
            spriteHolder.addChild(bitmapHolder);
         }
         else
         {
            DisplayUtils.removeAllChildren(spriteHolder);
         }
      }
      
      public function replaceSpriteHolder(param1:Sprite) : void
      {
         if(!spriteHolder)
         {
            spriteHolder = param1;
         }
         else
         {
            DisplayUtils.swap(param1,spriteHolder);
         }
      }
      
      public function addRadioButton(param1:MultiStateToggleButton) : void
      {
         if(!radioButtons)
         {
            radioButtons = new Vector.<MultiStateToggleButton>();
         }
         radioButtons.push(param1);
      }
      
      public function selectRadioButton(param1:MultiStateToggleButton) : void
      {
         var _loc2_:int = 0;
         if(radioButtons)
         {
            _loc2_ = 0;
            while(_loc2_ < radioButtons.length)
            {
               if(radioButtons[_loc2_] == param1)
               {
                  param1.selected = true;
               }
               else
               {
                  radioButtons[_loc2_].selected = false;
               }
               _loc2_++;
            }
         }
      }
      
      public function removeExternalListeners() : void
      {
         valueUpdate.removeAll();
      }
      
      public function manualDestroy() : void
      {
         value = null;
         currentRadioBtnValue = null;
         cardData = null;
         bounds = null;
         radioButtonHolder = null;
         spriteHolder = null;
         if(bitmapData)
         {
            bitmapData.dispose();
            bitmapData = null;
         }
         if(bitmapWrapper)
         {
            bitmapWrapper.destroy();
            bitmapWrapper = null;
         }
         if(radioButtons)
         {
            radioButtons.length = 0;
            radioButtons = null;
         }
         if(loadComplete)
         {
            loadComplete.removeAll();
            loadComplete = null;
         }
         if(buttonPress)
         {
            buttonPress.removeAll();
            buttonPress = null;
         }
         if(valueUpdate)
         {
            valueUpdate.removeAll();
            valueUpdate = null;
         }
         if(cardReady)
         {
            cardReady.removeAll();
            cardReady = null;
         }
         super.destroy();
      }
   }
}

