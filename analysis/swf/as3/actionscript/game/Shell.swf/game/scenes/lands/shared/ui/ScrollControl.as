package game.scenes.lands.shared.ui
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.systems.CameraSystem;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.ui.panes.LandPane;
   import game.scenes.virusHunter.condoInterior.components.SimpleUpdater;
   
   public class ScrollControl extends LandPane
   {
      
      private var _allowScroll:Boolean = false;
      
      private var _maxScrollSpeed:int = 160;
      
      private var _isScrolling:Boolean = false;
      
      private var scrollEntity:Entity;
      
      private var scrollSpatial:Spatial;
      
      private var isOpen:Boolean = false;
      
      private var scrollTime:Number = 0;
      
      private var scroll_dx:int;
      
      private var scroll_dy:int;
      
      private var scrollBounds:Rectangle;
      
      private var camera:CameraSystem;
      
      public function ScrollControl(pane:MovieClip, group:LandUIGroup)
      {
         super(pane,group,false);
         this.camera = group.getSystem(CameraSystem) as CameraSystem;
         this.scrollBounds = group.landGroup.sceneBounds;
         this.createScrollEntity();
      }
      
      public function get allowScroll() : Boolean
      {
         return this._allowScroll;
      }
      
      public function set allowScroll(b:Boolean) : void
      {
         this._allowScroll = b;
      }
      
      private function onKeyDown(e:KeyboardEvent) : void
      {
         var new_dx:int = 0;
         var new_dy:int = 0;
         var key:int = int(e.keyCode);
         if(key == 37)
         {
            new_dx = -1;
            new_dy = 0;
         }
         else if(key == 39)
         {
            new_dx = 1;
            new_dy = 0;
         }
         else if(key == 38)
         {
            new_dx = 0;
            new_dy = -1;
         }
         else
         {
            if(key != 40)
            {
               return;
            }
            new_dx = 0;
            new_dy = 1;
         }
         if(new_dx != this.scroll_dx || new_dy != this.scroll_dy)
         {
            this.scroll_dx = new_dx;
            this.scroll_dy = new_dy;
            this.scrollTime = 0;
         }
         this._isScrolling = true;
      }
      
      private function onKeyUp(e:KeyboardEvent) : void
      {
         var key:int = int(e.keyCode);
         if(key == 37 || key == 39 || key == 40 || key == 38)
         {
            this._isScrolling = false;
         }
      }
      
      private function doScroll(t:Number) : void
      {
         if(!this._isScrolling)
         {
            return;
         }
         this.scrollTime += t;
         if(this.scrollTime > 3)
         {
            this.scrollTime = 3;
         }
         if(this.scroll_dx != 0)
         {
            this.scrollSpatial.x += this.scroll_dx * (this.scrollTime / 3) * this._maxScrollSpeed;
            if(this.scrollSpatial.x < this.camera.viewportWidth / 2)
            {
               this.scrollSpatial.x = this.camera.viewportWidth / 2;
            }
            else if(this.scrollSpatial.x > this.camera.areaWidth - this.camera.viewportWidth / 2)
            {
               this.scrollSpatial.x = this.camera.areaWidth - this.camera.viewportWidth / 2;
            }
         }
         else
         {
            this.scrollSpatial.y += this.scroll_dy * (this.scrollTime / 3) * this._maxScrollSpeed;
            if(this.scrollSpatial.y < this.camera.viewportHeight / 2)
            {
               this.scrollSpatial.y = this.camera.viewportHeight / 2;
            }
            else if(this.scrollSpatial.y > this.camera.areaHeight - this.camera.viewportHeight / 2)
            {
               this.scrollSpatial.y = this.camera.areaHeight - this.camera.viewportHeight / 2;
            }
         }
      }
      
      private function scrollBtnUp(e:MouseEvent) : void
      {
         this._isScrolling = false;
      }
      
      override public function hide() : void
      {
         this._isScrolling = false;
         if(this.isOpen == false)
         {
            return;
         }
         this.isOpen = false;
         this.removeKeyListener(this.onKeyDown,this.onKeyUp);
         super.hide();
         (this.scrollEntity.get(SimpleUpdater) as SimpleUpdater).paused = true;
      }
      
      override public function show() : void
      {
         if(this.isOpen)
         {
            return;
         }
         this.isOpen = true;
         super.show();
         this.addKeyListener(this.onKeyDown,this.onKeyUp);
         (this.scrollEntity.get(SimpleUpdater) as SimpleUpdater).paused = false;
      }
      
      public function getScrollSpatial() : Spatial
      {
         return this.scrollSpatial;
      }
      
      public function getScrollEntity() : Entity
      {
         return this.scrollEntity;
      }
      
      private function createScrollEntity() : void
      {
         this.scrollSpatial = new Spatial(0,0);
         this.scrollEntity = new Entity().add(this.scrollSpatial,Spatial);
         var updater:SimpleUpdater = new SimpleUpdater(this.doScroll);
         updater.paused = true;
         this.scrollEntity.add(updater,SimpleUpdater);
         this.myGroup.addEntity(this.scrollEntity);
      }
   }
}

