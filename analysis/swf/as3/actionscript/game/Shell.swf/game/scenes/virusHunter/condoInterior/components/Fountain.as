package game.scenes.virusHunter.condoInterior.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.scenes.virusHunter.condoInterior.classes.Droplet;
   
   public class Fountain extends Component
   {
      
      private var RAD_PER_DEG:Number = 57.29577951308232;
      
      private var baseAngle:Number = -130 * RAD_PER_DEG;
      
      public var isOn:Boolean = false;
      
      public var myEntity:Entity;
      
      private var drops:Vector.<Droplet>;
      
      private var yMax:Number = 90;
      
      private var dropBitmap:BitmapData;
      
      private var container:Sprite;
      
      private var rate:int = 2;
      
      private var timer:int = 0;
      
      public function Fountain(container:Sprite, owner:Entity, dropAsset:MovieClip)
      {
         super();
         this.myEntity = owner;
         this.container = container;
         initBitmap(dropAsset);
         drops = new Vector.<Droplet>();
      }
      
      public function turnOn(fountEntity:Entity) : void
      {
         isOn = true;
         var updater:SimpleUpdater = myEntity.get(SimpleUpdater) as SimpleUpdater;
         if(updater == null)
         {
            return;
         }
         updater.paused = false;
      }
      
      public function turnOff(fountEntity:Entity) : void
      {
         isOn = false;
      }
      
      public function update(time:Number) : void
      {
         var updater:SimpleUpdater = null;
         var drop:Droplet = null;
         var i:int = 0;
         if(isOn)
         {
            if(++timer > rate)
            {
               timer = 0;
               makeDrop();
            }
         }
         else if(drops.length == 0)
         {
            updater = myEntity.get(SimpleUpdater) as SimpleUpdater;
            if(updater == null)
            {
               return;
            }
            updater.paused = true;
         }
         for(i = drops.length - 1; i >= 0; )
         {
            drop = drops[i];
            if(drop.update() == true)
            {
               container.removeChild(drop);
               drops[i] = drops[drops.length - 1];
               drops.pop();
            }
            else if(drop.mode == Droplet.DROPLET && drop.y > yMax)
            {
               drop.makeRipple();
            }
            i--;
         }
      }
      
      private function makeDrop() : void
      {
         var drop:Droplet = new Droplet(dropBitmap);
         drop.x = 0;
         drop.y = 0;
         drop.rotation = -130;
         drop.vx = (6 + 2 * Math.random()) * Math.cos(baseAngle);
         drop.vy = (14 + 2 * Math.random()) * Math.sin(baseAngle);
         drop.scaleX = drop.scaleY = drop.alpha = 0.5 + 0.5 * Math.random();
         drops.push(drop);
         container.addChild(drop);
      }
      
      private function initBitmap(dropAsset:MovieClip) : void
      {
         dropBitmap = new BitmapData(dropAsset.width,dropAsset.height,true,0);
         dropBitmap.draw(dropAsset);
      }
   }
}

