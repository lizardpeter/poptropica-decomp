package game.scenes.lands.review
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Matrix;
   import game.scenes.lands.review.ui.InputPane;
   import game.scenes.lands.shared.components.InputManager;
   
   public class RealmDisplay extends InputPane
   {
      
      public const DEST_BITMAP_WIDTH:int = 960;
      
      public const DEST_BITMAP_HEIGHT:int = 1920;
      
      public const SCENES_PER_ROW:int = 4;
      
      public const SCENES_PER_COL:int = 16;
      
      public const DEST_BITMAP_COUNT:int = 2;
      
      public var SCENE_DISPLAY_HEIGHT:int;
      
      public var SCENE_DISPLAY_WIDTH:int;
      
      public var onSceneComplete:Function;
      
      public var onRealmComplete:Function;
      
      private var containers:Vector.<Bitmap>;
      
      private var bitmaps:Vector.<BitmapData>;
      
      private var mainContainer:Sprite;
      
      private var sceneDisplayIndex:int = 0;
      
      private var scroll_dy:int;
      
      private var scrolling:Boolean;
      
      public function RealmDisplay(input:InputManager, parent:DisplayObjectContainer)
      {
         super(null,input,false);
         this.mainContainer = new Sprite();
         parent.addChild(this.mainContainer);
         this.initBitmaps(this.mainContainer);
         this.SCENE_DISPLAY_WIDTH = 960 / 4;
         this.SCENE_DISPLAY_HEIGHT = Math.floor(1920 / (16 / 2));
         this.initInput();
      }
      
      public function clear() : void
      {
         var i:int = 0;
         for(i = this.bitmaps.length - 1; i >= 0; )
         {
            this.bitmaps[i].fillRect(this.bitmaps[i].rect,0);
            i--;
         }
         this.sceneDisplayIndex = 0;
         this.mainContainer.y = 0;
      }
      
      public function drawScene(sceneBitmap:BitmapData) : void
      {
         var row:int = this.sceneDisplayIndex / 4;
         var col:int = this.sceneDisplayIndex % 4;
         var scaleX:Number = this.SCENE_DISPLAY_WIDTH / sceneBitmap.width;
         var scaleY:Number = this.SCENE_DISPLAY_HEIGHT / sceneBitmap.height;
         var drawY:int = row * this.SCENE_DISPLAY_HEIGHT;
         var bitmapIndex:int = drawY / 1920;
         if(bitmapIndex >= this.bitmaps.length)
         {
            this.sceneDisplayIndex++;
            return;
         }
         drawY -= bitmapIndex * 1920;
         var mat:Matrix = new Matrix(scaleX,0,0,scaleY,col * this.SCENE_DISPLAY_WIDTH,drawY);
         this.bitmaps[bitmapIndex].draw(sceneBitmap,mat);
         this.sceneDisplayIndex++;
      }
      
      public function lock() : void
      {
         var i:int = 0;
         for(i = this.bitmaps.length - 1; i >= 0; )
         {
            this.bitmaps[i].lock();
            i--;
         }
      }
      
      public function unlock() : void
      {
         var i:int = 0;
         for(i = this.bitmaps.length - 1; i >= 0; )
         {
            this.bitmaps[i].unlock();
            i--;
         }
      }
      
      private function initBitmaps(parent:DisplayObjectContainer) : void
      {
         var bmd:BitmapData = null;
         var bm:Bitmap = null;
         var i:int = 0;
         this.bitmaps = new Vector.<BitmapData>(2);
         this.containers = new Vector.<Bitmap>(2);
         for(i = 0; i <= 2; )
         {
            bmd = new BitmapData(960,1920,false,0);
            bm = new Bitmap(bmd);
            parent.addChild(bm);
            bm.y = i * 1920;
            this.bitmaps[i] = bmd;
            this.containers[i] = bm;
            i++;
         }
      }
      
      private function initInput() : void
      {
         this.inputManager.addEventListener(this.mainContainer.stage,"keyDown",this.onKeyDown);
         this.inputManager.addEventListener(this.mainContainer.stage,"keyUp",this.onKeyUp);
      }
      
      private function onKeyDown(e:KeyboardEvent) : void
      {
         var k:uint = e.keyCode;
         if(k == 40)
         {
            this.scroll_dy = -32;
         }
         else if(k == 38)
         {
            this.scroll_dy = 32;
         }
         this.startScroll();
      }
      
      private function onKeyUp(e:KeyboardEvent) : void
      {
         var k:uint = e.keyCode;
         if(k == 40 || k == 38)
         {
            this.scroll_dy = 0;
         }
         if(this.scroll_dy == 0)
         {
            this.stopScroll();
         }
      }
      
      private function startScroll() : void
      {
         if(!this.scrolling)
         {
            this.inputManager.addEventListener(this.mainContainer,"enterFrame",this.doScroll);
            this.scrolling = true;
         }
      }
      
      private function stopScroll() : void
      {
         if(this.scrolling)
         {
            this.inputManager.removeEventListener(this.mainContainer,"enterFrame",this.doScroll);
            this.scrolling = false;
         }
      }
      
      private function doScroll(e:Event) : void
      {
         this.mainContainer.y += this.scroll_dy;
         if(this.mainContainer.y > 0)
         {
            this.mainContainer.y = 0;
         }
         else if(this.mainContainer.y < -this.mainContainer.height)
         {
            this.mainContainer.y = -this.mainContainer.height;
         }
      }
      
      override public function destroy() : void
      {
         var i:int = 0;
         super.destroy();
         this.stopScroll();
         this.inputManager.removeEventListener(this.mainContainer.stage,"keyDown",this.onKeyDown);
         this.inputManager.removeEventListener(this.mainContainer.stage,"keyUp",this.onKeyUp);
         if(this.mainContainer)
         {
            if(this.mainContainer.parent)
            {
               this.mainContainer.parent.removeChild(this.mainContainer);
            }
            this.mainContainer = null;
            for(i = 0; i < 2; )
            {
               this.bitmaps[i].dispose();
               i++;
            }
         }
      }
   }
}

