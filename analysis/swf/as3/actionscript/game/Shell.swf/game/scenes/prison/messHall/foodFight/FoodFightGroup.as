package game.scenes.prison.messHall.foodFight
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.data.display.SharedBitmapData;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Hazard;
   import game.components.hit.ValidHit;
   import game.data.TimedEvent;
   import game.managers.EntityPool;
   import game.systems.hit.HazardHitSystem;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class FoodFightGroup extends Group
   {
      
      public static const GROUP_ID:String = "foodFightGroup";
      
      private var _container:DisplayObjectContainer;
      
      public var foodReady:Signal;
      
      private var foodPool:EntityPool;
      
      private const poolsize:int = 10;
      
      private var spawmDelay:Number = 0.3;
      
      private var shotTimer:TimedEvent;
      
      private var spawnX:Number = 2400;
      
      private var spawnYMin:Number = 512;
      
      private var spawnYMax:Number = 1050;
      
      private var startedFoodFight:Boolean = false;
      
      private var hazardsEnabled:Boolean = true;
      
      private var foodAsset:MovieClip;
      
      private var ignoredHits:Array;
      
      public function FoodFightGroup(container:DisplayObjectContainer, spawnX:Number = 2400, spawnYMin:Number = 512, spawnYMax:Number = 1050, ingoredHits:Array = null)
      {
         super();
         _container = container;
         this.id = "foodFightGroup";
         foodReady = new Signal();
         this.ignoredHits = ingoredHits;
      }
      
      public function foodFightRunning() : Boolean
      {
         return startedFoodFight;
      }
      
      override public function added() : void
      {
         shellApi = parent.shellApi;
         super.addSystem(new HazardHitSystem(),2);
         shellApi.loadFile(shellApi.assetPrefix + "scenes/prison/messHall/potato.swf",setupPotatos);
         foodReady.dispatch();
         super.added();
      }
      
      private function setupPotatos(asset:MovieClip) : void
      {
         var bitData:SharedBitmapData = null;
         var i:int = 0;
         var bitmapedAsset:Sprite = null;
         var food:Entity = null;
         var comp:FlyingFood = null;
         var validHits:ValidHit = null;
         var j:int = 0;
         foodPool = new EntityPool();
         foodPool.setSize("food",10);
         foodAsset = asset["flyingPotato"];
         bitData = BitmapUtils.createBitmapData(foodAsset,1);
         for(i = 0; i < 10; )
         {
            bitmapedAsset = BitmapUtils.createBitmapSprite(foodAsset,1,null,true,0,bitData);
            food = EntityUtils.createMovingEntity(this,bitmapedAsset,_container);
            food.add(new Id("food" + i));
            food.add(new WallCollider());
            food.add(new BitmapCollider());
            food.add(new CurrentHit());
            EntityUtils.position(food,240 + i * 14,1200);
            makeHazard(food);
            comp = new FlyingFood();
            food.add(comp);
            food.add(new Sleep(false,true));
            Display(food.get(Display)).visible = false;
            validHits = new ValidHit();
            for(j = 0; j < ignoredHits.length; )
            {
               validHits.setHitValidState(ignoredHits[j],true);
               validHits.inverse = true;
               j++;
            }
            food.add(validHits);
            foodPool.release(food,"food");
            i++;
         }
      }
      
      public function startFoodFight(hazardsEnabled:Boolean = true) : void
      {
         this.hazardsEnabled = hazardsEnabled;
         if(!startedFoodFight)
         {
            startedFoodFight = true;
            shotTimer = SceneUtil.addTimedEvent(this,new TimedEvent(spawmDelay,1,firePotato),"food_timer");
         }
      }
      
      public function stopFight(... p) : void
      {
         var i:int = 0;
         if(shotTimer)
         {
            shotTimer.stop();
         }
         var pool:Vector.<Entity> = foodPool.getPool("food");
         for(i = 0; i < pool.length; )
         {
            pool[i].get(FlyingFood).flying = false;
            killPotato(pool[i]);
            i++;
         }
         startedFoodFight = false;
      }
      
      private function firePotato(... p) : void
      {
         var tater:Entity = null;
         var target:Point = null;
         var velocity:Point = null;
         var comp:FlyingFood = null;
         var motion:Motion = null;
         if(startedFoodFight)
         {
            tater = foodPool.request("food");
            if(tater)
            {
               trace("tater requested::Recieved: " + tater.get(Id).id);
               target = new Point();
               velocity = new Point();
               comp = tater.get(FlyingFood);
               motion = tater.get(Motion);
               if(hazardsEnabled)
               {
                  makeHazard(tater);
               }
               comp.flying = true;
               Display(tater.get(Display)).visible = true;
               target.x = spawnX;
               target.y = GeomUtils.randomInRange(spawnYMin,spawnYMax);
               EntityUtils.position(tater,target.x,target.y);
               motion.velocity.x = comp.flySpeed;
               motion.acceleration.y = comp.gravity;
               motion.rotationVelocity = GeomUtils.randomInRange(-60,60);
               if(comp.killTimer)
               {
                  comp.killTimer.stop();
               }
               comp.killTimer = SceneUtil.addTimedEvent(this,new TimedEvent(comp.lifetime,1,Command.create(killPotato,tater)),"kill");
            }
            else
            {
               trace("tater requested::Recieved: FAIL");
            }
            if(shotTimer)
            {
               shotTimer.stop();
            }
            shotTimer = SceneUtil.addTimedEvent(this,new TimedEvent(spawmDelay,1,firePotato),"food_timer");
         }
      }
      
      private function killPotato(tater:Entity, hitTarget:Entity = null) : void
      {
         foodPool.release(tater,"food");
         tater.get(FlyingFood).flying = false;
         Display(tater.get(Display)).visible = false;
         Motion(tater.get(Motion)).zeroMotion();
         Motion(tater.get(Motion)).zeroAcceleration();
         tater.remove(Hazard);
         EntityUtils.position(tater,-200,-200);
      }
      
      public function throwSingleFood(thrower:Entity, targetent:Entity, faceRight:Boolean = true) : void
      {
         var start:Point = null;
         var target:Point = null;
         var comp:FlyingFood = null;
         var tater:Entity = foodPool.request("food");
         if(tater)
         {
            start = EntityUtils.getPosition(thrower);
            target = EntityUtils.getPosition(targetent);
            comp = tater.get(FlyingFood);
            EntityUtils.position(tater,start.x,start.y);
            Display(tater.get(Display)).visible = true;
            TweenUtils.entityTo(tater,Spatial,0.3,{
               "x":target.x,
               "y":target.y,
               "onComplete":Command.create(killPotato,tater,targetent)
            });
            if(comp.killTimer)
            {
               comp.killTimer.stop();
            }
         }
      }
      
      private function makeHazard(entity:Entity) : void
      {
         var hit:Hazard = new Hazard();
         hit.velocity = new Point(600,-200);
         hit.coolDown = 0.5;
         hit.interval = 0.1;
         hit.velocityByHitAngle = true;
         hit.slipThrough = false;
         hit.boundingBoxOverlapHitTest = true;
         entity.add(hit);
      }
   }
}

