package game.scenes.deepDive1.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.creators.ui.ButtonCreator;
   import game.data.display.BitmapWrapper;
   import game.data.ui.TransitionData;
   import game.scenes.deepDive1.DeepDive1Events;
   import game.ui.popup.Popup;
   
   public class FishPopup extends Popup
   {
      
      private var _pages:Vector.<Entity> = new Vector.<Entity>();
      
      private var _events:DeepDive1Events;
      
      public function FishPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight - 150);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/deepDive1/shared/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["ledgerPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         var c:int = 0;
         var bmw:BitmapWrapper = null;
         super.screen = super.getAsset("ledgerPopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.loaded();
         initEntities();
         initCompletions();
         for(c = 1; c <= 5; )
         {
            bmw = this.convertToBitmapSprite(Sprite(super.screen.content["page" + c]["page"]),super.screen.content["page" + c],true);
            bmw.bitmap.smoothing = true;
            c++;
         }
      }
      
      private function initCompletions() : void
      {
         if(!super.shellApi.checkEvent("angler_captured"))
         {
            super.screen.content.page1.page.photo.visible = false;
            super.screen.content.page1.page.complete.visible = false;
         }
         if(!super.shellApi.checkEvent("barreleye_captured"))
         {
            super.screen.content.page2.page.photo.visible = false;
            super.screen.content.page2.page.complete.visible = false;
         }
         if(!super.shellApi.checkEvent("cuttlefish_captured"))
         {
            super.screen.content.page3.page.photo.visible = false;
            super.screen.content.page3.page.complete.visible = false;
         }
         if(!super.shellApi.checkEvent("seadragon_captured"))
         {
            super.screen.content.page4.page.photo.visible = false;
            super.screen.content.page4.page.complete.visible = false;
         }
         if(!super.shellApi.checkEvent("stonefish_captured"))
         {
            super.screen.content.page5.page.photo.visible = false;
            super.screen.content.page5.page.complete.visible = false;
         }
      }
      
      private function initEntities() : void
      {
         var c:int = 0;
         var pageEntity:Entity = null;
         for(c = 1; c <= 5; )
         {
            pageEntity = new Entity();
            pageEntity.add(new Display(super.screen.content["page" + c]));
            pageEntity.add(new Tween());
            ButtonCreator.assignButtonEntity(pageEntity,super.screen.content["page" + c],this,onPage);
            _pages.push(pageEntity);
            super.addEntity(pageEntity);
            c++;
         }
      }
      
      private function onPage($entity:*) : void
      {
         var selectIndex:* = 0;
         var c:* = 0;
         var d:int = 0;
         super.screen.content.setChildIndex(Display($entity.get(Display)).displayObject,super.screen.content.numChildren - 1);
         for(c = 0; c < _pages.length; )
         {
            if(_pages[c] == $entity)
            {
               selectIndex = c;
               break;
            }
            c++;
         }
         c = selectIndex;
         d = 2;
         while(c > 0)
         {
            c--;
            super.screen.content.setChildIndex(Display(_pages[c].get(Display)).displayObject,super.screen.content.numChildren - d);
            d++;
         }
         c = selectIndex;
         while(c < 4)
         {
            c++;
            super.screen.content.setChildIndex(Display(_pages[c].get(Display)).displayObject,super.screen.content.numChildren - d);
            d++;
         }
         var tween:Tween = $entity.get(Tween);
         Display($entity.get(Display)).displayObject.scaleX = 1.04;
         Display($entity.get(Display)).displayObject.scaleY = 1.04;
         tween.to(Display($entity.get(Display)).displayObject,0.3,{
            "scaleX":1,
            "scaleY":1
         });
      }
   }
}

