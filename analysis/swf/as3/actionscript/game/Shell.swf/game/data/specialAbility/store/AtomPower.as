package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.group.DisplayGroup;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.filters.BlurFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.motion.WaveMotion;
   import game.components.render.DisplayFilter;
   import game.data.WaveMotionData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.render.DisplayFilterSystem;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class AtomPower extends SpecialAbility
   {
      
      private var ballsEntity:Entity;
      
      private var atomicField:Entity;
      
      public function AtomPower()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var filter:DisplayFilter = null;
         var display:DisplayObjectContainer = null;
         var ballsSprite:Sprite = null;
         var playerSpatial:Spatial = null;
         var followTarget:FollowTarget = null;
         var index:uint = 0;
         var shape:Shape = null;
         var bounds:Rectangle = null;
         var sprite:Sprite = null;
         var bitmap:Bitmap = null;
         var bitmapData:BitmapData = null;
         var ball:Entity = null;
         var wave:WaveMotion = null;
         var radians:Number = NaN;
         var rate:Number = NaN;
         if(!super.data.isActive)
         {
            this.data.isActive = true;
            this.group.addSystem(new DisplayFilterSystem());
            this.group.addSystem(new WaveMotionSystem());
            this.group.addSystem(new FollowTargetSystem());
            filter = new DisplayFilter();
            filter.inflate.setTo(10,10);
            filter.filters.push(new GlowFilter(65280,1,100,100,0.8,1,true));
            filter.filters.push(new GlowFilter(65280,1,20,20,1));
            filter.filters.push(new GlowFilter(16776960,1,6,6,4,1,true));
            node.entity.add(filter);
            display = Display(node.entity.get(Display)).displayObject;
            ballsSprite = new Sprite();
            ballsSprite.mouseChildren = false;
            ballsSprite.mouseEnabled = false;
            ballsEntity = EntityUtils.createSpatialEntity(node.entity.group,ballsSprite,display.parent);
            playerSpatial = node.entity.get(Spatial);
            followTarget = new FollowTarget();
            followTarget.target = playerSpatial;
            followTarget.rate = 1;
            ballsEntity.add(followTarget);
            for(index = 1; index <= 3; )
            {
               shape = new Shape();
               ballsSprite.addChild(shape);
               shape.graphics.beginFill(6749952);
               shape.graphics.drawCircle(0,0,7);
               shape.graphics.endFill();
               bounds = shape.getBounds(shape);
               bounds.inflate(20,20);
               sprite = DisplayGroup(node.entity.group).createBitmapSprite(shape,1,bounds);
               sprite.mouseChildren = false;
               sprite.mouseEnabled = false;
               bitmap = sprite.getChildAt(0) as Bitmap;
               bitmapData = bitmap.bitmapData;
               bitmapData.applyFilter(bitmapData,bitmapData.rect,new Point(),new GlowFilter(65280,1,100,100,0.8,1,true));
               bitmapData.applyFilter(bitmapData,bitmapData.rect,new Point(),new GlowFilter(65280,1,20,20,1));
               bitmapData.applyFilter(bitmapData,bitmapData.rect,new Point(),new GlowFilter(16776960,1,6,6,4,1,true));
               bitmapData.applyFilter(bitmapData,bitmapData.rect,new Point(),new BlurFilter(3,3,3));
               ball = EntityUtils.createSpatialEntity(node.entity.group,sprite,ballsSprite);
               ball.add(new SpatialAddition());
               ball.add(new Id("ball" + index));
               ball.add(new Sleep());
               EntityUtils.addParentChild(ball,ballsEntity);
               wave = new WaveMotion();
               radians = index / 3 * (3.141592653589793 * 2);
               rate = 2 + index * 2;
               wave.add(new WaveMotionData("x",70 * Math.cos(radians),rate,"sin",radians,true));
               wave.add(new WaveMotionData("y",70 * Math.sin(radians),rate,"sin",radians,true));
               wave.add(new WaveMotionData("scaleX",0.3,2,"sin",0,true));
               wave.add(new WaveMotionData("scaleY",0.3,2,"sin",0,true));
               ball.add(wave);
               index++;
            }
            this.shellApi.loadFile(this.shellApi.assetPrefix + "specialAbility/objects/atomicField.swf",atomicFieldLoaded);
         }
      }
      
      private function atomicFieldLoaded(clip:MovieClip) : void
      {
         var container:DisplayObjectContainer = null;
         var playerSpatial:Spatial = null;
         var followTarget:FollowTarget = null;
         if(this.data.isActive)
         {
            if(clip)
            {
               container = Display(this.entity.get(Display)).displayObject.parent;
               container.addChild(clip);
               atomicField = EntityUtils.createSpatialEntity(this.group,clip);
               TimelineUtils.convertClip(clip,this.group,atomicField);
               atomicField.remove(Sleep);
               playerSpatial = super.entity.get(Spatial);
               followTarget = new FollowTarget();
               followTarget.target = playerSpatial;
               followTarget.rate = 1;
               followTarget.offset = new Point(0,-10);
               atomicField.add(followTarget);
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var index:uint = 0;
         var ball:Entity = null;
         var wave:WaveMotion = null;
         var magnitude:Number = NaN;
         var dataX:WaveMotionData = null;
         var dataY:WaveMotionData = null;
         var radians:Number = NaN;
         for(index = 1; index <= 3; )
         {
            ball = EntityUtils.getChildById(ballsEntity,"ball" + index);
            if(ball)
            {
               wave = ball.get(WaveMotion);
               if(wave)
               {
                  dataX = wave.dataForProperty("x");
                  dataY = wave.dataForProperty("y");
                  radians = Math.atan2(dataY.magnitude,dataX.magnitude);
                  radians += time;
                  dataX.magnitude = 70 * Math.cos(radians);
                  dataY.magnitude = 70 * Math.sin(radians);
               }
            }
            index++;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         node.entity.remove(DisplayFilter);
         super.group.removeEntity(ballsEntity);
         super.group.removeEntity(atomicField);
         ballsEntity = null;
         atomicField = null;
      }
   }
}

