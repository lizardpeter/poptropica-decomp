package game.scenes.mocktropica.megaFightingBots.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import com.greensock.TimelineMax;
   import com.greensock.TweenLite;
   import flash.geom.Point;
   import game.data.TimedEvent;
   import game.scenes.mocktropica.megaFightingBots.particles.DustParticles;
   
   public class ArenaRobot extends Component
   {
      
      public var stage1Robot:Object = {
         "hitPoints":150,
         "energyPoints":120,
         "speed":0.5,
         "strength":1,
         "aggression":0
      };
      
      public var stage2Robot:Object = {
         "hitPoints":160,
         "energyPoints":130,
         "speed":0.5,
         "strength":1,
         "aggression":0.2
      };
      
      public var stage3Robot:Object = {
         "hitPoints":170,
         "energyPoints":130,
         "speed":0.4,
         "strength":1.2,
         "aggression":0.4
      };
      
      public var stage4Robot:Object = {
         "hitPoints":180,
         "energyPoints":140,
         "speed":0.4,
         "strength":1.2,
         "aggression":0.4
      };
      
      public var stage5Robot:Object = {
         "hitPoints":200,
         "energyPoints":150,
         "speed":0.4,
         "strength":1.4,
         "aggression":0.6
      };
      
      public var moveCoord:Point;
      
      public var hitCoord:Point;
      
      public var path:Array;
      
      public var maxHitPoints:Number;
      
      public var hitPoints:Number;
      
      public var maxEnergyPoints:Number;
      
      public var energyPoints:Number;
      
      public var speed:Number;
      
      public var strength:Number;
      
      public var aggression:Number;
      
      public var lost:Boolean = false;
      
      public var win:Boolean = false;
      
      public var wins:int = 0;
      
      public var moveTween:TweenLite;
      
      public var colorTimeline:TimelineMax;
      
      public var moving:Boolean = false;
      
      public var charging:Boolean = false;
      
      public var stunned:Boolean = false;
      
      public var stunTimerEvent:TimedEvent;
      
      public var energyExhausted:Boolean = false;
      
      public var atDestination:Boolean = true;
      
      public var currentFaceDir:String = null;
      
      public var chargeDir:String = null;
      
      public var knockDir:String = null;
      
      public var savedDir:String = null;
      
      public var dustEmitter:DustParticles;
      
      public var dustEntity:Entity;
      
      public var playerRobot:Boolean = false;
      
      public var frontEntity:Entity;
      
      public var backEntity:Entity;
      
      public var leftEntity:Entity;
      
      public var rightEntity:Entity;
      
      public var currentFaceEntity:Entity;
      
      public var initted:Boolean = false;
      
      public var currentAnimation:String = "idle";
      
      public var startPoint:Point;
      
      public var freeze:Boolean = true;
      
      public var easyMode:Boolean = false;
      
      public var body:int = 1;
      
      public var legs:int = 1;
      
      public var arms:int = 1;
      
      public var mood:int = 1;
      
      public function ArenaRobot($startGridIndex:Point, $hitPoints:int = 100, $energyPoints:int = 110, $speed:Number = 0.5, $strength:Number = 1)
      {
         super();
         moveCoord = $startGridIndex;
         path = [[moveCoord.y,moveCoord.x]];
         startPoint = moveCoord;
         hitPoints = maxHitPoints = $hitPoints;
         energyPoints = maxEnergyPoints = $energyPoints;
         speed = $speed;
         strength = $strength;
      }
      
      public function newRobotStage($stage:int) : void
      {
         if(!easyMode)
         {
            maxHitPoints = hitPoints = this["stage" + $stage + "Robot"].hitPoints * 0.75;
         }
         else
         {
            maxHitPoints = hitPoints = this["stage" + $stage + "Robot"].hitPoints * 0.3;
         }
         maxEnergyPoints = energyPoints = this["stage" + $stage + "Robot"].energyPoints * 0.6;
         speed = this["stage" + $stage + "Robot"].speed;
         strength = this["stage" + $stage + "Robot"].strength * 0.6;
         aggression = this["stage" + $stage + "Robot"].aggression;
         body = $stage + 1;
         arms = $stage + 1;
         legs = $stage + 1;
      }
   }
}

