package game.scenes.lands.shared.ui
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class LoadingSpinner extends Sprite
   {
      
      private var inputMgr:InputManager;
      
      private var loadBitmap:Bitmap;
      
      private var spinRate:Number = 4;
      
      public function LoadingSpinner(uiGroup:LandUIGroup)
      {
         super();
         this.mouseChildren = this.mouseEnabled = false;
         this.loadBitmap = new Bitmap(uiGroup.loadingBitmap,"auto",true);
         this.loadBitmap.x = -this.loadBitmap.width / 2;
         this.loadBitmap.y = -this.loadBitmap.height / 2;
         this.addChild(this.loadBitmap);
         this.inputMgr = uiGroup.inputManager;
         this.inputMgr.addEventListener(this,"enterFrame",this.doUpdate);
      }
      
      public function doUpdate(e:Event) : void
      {
         this.rotation += this.spinRate;
      }
      
      public function destroy() : void
      {
         this.inputMgr.removeEventListener(this,"enterFrame",this.doUpdate);
         this.removeChild(this.loadBitmap);
         this.loadBitmap.bitmapData = null;
         this.loadBitmap = null;
         this.inputMgr = null;
      }
   }
}

