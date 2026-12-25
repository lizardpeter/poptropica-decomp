package game.scenes.carnival.shared.ferrisWheel
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.creators.scene.HitCreator;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisArm;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisAxle;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisSwing;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisWheel;
   import game.scenes.carnival.shared.ferrisWheel.components.RotationTarget;
   import game.scenes.carnival.shared.ferrisWheel.components.StickToEntity;
   import game.scenes.carnival.shared.ferrisWheel.components.StickyPlatform;
   import game.scenes.carnival.shared.ferrisWheel.systems.FerrisWheelSystem;
   import game.scenes.carnival.shared.ferrisWheel.systems.RotationTargetSystem;
   import game.scenes.carnival.shared.ferrisWheel.systems.StickToEntitySystem;
   import game.scenes.carnival.shared.ferrisWheel.systems.StickyPlatformSystem;
   import game.util.DisplayUtils;
   
   public class FerrisWheelGroup extends Group
   {
      
      private var swings:Vector.<Entity>;
      
      private var platforms:Vector.<Entity>;
      
      private var topPlats:Vector.<Entity>;
      
      private var wheel:Entity;
      
      private var hitCreator:HitCreator;
      
      private var axle:FerrisAxle;
      
      public var bitmapArms:Boolean = true;
      
      private var parentClip:DisplayObjectContainer;
      
      public function FerrisWheelGroup()
      {
         super();
         this.id = "ferrisGroup";
      }
      
      public function start() : void
      {
         this.addSystem(new FerrisWheelSystem(),3);
         this.addSystem(new RotationTargetSystem(),1);
         this.addSystem(new StickToEntitySystem(),3);
         this.addSystem(new StickyPlatformSystem(),15);
         this.hitCreator = null;
      }
      
      public function beginCreate(parentClip:MovieClip, centerClip:DisplayObjectContainer, deg_per_sec:Number) : void
      {
         this.parentClip = parentClip;
         centerClip = DisplayUtils.convertToBitmapSprite(centerClip).sprite;
         this.createFerrisWheel(centerClip.x,centerClip.y,deg_per_sec * 3.141592653589793 / 180);
         this.hitCreator = new HitCreator();
      }
      
      public function getSwings() : Vector.<Entity>
      {
         return this.swings;
      }
      
      public function getSwing(i:int) : Entity
      {
         return this.swings[i];
      }
      
      public function getPlatform(platIndex:int) : Entity
      {
         return this.platforms[platIndex];
      }
      
      public function addArms(armPrefix:String = "ferrisArm", useBitmap:Boolean = true, armHitPrefix:String = "armPlat") : void
      {
         var bitmapData:BitmapData = null;
         var bounds:Rectangle = null;
         var i:int = 0;
         var clip:MovieClip = parentClip[armPrefix + i];
         if(clip == null)
         {
            return;
         }
         if(useBitmap)
         {
            bitmapData = createBitmap(clip);
            bounds = clip.getBounds(clip);
         }
         while(clip)
         {
            if(useBitmap)
            {
               this.createArm(this.replaceWithBitmap(clip,bitmapData,bounds),parentClip[armHitPrefix + i]);
            }
            else
            {
               this.createArm(clip,parentClip[armHitPrefix + i]);
            }
            i++;
            clip = parentClip[armPrefix + i];
         }
      }
      
      public function addSwings(swingPrefix:String = "ferrisSeat", useBitmap:Boolean = true, hitPrefix:String = "seatPlat", topHitPrefix:String = "topPlat") : void
      {
         var bitmapData:BitmapData = null;
         var bounds:Rectangle = null;
         var i:int = 0;
         var clip:MovieClip = parentClip[swingPrefix + i];
         if(clip == null)
         {
            return;
         }
         if(useBitmap)
         {
            bitmapData = createBitmap(clip);
            bounds = clip.getBounds(clip);
         }
         this.swings = new Vector.<Entity>();
         this.platforms = new Vector.<Entity>();
         this.topPlats = new Vector.<Entity>();
         while(clip)
         {
            if(useBitmap)
            {
               this.createSwing(this.replaceWithBitmap(clip,bitmapData,bounds),parentClip[hitPrefix + i],parentClip[topHitPrefix + i]);
            }
            else
            {
               this.createSwing(clip,parentClip[hitPrefix + i],parentClip[topHitPrefix + i]);
            }
            i++;
            clip = parentClip[swingPrefix + i];
         }
      }
      
      public function createFerrisWheel(x:Number, y:Number, rad_per_sec:Number) : void
      {
         this.axle = new FerrisAxle(x,y,0);
         var motion:Motion = new Motion();
         motion.rotationVelocity = rad_per_sec * (180 / 3.141592653589793);
         var target:RotationTarget = new RotationTarget();
         target.enabled = false;
         var sp:Spatial = new Spatial(x,y);
         sp._rotation = 0;
         var e:Entity = this.wheel = new Entity().add(this.axle,FerrisAxle).add(sp,Spatial).add(new Display(new Sprite()),Display).add(new FerrisWheel(),FerrisWheel).add(target,RotationTarget).add(motion,Motion);
         this.addEntity(e);
      }
      
      public function createArm(mc:DisplayObjectContainer, hitClip:MovieClip = null) : void
      {
         var hitEntity:Entity = null;
         var sleep:Sleep = null;
         var e:Entity = new Entity().add(new Spatial(mc.x,mc.y),Spatial).add(new Display(mc),Display).add(axle,FerrisAxle).add(new FerrisArm(),FerrisArm);
         super.addEntity(e);
         mc.mouseChildren = mc.mouseEnabled = false;
         if(hitClip)
         {
            hitEntity = hitCreator.createHit(hitClip,"platform",null,this);
            hitEntity.add(new StickyPlatform());
            hitEntity.add(new StickToEntity(e,hitClip.x - mc.x,hitClip.y - mc.y),StickToEntity);
            sleep = hitEntity.get(Sleep);
            if(sleep)
            {
               sleep.ignoreOffscreenSleep = true;
            }
         }
      }
      
      public function createSwing(mc:DisplayObjectContainer, bottomHit:MovieClip = null, topHit:MovieClip = null) : void
      {
         var swing:* = null;
         var hitEntity:Entity = null;
         var sleep:Sleep = null;
         mc.mouseChildren = mc.mouseEnabled = false;
         mc.parent.setChildIndex(mc,mc.parent.numChildren - 1);
         var e:Entity = new Entity().add(new Spatial(mc.x,mc.y),Spatial).add(new Display(mc),Display).add(axle,FerrisAxle).add(new Motion(),Motion).add(new FerrisSwing(),FerrisSwing);
         super.addEntity(e);
         this.swings.push(e);
         if(bottomHit)
         {
            hitEntity = hitCreator.createHit(bottomHit,"platform",null,this,false);
            hitEntity.add(new StickyPlatform());
            hitEntity.add(new StickToEntity(e,bottomHit.x - mc.x,bottomHit.y - mc.y),StickToEntity);
            sleep = hitEntity.get(Sleep);
            if(sleep)
            {
               sleep.ignoreOffscreenSleep = true;
            }
            this.platforms.push(hitEntity);
         }
         if(topHit)
         {
            hitEntity = hitCreator.createHit(topHit,"platform",null,this,false);
            hitEntity.add(new StickyPlatform());
            hitEntity.add(new StickToEntity(e,topHit.x - mc.x,topHit.y - mc.y),StickToEntity);
            sleep = hitEntity.get(Sleep);
            if(sleep)
            {
               sleep.ignoreOffscreenSleep = true;
            }
            this.topPlats.push(hitEntity);
         }
      }
      
      public function disablePlats() : void
      {
         var entity:Entity = null;
         for each(entity in platforms)
         {
            Sleep(entity.get(Sleep)).sleeping = true;
         }
         for each(entity in topPlats)
         {
            Sleep(entity.get(Sleep)).sleeping = true;
         }
      }
      
      public function restorePlats() : void
      {
         var entity:Entity = null;
         for each(entity in platforms)
         {
            Sleep(entity.get(Sleep)).sleeping = false;
         }
         for each(entity in topPlats)
         {
            Sleep(entity.get(Sleep)).sleeping = false;
         }
      }
      
      public function rotateTo(degrees:Number, onArrive:Function = null) : void
      {
         var target:RotationTarget = this.wheel.get(RotationTarget) as RotationTarget;
         target.rotateTo(degrees,onArrive);
      }
      
      public function changeAngularVelocity(deg_per_sec:Number) : void
      {
         var target:RotationTarget = this.wheel.get(RotationTarget) as RotationTarget;
         target.rotationVelocityTo(deg_per_sec);
      }
      
      public function setAngularVelocity(deg_per_sec:Number) : void
      {
         var motion:Motion = this.wheel.get(Motion) as Motion;
         motion.rotationVelocity = deg_per_sec;
      }
      
      public function getRotationVelocity() : Number
      {
         return (this.wheel.get(Motion) as Motion).rotationVelocity;
      }
      
      public function stop() : void
      {
         var target:RotationTarget = this.wheel.get(RotationTarget) as RotationTarget;
         target.rotationVelocity = 0;
         target.enabled = true;
      }
      
      public function getAxle() : FerrisAxle
      {
         return this.axle;
      }
      
      public function makeSlipperyPlatforms() : void
      {
         var i:int = 0;
         for(i = this.topPlats.length - 1; i >= 0; )
         {
            (this.topPlats[i].get(StickyPlatform) as StickyPlatform).motionFactorX = -0.1;
            i--;
         }
         for(i = this.platforms.length - 1; i >= 0; )
         {
            (this.platforms[i].get(StickyPlatform) as StickyPlatform).motionFactorX = -0.1;
            i--;
         }
      }
      
      private function createBitmap(clip:DisplayObject) : BitmapData
      {
         var saveRotate:Number = clip.rotation;
         clip.rotation = 0;
         var rect:Rectangle = clip.getBounds(clip);
         var bmd:BitmapData = new BitmapData(clip.width,clip.height,true,0);
         var mat:Matrix = new Matrix(1,0,0,1,-rect.left,-rect.top);
         bmd.draw(clip,mat,null,null,null,true);
         clip.rotation = saveRotate;
         return bmd;
      }
      
      private function replaceWithBitmap(clip:DisplayObject, bmd:BitmapData, bounds:Rectangle) : Sprite
      {
         var s:Sprite = new Sprite();
         s.name = clip.name;
         var bitmap:Bitmap = new Bitmap(bmd,"auto",true);
         bitmap.x = bounds.left;
         bitmap.y = bounds.top;
         s.transform = clip.transform;
         s.addChild(bitmap);
         var parent:DisplayObjectContainer = clip.parent;
         var ind:int = parent.getChildIndex(clip);
         parent.removeChildAt(ind);
         parent.addChildAt(s,ind);
         return s;
      }
      
      override public function destroy() : void
      {
         this.swings = null;
         this.platforms = null;
         this.topPlats = null;
         this.wheel = null;
      }
   }
}

