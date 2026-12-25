package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.BevelFilter;
   import game.components.motion.FollowTarget;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.motion.FollowTargetSystem;
   
   public class AddStars extends SpecialAbility
   {
      
      public var _xOffset:Number = 0;
      
      public var _yOffset:Number = 0;
      
      private var clip:MovieClip = new MovieClip();
      
      private var starsEntity:Entity;
      
      private var aStars:Array = [];
      
      public function AddStars()
      {
         super();
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.group.removeEntity(starsEntity);
         clip.removeEventListener("enterFrame",updateStars);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive)
         {
            addStars();
         }
      }
      
      private function addStars() : void
      {
         var holderMC:MovieClip = null;
         var playerSpatial:Spatial = null;
         var followTarget:FollowTarget = null;
         var angleIncrement:Number = NaN;
         var ninety:Number = NaN;
         var starRadius:Number = NaN;
         var numStars:Number = NaN;
         var u:uint = 0;
         var sSprite:Sprite = null;
         var i:int = 0;
         var radius:Number = NaN;
         var px:Number = NaN;
         var py:Number = NaN;
         var bF:BevelFilter = null;
         if(starsEntity == null)
         {
            super.entity.get(Display).container.addChild(clip);
            holderMC = new MovieClip();
            holderMC.y = -18;
            clip.addChild(holderMC);
            starsEntity = new Entity();
            starsEntity.add(new Display(clip,super.entity.get(Display).container));
            playerSpatial = super.entity.get(Spatial);
            followTarget = new FollowTarget();
            followTarget.target = playerSpatial;
            followTarget.rate = 1;
            starsEntity.add(followTarget);
            if(!super.group.getSystem(FollowTargetSystem))
            {
               super.group.addSystem(new FollowTargetSystem(),10);
            }
            starsEntity.add(new Spatial(playerSpatial.x + _xOffset,playerSpatial.y + _yOffset));
            angleIncrement = 0.6283185307179586;
            ninety = 1.5707963267948966;
            starRadius = 12;
            numStars = 10;
            for(u = 0; u < numStars; )
            {
               aStars[u] = new MovieClip();
               sSprite = new Sprite();
               sSprite.graphics.lineStyle(1,0);
               sSprite.graphics.moveTo(starRadius,0);
               sSprite.graphics.beginFill(16777215);
               for(i = 0; i <= 10; )
               {
                  radius = i % 2 > 0 ? starRadius : starRadius * 0.5;
                  px = Math.cos(ninety + angleIncrement * i) * radius;
                  py = Math.sin(ninety + angleIncrement * i) * radius;
                  if(i == 0)
                  {
                     sSprite.graphics.moveTo(px,py);
                  }
                  sSprite.graphics.lineTo(px,py);
                  i++;
               }
               sSprite.graphics.endFill();
               aStars[u].addChild(sSprite);
               aStars[u].orbitRadius = 75;
               aStars[u].angle = 2 * 3.141592653589793 * (u / numStars);
               aStars[u].angleSpeed = 0.05;
               aStars[u].x = aStars[u].orbitRadius * Math.cos(aStars[u].angle);
               aStars[u].y = aStars[u].orbitRadius * Math.sin(aStars[u].angle);
               holderMC.addChild(aStars[u]);
               u++;
            }
            bF = new BevelFilter(3,45,16777215);
            clip.filters = [bF];
            clip.alpha = 0.7;
            clip.y = -45;
         }
         super.group.addEntity(starsEntity);
         clip.addEventListener("enterFrame",updateStars);
      }
      
      private function updateStars(e:Event) : void
      {
         var u:uint = 0;
         var starMC:MovieClip = null;
         for(u = 0; u < aStars.length; )
         {
            starMC = aStars[u];
            starMC.angle += starMC.angleSpeed;
            starMC.x = starMC.orbitRadius * Math.cos(starMC.angle);
            starMC.y = starMC.orbitRadius * Math.sin(starMC.angle);
            u++;
         }
      }
   }
}

