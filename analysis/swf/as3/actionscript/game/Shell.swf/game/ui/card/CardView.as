package game.ui.card
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.ui.CardItem;
   import game.data.display.BitmapWrapper;
   import game.data.ui.card.CardItemData;
   import game.scene.template.ui.CardGroup;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import org.osflash.signals.Signal;
   
   public class CardView extends Group
   {
      
      public var buttonPress:Signal;
      
      private var _bitmapWrapper:BitmapWrapper;
      
      private var _loadingCardWrapper:BitmapWrapper;
      
      private var _cardContent:CardContentView;
      
      private var _cardEntity:Entity;
      
      private var _cardDisplay:Sprite;
      
      private var _cardContentDisplay:Sprite;
      
      private var _container:Sprite;
      
      public function CardView()
      {
         super();
         super.id = "cardViewGroup";
         buttonPress = new Signal();
      }
      
      override public function destroy() : void
      {
         if(buttonPress)
         {
            buttonPress.removeAll();
            buttonPress = null;
         }
         if(_bitmapWrapper)
         {
            _bitmapWrapper.destroy();
            _bitmapWrapper = null;
         }
         if(_loadingCardWrapper)
         {
            _loadingCardWrapper = null;
         }
         _container = null;
         _cardContent = null;
         _cardEntity = null;
         super.destroy();
      }
      
      public function deactivate() : void
      {
         DisplayUtils.removeAllChildren(_cardDisplay);
         if(_cardContent)
         {
            removeCardContent();
         }
         super.pause();
      }
      
      public function activate() : void
      {
         super.unpause();
         Display(_cardEntity.get(Display)).visible = true;
         if(_cardContent)
         {
            _cardContent.pause();
         }
         _cardContentDisplay.visible = false;
      }
      
      public function createCardEntity(param1:CardItem = null, param2:DisplayObjectContainer = null) : Entity
      {
         _container = new Sprite();
         _cardDisplay = new Sprite();
         _cardDisplay.name = "card_display";
         _cardContentDisplay = new Sprite();
         _cardContentDisplay.name = "card_content_display";
         _container.addChild(_cardDisplay);
         _container.addChild(_cardContentDisplay);
         _cardEntity = new Entity();
         var _loc3_:Display = new Display(_container,param2);
         _loc3_.visible = false;
         _cardEntity.add(_loc3_);
         _cardEntity.add(new Spatial());
         if(param1 == null)
         {
            param1 = new CardItem();
         }
         param1.buttonPress.add(onButtonPress);
         param1.valueUpdate.add(onValueUpdate);
         _cardEntity.add(param1);
         super.addEntity(_cardEntity);
         return _cardEntity;
      }
      
      private function onButtonPress() : void
      {
         buttonPress.dispatch(this);
      }
      
      public function addCardItem(param1:CardItem) : void
      {
         var _loc2_:CardItem = _cardEntity.get(CardItem);
         if(_loc2_)
         {
            _loc2_.removeExternalListeners();
            _cardEntity.remove(CardItem);
         }
         _cardEntity.add(param1);
         param1.valueUpdate.add(onValueUpdate);
      }
      
      public function applyCardData(param1:CardItemData) : void
      {
         if(!_cardEntity)
         {
            this.createCardEntity();
         }
         CardItem(_cardEntity.get(CardItem)).cardData = param1;
      }
      
      public function applyCardDataXml(param1:XML) : void
      {
         if(!_cardEntity)
         {
            this.createCardEntity();
         }
         CardItem(_cardEntity.get(CardItem)).cardData = new CardItemData(param1);
      }
      
      public function showLoading(param1:BitmapWrapper, param2:Boolean = true) : void
      {
         if(_loadingCardWrapper == null)
         {
            _loadingCardWrapper = param1.duplicate();
            _container.addChild(_loadingCardWrapper.sprite);
         }
         _loadingCardWrapper.sprite.visible = param2;
         if(param2)
         {
            DisplayUtils.moveToTop(_loadingCardWrapper.sprite);
         }
      }
      
      public function displayCardItem() : void
      {
         if(_loadingCardWrapper)
         {
            _loadingCardWrapper.sprite.visible = false;
         }
         DisplayUtils.removeAllChildren(_cardDisplay);
         _cardDisplay.addChild(CardItem(_cardEntity.get(CardItem)).spriteHolder);
      }
      
      public function bitmapCardAll(param1:Number = 1) : void
      {
         displayCardItem();
         if(_bitmapWrapper)
         {
            _bitmapWrapper.destroy();
         }
         var _loc3_:Boolean = _container.visible;
         _container.visible = true;
         if(_cardContent)
         {
            _cardContent.bitmapSourceVisible(true);
         }
         _bitmapWrapper = DisplayUtils.convertToBitmapSprite(_container,CardGroup.CARD_BOUNDS,param1);
         if(_cardContent)
         {
            _cardContent.bitmapSourceVisible(false);
         }
         _container = _bitmapWrapper.sprite;
         _container.visible = _loc3_;
         var _loc2_:Display = _cardEntity.get(Display);
         _loc2_.refresh(_container,_loc2_.container);
      }
      
      public function bitmapCardBack(param1:Rectangle, param2:Number = NaN) : void
      {
         var _loc3_:CardItem = _cardEntity.get(CardItem);
         if(_loc3_.bitmapHolder != null)
         {
            if(isNaN(param2))
            {
               param2 = EntityUtils.getDisplayObject(_cardEntity).scaleX;
            }
            _loc3_.bitmapWrapper = DisplayUtils.convertToBitmapSprite(_loc3_.bitmapHolder,param1,param2,true);
            _loc3_.bitmapWrapper.sprite.mouseChildren = false;
            _loc3_.bitmapWrapper.sprite.mouseEnabled = false;
            _loc3_.bitmapHolder = null;
         }
         else
         {
            if(isNaN(param2))
            {
               param2 = EntityUtils.getDisplayObject(_cardEntity).scaleX;
            }
            _loc3_.bitmapWrapper = DisplayUtils.convertToBitmapSprite(_loc3_.bitmapHolder,param1,param2,true);
            _loc3_.bitmapWrapper.sprite.mouseChildren = false;
            _loc3_.bitmapWrapper.sprite.mouseEnabled = false;
         }
      }
      
      public function startCardContent() : void
      {
         if(_cardContent)
         {
            _cardContent.start();
         }
      }
      
      public function stopCardContent() : void
      {
         if(_cardContent)
         {
            _cardContent.stop();
         }
      }
      
      public function loadCardContent(param1:Function = null, param2:BitmapWrapper = null) : void
      {
         var _loc4_:CardItem = null;
         var _loc3_:CardItemData = null;
         if(_cardEntity)
         {
            _loc4_ = _cardEntity.get(CardItem);
            if(_loc4_)
            {
               _loc3_ = _loc4_.cardData;
               if(_loc3_)
               {
                  if(_loc3_.contentClass != null)
                  {
                     if(_cardContent != null)
                     {
                        if(_cardContent.id == String(_loc4_.cardData.contentClass))
                        {
                           if(_cardContent.canRefresh)
                           {
                              _cardContent.unpause();
                              _cardContentDisplay.visible = true;
                              if(param1 != null)
                              {
                                 _cardContent.refresh(_loc4_,Command.create(param1,_loc4_));
                              }
                              else
                              {
                                 _cardContent.refresh(_loc4_);
                              }
                              if(_loc3_.contentX)
                              {
                                 _cardContent.groupContainer.x = _loc3_.contentX;
                              }
                              if(_loc3_.contentY)
                              {
                                 _cardContent.groupContainer.y = _loc3_.contentY;
                              }
                              return;
                           }
                        }
                        removeCardContent();
                     }
                     _cardContentDisplay.visible = true;
                     _cardContent = super.addChildGroup(new _loc4_.cardData.contentClass(_cardContentDisplay)) as CardContentView;
                     if(param2)
                     {
                        _cardContent.loadingWrapper = param2.duplicate();
                        if(PlatformUtils.isDesktop)
                        {
                           _cardContent.loadingWrapper.bitmap.smoothing = true;
                        }
                     }
                     if(_loc3_.contentX)
                     {
                        _cardContent.groupContainer.x = _loc3_.contentX;
                     }
                     if(_loc3_.contentY)
                     {
                        _cardContent.groupContainer.y = _loc3_.contentY;
                     }
                     if(param1 != null)
                     {
                        _cardContent.create(_loc4_,Command.create(param1,_loc4_));
                     }
                     else
                     {
                        _cardContent.create(_loc4_);
                     }
                     return;
                  }
                  removeCardContent();
               }
            }
         }
         if(param1 != null)
         {
            param1(_loc4_);
         }
      }
      
      private function removeCardContent() : void
      {
         if(_cardContent)
         {
            super.removeGroup(_cardContent);
            _cardContent = null;
         }
      }
      
      private function onValueUpdate(param1:*) : void
      {
         if(_cardEntity)
         {
            if(_cardContent)
            {
               _cardContent.update(_cardEntity.get(CardItem));
            }
         }
      }
      
      public function hide(param1:Boolean = true) : void
      {
         Display(_cardEntity.get(Display)).visible = !param1;
         _container.visible = !param1;
      }
      
      public function transferDisplay(param1:CardView) : void
      {
         DisplayUtils.removeAllChildren(_container);
         var _loc2_:CardItem = param1.cardEntity.get(CardItem);
         if(!PlatformUtils.isMobileOS)
         {
            _loc2_.bitmapWrapper.bitmap.visible = false;
            _container.addChild(_loc2_.bitmapWrapper.source);
         }
         _container.addChild(_loc2_.spriteHolder);
         if(param1.cardContent)
         {
            _container.addChild(param1.cardContentDisplay);
         }
      }
      
      public function refreshDisplay() : void
      {
         var _loc1_:CardItem = _cardEntity.get(CardItem);
         DisplayUtils.removeAllChildren(_cardDisplay);
         if(_loc1_.bitmapWrapper)
         {
            _loc1_.bitmapWrapper.bitmap.visible = true;
         }
         _cardDisplay.addChild(_loc1_.spriteHolder);
         if(_cardContent)
         {
            _container.addChild(_cardContentDisplay);
         }
      }
      
      public function get cardContent() : CardContentView
      {
         return _cardContent;
      }
      
      public function get cardEntity() : Entity
      {
         return _cardEntity;
      }
      
      public function get cardDisplay() : Sprite
      {
         return _cardDisplay;
      }
      
      public function get cardContentDisplay() : Sprite
      {
         return _cardContentDisplay;
      }
      
      public function get container() : Sprite
      {
         return _container;
      }
   }
}

