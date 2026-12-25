package game.ui.showItem
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.ui.CardItem;
   import game.scene.template.ui.CardGroup;
   import game.ui.card.CardView;
   import game.ui.hud.Hud;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class ShowItem extends DisplayGroup
   {
      
      public static const GROUP_ID:String = "showItemGroup";
      
      private var _hud:Hud;
      
      private var _cardGroup:CardGroup;
      
      public var transitionComplete:Signal;
      
      private const SHOW_ITEM_DELAY:Number = 1;
      
      private const EDIT_ITEM_DELAY:Number = 0.8;
      
      private const TAKE_ITEM_DELAY:Number = 0.25;
      
      private var _cardView:CardView;
      
      private var _spatial:Spatial;
      
      private var _charEntity:Entity;
      
      private var _whiteCard:Entity;
      
      private const _cardDisplayPrefix:String = "items/";
      
      public function ShowItem(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.id = "showItemGroup";
         transitionComplete = new Signal();
      }
      
      override public function destroy() : void
      {
         transitionComplete.removeAll();
         _spatial = null;
         _cardView = null;
         _cardGroup = null;
         _hud = null;
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init();
         _hud = super.getGroupById("hud") as Hud;
         _cardGroup = super.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroup;
         super.groupReady();
      }
      
      public function reset() : void
      {
         if(_cardView)
         {
            super.removeGroup(_cardView);
            _cardView = null;
         }
         _spatial = null;
      }
      
      public function showCard(param1:String, param2:String, param3:Function = null, param4:DisplayObjectContainer = null) : void
      {
         AudioUtils.play(this,"effects/card_get.mp3",0);
         if(param4 == null)
         {
            param4 = super.groupContainer;
         }
         _cardView = _cardGroup.createCardViewByItem(this,param4,param1,param2,null,Command.create(onCardLoaded,param3));
         _cardView.hide(true);
         _spatial = _cardView.cardEntity.get(Spatial);
         _spatial.x = super.shellApi.viewportWidth / 2;
         _spatial.y = super.shellApi.viewportHeight / 2;
      }
      
      public function onCardLoaded(param1:CardItem = null, param2:Function = null) : void
      {
         if(param1.cardData.dontBitmap)
         {
            _cardView.displayCardItem();
         }
         else
         {
            _cardView.bitmapCardAll();
         }
         startTransitions();
         if(param2 != null)
         {
            param2(param1);
         }
      }
      
      public function startTransitions() : void
      {
         _cardView.hide(false);
         var _loc1_:Display = _cardView.cardEntity.get(Display);
         _loc1_.displayObject.scaleX = _loc1_.displayObject.scaleY = 0;
         _spatial = _cardView.cardEntity.get(Spatial);
         _spatial.scaleX = _spatial.scaleY = 0;
         _spatial.rotation = -1080;
         AudioUtils.play(this,"effects/card_get.mp3");
         TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.82,{
            "scaleX":1,
            "scaleY":1,
            "rotation":0,
            "onComplete":spinOutComplete
         });
      }
      
      private function spinOutComplete() : void
      {
         TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.25,{
            "x":_spatial.x - 2,
            "y":_spatial.y + 5,
            "ease":Sine.easeIn,
            "onComplete":backOffComplete
         },"toInventory",1);
      }
      
      private function backOffComplete() : void
      {
         TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.375,{
            "scaleX":0,
            "scaleY":0,
            "x":shellApi.viewportWidth - getHudOffset(),
            "y":40,
            "ease":Quad.easeIn,
            "onComplete":zoomComplete
         });
      }
      
      private function zoomComplete() : void
      {
         var _loc1_:Display = _cardView.cardEntity.get(Display);
         TweenUtils.entityTo(_cardView.cardEntity,Display,0.33,{
            "alpha":0,
            "onComplete":fadeComplete,
            "onUpdateParams":[_loc1_]
         });
         whitenHud(_loc1_.alpha);
      }
      
      private function fadeComplete() : void
      {
         if(_cardView)
         {
            super.removeGroup(_cardView);
            _cardView = null;
            transitionComplete.dispatch();
         }
      }
      
      public function takeItem(param1:String, param2:String, param3:Entity, param4:Function = null) : CardView
      {
         if(param3 != null)
         {
            _charEntity = param3;
         }
         _cardView = _cardGroup.createCardViewByItem(this,super.groupContainer,param1,param2,null,Command.create(onTakeCardLoaded,param4));
         _cardView.hide(true);
         return _cardView;
      }
      
      private function onTakeCardLoaded(param1:CardItem = null, param2:Function = null) : void
      {
         _cardView.bitmapCardAll();
         _cardView.hide(false);
         var _loc3_:Display = _cardView.cardEntity.get(Display);
         _loc3_.displayObject.scaleX = _loc3_.displayObject.scaleY = 0;
         _spatial = _cardView.cardEntity.get(Spatial);
         _spatial.x = super.shellApi.viewportWidth / 2;
         _spatial.y = super.shellApi.viewportHeight / 2;
         if(param2 != null)
         {
            param2(param1);
         }
         TweenUtils.entityFrom(_cardView.cardEntity,Spatial,0.8,{
            "scaleX":0,
            "scaleY":0,
            "x":shellApi.viewportWidth - getHudOffset(),
            "y":40,
            "ease":Sine.easeOut,
            "onComplete":bringOutComplete
         });
      }
      
      private function bringOutComplete() : void
      {
         var _loc1_:Spatial = null;
         var _loc2_:Point = null;
         if(_charEntity != null)
         {
            _loc1_ = _charEntity.get(Spatial);
            _loc2_ = DisplayUtils.localToLocal(_charEntity.get(Display).displayObject,_cardView.cardEntity.get(Display).container);
            TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.45,{
               "scaleX":0,
               "scaleY":0,
               "x":_loc2_.x,
               "y":_loc2_.y,
               "ease":Sine.easeIn,
               "onComplete":intoCharComplete
            },"bringOut",0.25);
         }
         else
         {
            TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.45,{
               "scaleX":0,
               "scaleY":0,
               "x":10,
               "y":10,
               "ease":Sine.easeIn,
               "onComplete":intoCharComplete
            },"bringOut",0.25);
         }
      }
      
      private function intoCharComplete() : void
      {
         if(_cardView)
         {
            super.removeGroup(_cardView);
            _cardView = null;
            transitionComplete.dispatch();
         }
      }
      
      public function refreshItem(param1:String, param2:String, param3:Function = null) : void
      {
         AudioUtils.play(this,"effects/card_get.mp3",0);
         _cardView = _cardGroup.createCardViewByItem(this,super.groupContainer,param1,param2,null,Command.create(onRefreshCardLoaded,param3));
         _cardView.hide(true);
         _spatial = _cardView.cardEntity.get(Spatial);
         _spatial.x = super.shellApi.viewportWidth / 2;
         _spatial.y = super.shellApi.viewportHeight / 2;
      }
      
      public function onRefreshCardLoaded(param1:CardItem = null, param2:Function = null) : void
      {
         _cardView.bitmapCardAll();
         if(param2 != null)
         {
            param2(param1);
         }
         var _loc3_:DisplayObject = _cardView.cardEntity.get(Display).displayObject;
         var _loc7_:Sprite = new Sprite();
         _loc7_.visible = false;
         _loc7_.x = _spatial.x;
         _loc7_.y = _spatial.y;
         var _loc4_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,false,16777215);
         var _loc5_:Bitmap = new Bitmap(_loc4_);
         _loc5_.alpha = 0;
         _loc5_.x = 0 - _loc3_.width * 0.5;
         _loc5_.y = 0 - _loc3_.height * 0.5;
         var _loc6_:Display = _cardView.cardEntity.get(Display);
         _loc6_.alpha = 0;
         _cardView.hide(false);
         _spatial.scaleX = _spatial.scaleY = 0;
         _loc7_.addChild(_loc5_);
         _whiteCard = EntityUtils.createSpatialEntity(this,_loc7_,super.groupContainer);
         var _loc8_:Spatial = _whiteCard.get(Spatial);
         _loc6_ = _whiteCard.get(Display);
         _loc6_.alpha = 0;
         _loc8_.scaleX = _loc8_.scaleY = 0;
         _loc7_.visible = true;
         _loc5_.alpha = 1;
         AudioUtils.play(this,"effects/card_get.mp3");
         TweenUtils.entityTo(_cardView.cardEntity,Display,0.5,{
            "alpha":1,
            "onComplete":fadeInComplete
         },"fadeInCard",0.8);
         TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.5,{
            "scaleX":1,
            "scaleY":1
         },"scaleCard",0.8);
         TweenUtils.entityTo(_whiteCard,Spatial,0.5,{
            "scaleX":1,
            "scaleY":1
         },"scaleWhiteCard",0.8);
         TweenUtils.entityTo(_whiteCard,Display,0.25,{
            "alpha":1,
            "onComplete":fadeWhite
         },"fadeInWhiteCard",0.8);
      }
      
      private function fadeWhite() : void
      {
         TweenUtils.entityTo(_whiteCard,Display,0.25,{"alpha":0});
      }
      
      private function fadeInComplete() : void
      {
         TweenUtils.entityTo(_cardView.cardEntity,Display,0.5,{
            "alpha":0,
            "onComplete":refreshCardComplete
         },"fadeOutCard",0.8);
         TweenUtils.entityTo(_cardView.cardEntity,Spatial,0.5,{
            "scaleX":0,
            "scaleY":0
         },"scaleDownCard",0.8);
         TweenUtils.entityTo(_whiteCard,Spatial,0.5,{
            "scaleX":0,
            "scaleY":0
         },"scaleDownWhiteCard",0.8);
         TweenUtils.entityTo(_whiteCard,Display,0.25,{
            "alpha":1,
            "onComplete":fadeWhite
         },"fadeOutWhiteCard",0.8);
      }
      
      private function refreshCardComplete() : void
      {
         if(_cardView)
         {
            super.removeGroup(_cardView);
            _cardView = null;
            transitionComplete.dispatch();
         }
      }
      
      private function getHudOffset() : int
      {
         var _loc1_:Number = 45;
         if(_hud == null)
         {
            _hud = super.getGroupById("hud") as Hud;
         }
         if(_hud != null && _hud.isOpen)
         {
            _loc1_ = 125;
         }
         return _loc1_;
      }
      
      private function whitenHud(param1:Number = 1) : void
      {
         if(_hud == null)
         {
            _hud = super.getGroupById("hud") as Hud;
         }
         if(_hud)
         {
            _hud.whiten(param1);
         }
      }
   }
}

