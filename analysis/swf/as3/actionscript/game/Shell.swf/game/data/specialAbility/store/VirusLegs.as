package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.VelocityListener;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.motion.VelocityListenerSystem;
   import game.util.CharUtils;
   
   public class VirusLegs extends SpecialAbility
   {
      
      private var partEntity:Entity;
      
      private var partClip:MovieClip;
      
      private var _angle:Number = 0;
      
      private var baseAngles:Object = {
         "leg0":-80,
         "leg1":-100,
         "leg2":-80,
         "leg3":-100,
         "claw0":30,
         "claw1":150,
         "claw2":30,
         "claw3":150
      };
      
      public function VirusLegs()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var velocityListener:VelocityListener = null;
         super.init(node);
         partEntity = CharUtils.getPart(node.entity,"overshirt");
         partClip = MovieClip(partEntity.get(Display).displayObject);
         if(!node.entity.get(VelocityListener))
         {
            velocityListener = new VelocityListener(velocityUpdate,true);
            node.entity.add(velocityListener);
         }
         if(!group.getSystem(VelocityListenerSystem))
         {
            group.addSystem(new VelocityListenerSystem());
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         node.entity.remove(VelocityListener);
      }
      
      public function velocityUpdate(velocityPoint:Point) : void
      {
         var i:Number = NaN;
         var vAngle:Number = NaN;
         var vRotation:Number = NaN;
         var vLift:Number = NaN;
         var vLeg:MovieClip = null;
         var hinge:MovieClip = null;
         var vPoint:Point = null;
         var vClaw:MovieClip = null;
         var vOffset:Number = NaN;
         var speed:Number = velocityPoint.x / 80;
         _angle -= 4.5 * speed;
         if(speed)
         {
            for(i = 0; i < 4; )
            {
               vAngle = (_angle - i * 90) * 3.141592653589793 / 180;
               vRotation = 20 * Math.sin(vAngle);
               vLift = 40 * Math.cos(vAngle);
               vLeg = MovieClip(partClip.getChildByName("leg" + i));
               vLeg.rotation = baseAngles["leg" + i] + vRotation;
               hinge = MovieClip(vLeg.getChildByName("hinge"));
               vPoint = new Point(0,0);
               vPoint = hinge.localToGlobal(vPoint);
               vPoint = partClip.globalToLocal(vPoint);
               vClaw = MovieClip(partClip.getChildByName("claw" + i));
               vClaw.x = vPoint.x;
               vClaw.y = vPoint.y;
               vOffset = i % 2 * 2;
               if(speed < 0 && vLift < 0)
               {
                  vRotation += (1 - vOffset) * vLift;
               }
               else if(speed > 0 && vLift > 0)
               {
                  vRotation += (vOffset - 1) * vLift;
               }
               vClaw.rotation = baseAngles["claw" + i] - vRotation;
               i++;
            }
         }
      }
   }
}

