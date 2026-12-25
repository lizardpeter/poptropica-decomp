package game.scenes.virusHunter.pdcLab.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.ShellApi;
   import engine.components.Audio;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.components.hit.Wall;
   import game.scenes.virusHunter.pdcLab.components.SensorMC;
   import game.scenes.virusHunter.pdcLab.components.SensorTargetMC;
   import game.scenes.virusHunter.pdcLab.nodes.SensorsNode;
   
   public class SensorsSystem extends ListIteratingSystem
   {
      
      private var _openingWall:Entity;
      
      private var _container:DisplayObjectContainer;
      
      private var shellApi:ShellApi;
      
      public function SensorsSystem($container:DisplayObjectContainer)
      {
         _container = $container;
         super(SensorsNode,updateNode);
      }
      
      private function updateNode($node:SensorsNode, $time:Number) : void
      {
         var mc:MovieClip = null;
         var point:Point = null;
         var audioComponent:Audio = null;
         var trackedEntities:Vector.<Entity> = $node.sensors.trackedEntities;
         var sensors:Vector.<Entity> = $node.sensors.sensors;
         for each(var sensor:Entity in sensors)
         {
            for each(var entity:Entity in trackedEntities)
            {
               point = new Point(Spatial(entity.get(Spatial)).x,Spatial(entity.get(Spatial)).y);
               point = _container.localToGlobal(point);
               if(SensorMC(sensor.get(SensorMC)).mc.hitTestPoint(point.x,point.y))
               {
                  if(!SensorMC(sensor.get(SensorMC)).tripped)
                  {
                     if(SensorTargetMC(sensor.get(SensorTargetMC)).tripFuncName == null)
                     {
                        if(SensorMC(sensor.get(SensorMC)).locked == false)
                        {
                           mc = SensorTargetMC(sensor.get(SensorTargetMC)).mc;
                           mc.triggered = true;
                           mc.gotoAndPlay("Down");
                           mc.doorMech.openBlink.play();
                           switch(mc.name)
                           {
                              case "doorA":
                                 openWall($node.doorWalls.doorWalls[0],$time);
                                 break;
                              case "doorB":
                                 openWall($node.doorWalls.doorWalls[1],$time);
                                 break;
                              case "doorC":
                                 openWall($node.doorWalls.doorWalls[2],$time);
                           }
                        }
                        else
                        {
                           try
                           {
                              mc = SensorTargetMC(sensor.get(SensorTargetMC)).mc;
                              mc.doorMech.lockedBlink.play();
                              audioComponent = $node.doorWalls.doorWalls[2].get(Audio);
                              audioComponent.playCurrentAction("doorDenied");
                           }
                           catch(e:Error)
                           {
                              trace("mc: " + mc);
                           }
                        }
                     }
                  }
                  SensorMC(sensor.get(SensorMC)).tripped = true;
               }
               else
               {
                  if(SensorMC(sensor.get(SensorMC)).tripped)
                  {
                     if(SensorTargetMC(sensor.get(SensorTargetMC)).outFuncName == null)
                     {
                        if(SensorMC(sensor.get(SensorMC)).locked == false)
                        {
                           mc = SensorTargetMC(sensor.get(SensorTargetMC)).mc;
                           mc.triggered = false;
                           mc.play();
                           switch(mc.name)
                           {
                              case "doorA":
                                 $node.doorWalls.doorWalls[0].add(new Wall());
                                 break;
                              case "doorB":
                                 $node.doorWalls.doorWalls[1].add(new Wall());
                                 break;
                              case "doorC":
                                 $node.doorWalls.doorWalls[2].add(new Wall());
                           }
                        }
                     }
                  }
                  SensorMC(sensor.get(SensorMC)).tripped = false;
               }
            }
         }
      }
      
      private function openWall($doorWall:Entity, $time:Number) : void
      {
         var timer:Timer;
         var audioComponent:Audio;
         var removeWall:* = function($event:TimerEvent):void
         {
            timer.removeEventListener("timerComplete",removeWall);
            $doorWall.remove(Wall);
            _openingWall = null;
         };
         if(_openingWall != $doorWall)
         {
            _openingWall = $doorWall;
            timer = new Timer(25 * $time * 1000,1);
            timer.addEventListener("timerComplete",removeWall);
            timer.start();
         }
         audioComponent = $doorWall.get(Audio);
         audioComponent.playCurrentAction("doorOpened");
      }
   }
}

