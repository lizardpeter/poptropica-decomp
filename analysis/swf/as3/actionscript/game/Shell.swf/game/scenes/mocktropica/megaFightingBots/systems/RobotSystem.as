package game.scenes.mocktropica.megaFightingBots.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Expo;
   import com.greensock.easing.Linear;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.mocktropica.megaFightingBots.MegaFightingBots;
   import game.scenes.mocktropica.megaFightingBots.components.Arena;
   import game.scenes.mocktropica.megaFightingBots.components.ArenaRobot;
   import game.scenes.mocktropica.megaFightingBots.components.RobotSounds;
   import game.scenes.mocktropica.megaFightingBots.components.RobotStats;
   import game.scenes.mocktropica.megaFightingBots.nodes.ArenaNode;
   import game.util.AudioUtils;
   import game.util.SceneUtil;
   
   public class RobotSystem extends ListIteratingSystem
   {
      
      private var _node:ArenaNode;
      
      protected var _container:DisplayObjectContainer;
      
      protected var _sceneGroup:MegaFightingBots;
      
      public function RobotSystem($container:DisplayObjectContainer, $group:MegaFightingBots)
      {
         _sceneGroup = $group;
         _container = $container;
         super(ArenaNode,updateNode);
      }
      
      protected function updateNode($node:ArenaNode, $time:Number) : void
      {
         var robot:ArenaRobot = null;
         var display:MovieClip = null;
         var spatial:Spatial = null;
         var coord:Array = null;
         var nX:Number = NaN;
         var nY:Number = NaN;
         var moveSpeed:Number = NaN;
         var square1:Point = null;
         var square2:Point = null;
         var dir:String = null;
         var wallCoord:Point = null;
         var wallImpact:Boolean = false;
         var moveSpeedFactor:int = 0;
         var wX:Number = NaN;
         var wY:Number = NaN;
         var xIndex:int = 0;
         var yIndex:int = 0;
         var possibleRobot:ArenaRobot = null;
         var pX:Number = NaN;
         var pY:Number = NaN;
         _node = $node;
         for each(var robotEntity:Entity in $node.arena.robots)
         {
            robot = robotEntity.get(ArenaRobot);
            display = Display(robotEntity.get(Display)).displayObject as MovieClip;
            spatial = robotEntity.get(Spatial);
            if(robot.initted == false)
            {
               initRobot(robot,robotEntity);
            }
            updateParts(robot);
            if(robot.chargeDir == null && robot.knockDir == null)
            {
               if(robot.moving == false && robot.path.length > 0 && robot.stunned == false && !robot.freeze)
               {
                  robot.atDestination = false;
                  coord = robot.path.pop();
                  nX = coord[1] * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.x;
                  nY = coord[0] * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.y;
                  if(new Point(coord[1],coord[0]) == robot.moveCoord)
                  {
                     faceRobot(robot,"down");
                  }
                  else
                  {
                     if(coord[1] > robot.moveCoord.x)
                     {
                        faceRobot(robot,"right");
                     }
                     else if(coord[1] < robot.moveCoord.x)
                     {
                        faceRobot(robot,"left");
                     }
                     if(coord[0] > robot.moveCoord.y)
                     {
                        faceRobot(robot,"down");
                     }
                     else if(coord[0] < robot.moveCoord.y)
                     {
                        faceRobot(robot,"up");
                     }
                  }
                  robot.moveCoord = new Point(coord[1],coord[0]);
                  if(robot.energyExhausted)
                  {
                     moveSpeed = 0.85;
                  }
                  else
                  {
                     moveSpeed = robot.speed;
                  }
                  robot.moveTween = new TweenLite(spatial,moveSpeed,{
                     "x":nX,
                     "y":nY,
                     "onComplete":finishMove,
                     "onCompleteParams":[robot,display,robotEntity],
                     "ease":Linear.easeNone
                  });
                  robot.moving = true;
                  updateAnimation(robot,"walk");
                  if(robot.dustEmitter.state != 1)
                  {
                     robot.dustEmitter.dustOn();
                  }
                  if(robot.playerRobot)
                  {
                     RobotSounds(robotEntity.get(RobotSounds)).walk();
                  }
               }
               else if(robot.path.length == 0 && robot.stunned == false)
               {
                  robot.atDestination = true;
               }
            }
            else if(robot.charging == false || robot.stunned == false)
            {
               robot.path = [];
               if(robot.chargeDir != null)
               {
                  dir = robot.chargeDir;
                  robot.savedDir = robot.chargeDir;
               }
               else if(robot.knockDir != null)
               {
                  dir = robot.knockDir;
               }
               switch(dir)
               {
                  case "right":
                     if(robot.knockDir == null)
                     {
                        faceRobot(robot,"right");
                     }
                     square1 = new Point(robot.moveCoord.x + 1,robot.moveCoord.y);
                     square2 = new Point(robot.moveCoord.x + 2,robot.moveCoord.y);
                     break;
                  case "left":
                     if(robot.knockDir == null)
                     {
                        faceRobot(robot,"left");
                     }
                     square1 = new Point(robot.moveCoord.x - 1,robot.moveCoord.y);
                     square2 = new Point(robot.moveCoord.x - 2,robot.moveCoord.y);
                     break;
                  case "down":
                     if(robot.knockDir == null)
                     {
                        faceRobot(robot,"down");
                     }
                     square1 = new Point(robot.moveCoord.x,robot.moveCoord.y + 1);
                     square2 = new Point(robot.moveCoord.x,robot.moveCoord.y + 2);
                     break;
                  case "up":
                     if(robot.knockDir == null)
                     {
                        faceRobot(robot,"up");
                     }
                     square1 = new Point(robot.moveCoord.x,robot.moveCoord.y - 1);
                     square2 = new Point(robot.moveCoord.x,robot.moveCoord.y - 2);
               }
               wallImpact = false;
               if($node.arena.grid[square1.y][square1.x] == 0)
               {
                  wallCoord = square1;
                  coord = [robot.moveCoord.y,robot.moveCoord.x];
                  moveSpeedFactor = 4;
               }
               else if($node.arena.grid[square2.y][square2.x] == 0)
               {
                  wallCoord = square2;
                  coord = [square1.y,square1.x];
                  moveSpeedFactor = 2;
               }
               else
               {
                  coord = [square2.y,square2.x];
                  moveSpeedFactor = 1;
               }
               nX = coord[1] * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.x;
               nY = coord[0] * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.y;
               if(wallCoord != null)
               {
                  wX = wallCoord.x * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.x;
                  wY = wallCoord.y * $node.arena.cellSize + $node.arena.cellSize / 2 + $node.arena.gridZero.y;
                  nX = (nX + wX) / 2;
                  nY = (nY + wY) / 2;
                  wallImpact = true;
               }
               $node.control.gridTarg.visible = false;
               robot.moveCoord = new Point(coord[1],coord[0]);
               if(robot.chargeDir != null)
               {
                  robot.charging = true;
                  updateAnimation(robot,"attackStart",2);
               }
               if(robot.charging == true)
               {
                  robot.moveTween = new TweenLite(spatial,0.3 / moveSpeedFactor,{
                     "x":nX,
                     "y":nY,
                     "onComplete":finishCharge,
                     "onCompleteParams":[robot,display,wallImpact,$node,robotEntity.get(RobotStats),robotEntity]
                  });
               }
               else
               {
                  robot.moveTween = new TweenLite(spatial,0.6 / moveSpeedFactor,{
                     "x":nX,
                     "y":nY,
                     "onComplete":finishCharge,
                     "onCompleteParams":[robot,display,wallImpact,$node,robotEntity.get(RobotStats),robotEntity]
                  });
               }
               if(robot.dustEmitter.state != 2)
               {
                  robot.dustEmitter.chargeDust();
               }
               if(robot.charging == true)
               {
                  robot.energyPoints -= 30;
                  RobotStats(robotEntity.get(RobotStats)).updateEnergy();
                  RobotSounds(robotEntity.get(RobotSounds)).attack();
               }
               if(robot.playerRobot)
               {
                  RobotSounds(robotEntity.get(RobotSounds)).walk(true);
               }
               robot.chargeDir = null;
               robot.knockDir = null;
            }
            if($node.arena.gameState == 2)
            {
               RobotStats(robotEntity.get(RobotStats)).rechargeEnergy();
            }
            Spatial(robot.dustEntity.get(Spatial)).x = spatial.x;
            Spatial(robot.dustEntity.get(Spatial)).y = spatial.y + 30;
            xIndex = Math.floor((spatial.x - $node.arena.gridZero.x) / $node.arena.cellSize);
            yIndex = Math.floor((spatial.y - $node.arena.gridZero.y) / $node.arena.cellSize);
            robot.hitCoord = new Point(xIndex,yIndex);
            if(robot.charging == true)
            {
               for each(var possibleRobotEntity:Entity in $node.arena.robots)
               {
                  possibleRobot = possibleRobotEntity.get(ArenaRobot);
                  if(robot != possibleRobot)
                  {
                     if(robot.hitCoord.equals(possibleRobot.hitCoord))
                     {
                        robot.moveCoord = robot.hitCoord;
                        robot.path = [[robot.moveCoord.y,robot.moveCoord.x]];
                        robot.charging = false;
                        robot.moving = false;
                        robot.moveTween.kill();
                        stunRobot(robot);
                        stunRobot(possibleRobot);
                        updateAnimation(possibleRobot,"hit",3);
                        possibleRobot.moveCoord = possibleRobot.hitCoord;
                        possibleRobot.knockDir = robot.savedDir;
                        possibleRobot.hitPoints -= 5 * robot.strength;
                        RobotStats(possibleRobotEntity.get(RobotStats)).updateHealth();
                        TweenMax.to(display,0,{"colorMatrixFilter":{
                           "contrast":1.5,
                           "brightness":2
                        }});
                        TweenMax.to(display,0.5,{
                           "colorMatrixFilter":{},
                           "onComplete":checkExhaustion,
                           "onCompleteParams":[robot,display]
                        });
                        TweenMax.to(Display(possibleRobotEntity.get(Display)).displayObject,0,{"colorMatrixFilter":{
                           "colorize":13382400,
                           "amount":0.5,
                           "contrast":1.5,
                           "brightness":2
                        }});
                        TweenMax.to(Display(possibleRobotEntity.get(Display)).displayObject,0.5,{
                           "colorMatrixFilter":{},
                           "onComplete":checkExhaustion,
                           "onCompleteParams":[ArenaRobot(possibleRobotEntity.get(ArenaRobot)),Display(possibleRobotEntity.get(Display)).displayObject]
                        });
                        pX = (spatial.x + Spatial(possibleRobotEntity.get(Spatial)).x) / 2;
                        pY = (spatial.y + Spatial(possibleRobotEntity.get(Spatial)).y) / 2;
                        Spatial($node.arena.sparkEntity.get(Spatial)).x = Spatial(possibleRobotEntity.get(Spatial)).x;
                        Spatial($node.arena.sparkEntity.get(Spatial)).y = Spatial(possibleRobotEntity.get(Spatial)).y;
                        $node.arena.sparkEmitter.spark();
                        RobotSounds(robotEntity.get(RobotSounds)).hit();
                     }
                  }
               }
            }
            if(robot.hitPoints <= 0)
            {
               if(robot.playerRobot || ArenaRobot($node.arena.playerRobot.get(ArenaRobot)).wins < 1 || _sceneGroup.cheatOn == true)
               {
                  robotLose(robotEntity);
                  $node.arena.gameState = 3;
                  for each(var robotEntityC:Entity in $node.arena.robots)
                  {
                     robotWin(robotEntityC);
                  }
               }
               else
               {
                  ArenaRobot($node.arena.cpuRobot.get(ArenaRobot)).hitPoints = ArenaRobot($node.arena.cpuRobot.get(ArenaRobot)).hitPoints + 100;
                  RobotStats($node.arena.cpuRobot.get(RobotStats)).updateHealth();
                  faceRobot(ArenaRobot($node.arena.cpuRobot.get(ArenaRobot)),"down");
                  updateAnimation($node.arena.cpuRobot.get(ArenaRobot),"coin");
                  RobotSounds(robotEntity.get(RobotSounds)).coinUp();
                  _sceneGroup.playCoinUp();
                  Timeline(_sceneGroup.coinUp.get(Timeline)).handleLabel("coinEnd",endCoinFreeze,true);
               }
            }
         }
      }
      
      private function endCoinFreeze() : void
      {
         ArenaRobot(_node.arena.playerRobot.get(ArenaRobot)).freeze = false;
         ArenaRobot(_node.arena.cpuRobot.get(ArenaRobot)).freeze = false;
      }
      
      private function checkExhaustion($robot:ArenaRobot, $display:DisplayObject) : void
      {
      }
      
      private function initRobot($robot:ArenaRobot, $robotEntity:Entity) : void
      {
         var nX:Number = $robot.startPoint.x * _node.arena.cellSize + _node.arena.cellSize / 2 + _node.arena.gridZero.x;
         var nY:Number = $robot.startPoint.y * _node.arena.cellSize + _node.arena.cellSize / 2 + _node.arena.gridZero.y;
         Spatial($robotEntity.get(Spatial)).x = nX;
         Spatial($robotEntity.get(Spatial)).y = nY;
         updateParts($robot);
         faceRobot($robot,"down");
         $robot.initted = true;
      }
      
      private function updateParts($robot:ArenaRobot) : void
      {
         Display($robot.frontEntity.get(Display)).displayObject["body"].gotoAndStop($robot.body);
         Display($robot.frontEntity.get(Display)).displayObject["rArm"].gotoAndStop($robot.arms);
         Display($robot.frontEntity.get(Display)).displayObject["lArm"].gotoAndStop($robot.arms);
         Display($robot.frontEntity.get(Display)).displayObject["rLeg"].gotoAndStop($robot.legs);
         Display($robot.frontEntity.get(Display)).displayObject["lLeg"].gotoAndStop($robot.legs);
         Display($robot.backEntity.get(Display)).displayObject["body"].gotoAndStop($robot.body);
         Display($robot.backEntity.get(Display)).displayObject["rArm"].gotoAndStop($robot.arms);
         Display($robot.backEntity.get(Display)).displayObject["lArm"].gotoAndStop($robot.arms);
         Display($robot.backEntity.get(Display)).displayObject["rLeg"].gotoAndStop($robot.legs);
         Display($robot.backEntity.get(Display)).displayObject["lLeg"].gotoAndStop($robot.legs);
         Display($robot.leftEntity.get(Display)).displayObject["bodyS"].gotoAndStop($robot.body);
         Display($robot.leftEntity.get(Display)).displayObject["armS"].gotoAndStop($robot.arms);
         Display($robot.leftEntity.get(Display)).displayObject["legS"].gotoAndStop($robot.legs);
         Display($robot.rightEntity.get(Display)).displayObject["bodyS"].gotoAndStop($robot.body);
         Display($robot.rightEntity.get(Display)).displayObject["armS"].gotoAndStop($robot.arms);
         Display($robot.rightEntity.get(Display)).displayObject["legS"].gotoAndStop($robot.legs);
      }
      
      private function faceRobot($robot:ArenaRobot, $direction:String) : void
      {
         if($robot.currentFaceDir != $direction)
         {
            Display($robot.frontEntity.get(Display)).visible = false;
            Display($robot.backEntity.get(Display)).visible = false;
            Display($robot.leftEntity.get(Display)).visible = false;
            Display($robot.rightEntity.get(Display)).visible = false;
            if($robot.currentFaceEntity)
            {
               Timeline($robot.currentFaceEntity.get(Timeline)).gotoAndStop(1);
            }
            switch($direction)
            {
               case "down":
                  Display($robot.frontEntity.get(Display)).visible = true;
                  $robot.currentFaceEntity = $robot.frontEntity;
                  break;
               case "up":
                  Display($robot.backEntity.get(Display)).visible = true;
                  $robot.currentFaceEntity = $robot.backEntity;
                  break;
               case "left":
                  Display($robot.leftEntity.get(Display)).visible = true;
                  $robot.currentFaceEntity = $robot.leftEntity;
                  break;
               case "right":
                  Display($robot.rightEntity.get(Display)).visible = true;
                  $robot.currentFaceEntity = $robot.rightEntity;
            }
            Timeline($robot.currentFaceEntity.get(Timeline)).gotoAndPlay($robot.currentAnimation);
            $robot.currentFaceDir = $direction;
         }
      }
      
      private function updateAnimation($robot:ArenaRobot, $animation:String, $mood:int = 1) : void
      {
         $robot.currentAnimation = $animation;
         $robot.mood = $mood;
         if(!$robot.lost && !$robot.win)
         {
            try
            {
               Timeline($robot.currentFaceEntity.get(Timeline)).gotoAndPlay($robot.currentAnimation);
               if($robot.currentFaceDir == "down")
               {
                  Display($robot.currentFaceEntity.get(Display)).displayObject["body"]["face"].gotoAndStop($robot.mood);
               }
               else if($robot.currentFaceDir == "left" || $robot.currentFaceDir == "right")
               {
                  Display($robot.currentFaceEntity.get(Display)).displayObject["bodyS"]["face"].gotoAndStop($robot.mood);
               }
            }
            catch(e:Error)
            {
               trace(e.message);
            }
         }
      }
      
      private function finishMove($robot:ArenaRobot, $display:MovieClip, $robotEntity:*) : void
      {
         $robot.moving = false;
         if($robot.atDestination == true)
         {
            $robot.dustEmitter.dustOff();
            updateAnimation($robot,"idle");
            if($robot.playerRobot)
            {
               RobotSounds($robotEntity.get(RobotSounds)).walk(true);
            }
         }
      }
      
      private function finishCharge($robot:ArenaRobot, $display:MovieClip, $wallImpact:Boolean, $node:ArenaNode, $stats:RobotStats, $robotEntity:Entity) : void
      {
         if($robot.atDestination == true)
         {
            $robot.dustEmitter.dustOff();
            updateAnimation($robot,"idle");
         }
         if($robot.stunned == false)
         {
            updateAnimation($robot,"attackFinish");
         }
         if($wallImpact == true)
         {
            if($robot.charging == true)
            {
               shakeTween(Display(_sceneGroup.getEntityById("arena").get(Display)).displayObject,3,5,Arena(_sceneGroup.getEntityById("arena").get(Arena)).origPoint);
            }
            else
            {
               shakeTween(Display(_sceneGroup.getEntityById("arena").get(Display)).displayObject,1,2,Arena(_sceneGroup.getEntityById("arena").get(Arena)).origPoint);
            }
            updateAnimation($robot,"shock",3);
            stunRobot($robot);
            $robot.hitPoints -= 15;
            $stats.updateHealth();
            $node.arena.exciteCrowd();
            RobotSounds($robotEntity.get(RobotSounds)).impact();
         }
         $robot.moving = false;
         $robot.atDestination = true;
         $robot.charging = false;
      }
      
      private function stunRobot($robot:ArenaRobot, $duration:Number = 0.5) : void
      {
         var unStun:* = function():void
         {
            $robot.stunned = false;
         };
         $robot.stunned = true;
         $robot.stunTimerEvent = SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent($duration,1,unStun,true));
      }
      
      private function shakeTween(item:DisplayObject, repeatCount:int, $intensity:Number = 5, $origPoint:Point = null) : void
      {
         var reset:* = function():void
         {
            if($origPoint != null)
            {
               item.x = $origPoint.x;
               item.y = $origPoint.y;
            }
         };
         try
         {
            TweenMax.to(item,0.1,{
               "repeat":repeatCount - 1,
               "y":item.y + (1 + Math.random() * $intensity),
               "x":item.x + (1 + Math.random() * $intensity),
               "ease":Expo.easeInOut
            });
            TweenMax.to(item,0.1,{
               "y":item.y,
               "x":item.x,
               "delay":(repeatCount + 1) * 0.1,
               "ease":Expo.easeInOut,
               "onComplete":reset
            });
         }
         catch(e:Error)
         {
            reset();
         }
      }
      
      private function robotWin($robotEntity:Entity) : void
      {
         var audio:Audio = null;
         if(!ArenaRobot($robotEntity.get(ArenaRobot)).lost && !ArenaRobot($robotEntity.get(ArenaRobot)).win)
         {
            faceRobot($robotEntity.get(ArenaRobot),"down");
            updateAnimation($robotEntity.get(ArenaRobot),"winStart",4);
            ArenaRobot($robotEntity.get(ArenaRobot)).win = true;
            ArenaRobot($robotEntity.get(ArenaRobot)).path = [];
            ArenaRobot($robotEntity.get(ArenaRobot)).freeze = true;
            RobotStats($robotEntity.get(RobotStats)).winState();
            audio = AudioUtils.getAudio(_sceneGroup,"sceneSound");
            audio.fadeAll(0,NaN,1,"music");
            _sceneGroup.shellApi.triggerEvent("cheer");
            Timeline(ArenaRobot($robotEntity.get(ArenaRobot)).currentFaceEntity.get(Timeline)).handleLabel("ko",finishGame);
            RobotSounds($robotEntity.get(RobotSounds)).stopAll();
         }
      }
      
      private function robotLose($robotEntity:Entity) : void
      {
         if(!ArenaRobot($robotEntity.get(ArenaRobot)).lost)
         {
            RobotStats($robotEntity.get(RobotStats)).strikePortrait();
            faceRobot($robotEntity.get(ArenaRobot),"down");
            updateAnimation($robotEntity.get(ArenaRobot),"lose",5);
            trace("ROBOT LOST!");
            ArenaRobot($robotEntity.get(ArenaRobot)).lost = true;
            ArenaRobot($robotEntity.get(ArenaRobot)).path = [];
            ArenaRobot($robotEntity.get(ArenaRobot)).freeze = true;
            RobotStats($robotEntity.get(RobotStats)).loseState();
            RobotSounds($robotEntity.get(RobotSounds)).breakDown();
         }
      }
      
      private function finishGame() : void
      {
         _sceneGroup.setWinLose();
         Timeline(_node.arena.ko.get(Timeline)).gotoAndPlay(2);
         Timeline(_node.arena.ko.get(Timeline)).handleLabel("whiteout",resetGame);
      }
      
      private function resetGame() : void
      {
         var robot:ArenaRobot = null;
         var nX:Number = NaN;
         var nY:Number = NaN;
         var finalGame:Boolean = false;
         var playerLost:Boolean = false;
         for each(var robotEntity:Entity in _node.arena.robots)
         {
            robot = robotEntity.get(ArenaRobot);
            if(robot.win)
            {
               robot.wins++;
            }
            if(finalGame == true)
            {
               robot.wins = 0;
            }
            if(robot.wins >= 2)
            {
               finalGame = true;
               robot.wins = 0;
            }
            if(robot.playerRobot && robot.lost)
            {
               playerLost = true;
            }
            robot.hitPoints = robot.maxHitPoints;
            robot.energyPoints = robot.maxEnergyPoints;
            robot.win = false;
            robot.lost = false;
            robot.freeze = true;
            RobotStats(robotEntity.get(RobotStats)).updateHealth();
            RobotStats(robotEntity.get(RobotStats)).updateEnergy();
            robot.path = [];
            robot.moveCoord = robot.startPoint;
            nX = robot.startPoint.x * _node.arena.cellSize + _node.arena.cellSize / 2 + _node.arena.gridZero.x;
            nY = robot.startPoint.y * _node.arena.cellSize + _node.arena.cellSize / 2 + _node.arena.gridZero.y;
            Spatial(robotEntity.get(Spatial)).x = nX;
            Spatial(robotEntity.get(Spatial)).y = nY;
            updateAnimation(robotEntity.get(ArenaRobot),"idle",1);
         }
         if(finalGame == true)
         {
            for each(robotEntity in _node.arena.robots)
            {
               robot = robotEntity.get(ArenaRobot);
               robot.wins = 0;
            }
         }
         _node.arena.gameState = 0;
         _node.arena.cameraFlashes.visible = false;
         if(finalGame)
         {
            _node.arena.round = 0;
            _sceneGroup.gameOver(playerLost);
         }
         else
         {
            _sceneGroup.newRound();
         }
      }
   }
}

