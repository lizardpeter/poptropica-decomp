package game.scenes.custom.targetShootingSystems
{
   import ash.core.Entity;
   import ash.core.Node;
   import flash.display.MovieClip;
   import flash.utils.getTimer;
   import game.components.timeline.Timeline;
   import game.scenes.custom.TargetShootingGamePower;
   import game.systems.GameSystem;
   import game.util.TimelineUtils;
   
   public class TargetShootingSystem extends GameSystem
   {
      
      private var _addTimer:Boolean = false;
      
      private var _TIMEOUT:Number = 5;
      
      private var _time:Number = getTimer();
      
      private var _secs:Number = 0;
      
      private var _score:Number = 0;
      
      private var _list:Array = ["pig","sheep","rod","corn"];
      
      private var _offset:Number = 180;
      
      private var _pumpkinDelay:Number = 15;
      
      private var _pumpkinCounter:Number = 0;
      
      private var _playing:Boolean = true;
      
      private var _crow:MovieClip = null;
      
      private var _gameClip:MovieClip;
      
      private var _gamePath:String;
      
      private var _lastTime:Number = getTimer();
      
      private var _scoreClip:MovieClip;
      
      private var _targetShootingGame:TargetShootingGamePower;
      
      public function TargetShootingSystem(game:TargetShootingGamePower, gameClip:MovieClip, gamePath:String, scoreClip:MovieClip, gameXML:XML)
      {
         var i:int = 0;
         var name:String = null;
         var clip:MovieClip = null;
         _targetShootingGame = game;
         _gameClip = gameClip;
         _gamePath = gamePath;
         _scoreClip = scoreClip;
         _scoreClip.tally.text = "0";
         if(gameXML.timeout)
         {
            _TIMEOUT = gameXML.timeout;
         }
         for(i = 1; i != 4; i++)
         {
            for(var item:String in _list)
            {
               name = _list[item];
               clip = _gameClip[name + i];
               if(clip.topy == null)
               {
                  clip.topy = clip.y;
               }
               else
               {
                  clip.y = clip.topy;
               }
               clip.y += _offset;
               clip.stagenum = 0;
               switch(name)
               {
                  case "pig":
                     clip.score = 10;
                     clip.delay = 50;
                     clip.offset = 100;
                     clip.hw = 105;
                     break;
                  case "sheep":
                     clip.score = 25;
                     clip.delay = 40;
                     clip.offset = 110;
                     clip.hw = 65;
                     break;
                  case "corn":
                     clip.score = 50;
                     clip.delay = 30;
                     clip.offset = 130;
                     clip.hw = 37;
                     break;
                  case "rod":
                     clip.score = 100;
                     clip.delay = 20;
                     clip.offset = 140;
                     clip.hw = 33;
                     TimelineUtils.convertClip(clip,_targetShootingGame);
               }
            }
         }
         _gameClip.crowright.x = 0;
         _gameClip.crowleft.x = 960;
         TimelineUtils.convertClip(_gameClip.crowright,_targetShootingGame);
         TimelineUtils.convertClip(_gameClip.crowleft,_targetShootingGame);
         super(Node,updateNode,nodeAdded,nodeRemoved);
      }
      
      private function updateNode(node:Node, etime:Number) : void
      {
         var vSecs:int = 0;
         var target:String = null;
         var clip:MovieClip = null;
         var i:int = 0;
         var name:String = null;
         var frame:int = 0;
         var numChildren:int = 0;
         var p:int = 0;
         var crowTop:int = 0;
         var now:Number = getTimer();
         if(now - _lastTime > 32)
         {
            _lastTime = now;
            vSecs = Math.floor(_TIMEOUT - (getTimer() - _time) / 1000);
            if(vSecs != _secs)
            {
               _secs = vSecs;
               showTime();
               if(vSecs == 0)
               {
                  _targetShootingGame.endGame(_score);
                  return;
               }
            }
            if(Math.random() < 0.01)
            {
               target = "rod";
            }
            else if(Math.random() < 0.03)
            {
               target = "corn";
            }
            else if(Math.random() < 0.07)
            {
               target = "sheep";
            }
            else if(Math.random() < 0.15)
            {
               target = "pig";
            }
            if(target)
            {
               clip = _gameClip[target + (Math.floor(3 * Math.random()) + 1)];
               if(clip.stagenum == 0)
               {
                  clip.stagenum = 1;
                  clip.counter = 0;
                  clip.y = clip.topy + _offset;
               }
            }
            for(i = 1; i != 4; i++)
            {
               for(var item:String in _list)
               {
                  name = _list[item];
                  switch((clip = _gameClip[name + i]).stagenum)
                  {
                     case 1:
                        clip.y -= 8;
                        if(clip.y <= clip.topy)
                        {
                           clip.stagenum = 2;
                        }
                        break;
                     case 2:
                        clip.counter++;
                        if(clip.counter == clip.delay)
                        {
                           clip.stagenum = 3;
                        }
                        break;
                     case 3:
                        clip.y += 8;
                        if(clip.y >= clip.topy + _offset)
                        {
                           clip.stagenum = 0;
                           clip.onEnterFrame = null;
                           delete clip.onEnterFrame;
                        }
                  }
               }
            }
            _gameClip.bazooka.x = _gameClip.mouseX;
            _gameClip.bazooka.y = 480 + (_gameClip.mouseY - 160) / 80 * 15;
            _pumpkinCounter++;
            if(_pumpkinCounter == _pumpkinDelay)
            {
               _pumpkinCounter = 0;
               frame = 1 + Math.floor(Math.random() * 3);
               _targetShootingGame.shellApi.loadFile(_targetShootingGame.shellApi.assetPrefix + _gamePath + "pumpkin" + frame + ".swf",gotPumpkin);
            }
            numChildren = int(_gameClip.pumpkins.numChildren);
            for(p = numChildren - 1; p != -1; )
            {
               clip = _gameClip.pumpkins.getChildAt(p);
               clip.counter++;
               if(!clip.explode)
               {
                  clip.speedY += 0.4;
                  clip.y += clip.speedY;
                  clip.scaleX = clip.scaleY = clip.scaleX * 0.92;
                  if(clip.counter == 6)
                  {
                     checkCrow(clip);
                  }
                  else if(clip.counter == 8)
                  {
                     checkTargets(clip,"1");
                  }
                  else if(clip.counter == 10)
                  {
                     checkTargets(clip,"2");
                  }
                  else if(clip.counter == 12)
                  {
                     checkTargets(clip,"3");
                  }
                  if(clip.counter == 15)
                  {
                     _gameClip.pumpkins.removeChild(clip);
                  }
               }
               else if(clip.counter == clip.dest)
               {
                  _gameClip.pumpkins.removeChild(clip);
               }
               p--;
            }
            if(!_crow)
            {
               crowTop = 230;
               if(Math.random() < 0.5)
               {
                  _crow = _gameClip.crowright;
                  _crow.y = crowTop + 95 * Math.floor(3 * Math.random());
                  _crow.x = 0;
                  _crow.speedX = 10;
                  _crow.dest = 960 + _crow.width;
                  _crow.left = -_crow.width;
                  _crow.right = 0;
               }
               else
               {
                  _crow = _gameClip.crowleft;
                  _crow.y = crowTop + 95 * Math.floor(3 * Math.random());
                  _crow.x = 960;
                  _crow.speedX = -10;
                  _crow.dest = 0 - _crow.width;
                  _crow.left = 0;
                  _crow.right = _crow.width;
               }
            }
            else
            {
               _crow.x += _crow.speedX;
               if(_crow == _gameClip.crowright && _crow.x > _crow.dest)
               {
                  _crow = null;
               }
               else if(_crow == _gameClip.crowleft && _crow.x < _crow.dest)
               {
                  _crow = null;
               }
            }
         }
      }
      
      private function gotPumpkin(aClip:MovieClip) : void
      {
         _gameClip.pumpkins.addChild(aClip);
         var entity:Entity = TimelineUtils.convertClip(aClip.pumpkin,_targetShootingGame);
         var vTimeline:Timeline = entity.get(Timeline);
         vTimeline.stop();
         aClip.timeline = vTimeline;
         aClip.x = _gameClip.bazooka.x;
         aClip.y = _gameClip.bazooka.y + 30;
         aClip.speedY = -6 - (570 - _gameClip.bazooka.y) / 3.75;
         aClip.counter = 0;
      }
      
      private function nodeAdded(node:Node) : void
      {
      }
      
      private function nodeRemoved(node:Node) : void
      {
      }
      
      private function showTime() : void
      {
         var vMins:Number = Math.floor(_secs / 60);
         var vLeft:Number = _secs - vMins * 60;
         var vDigits:String = "0";
         if(vLeft < 10)
         {
            vDigits += String(vLeft);
         }
         else
         {
            vDigits = String(vLeft);
         }
         _gameClip.timerClip.timer.text = String(vMins) + ":" + vDigits;
      }
      
      private function checkTargets(clip:MovieClip, num:String) : void
      {
         var target:MovieClip = null;
         for(var i:String in _list)
         {
            target = _gameClip[_list[i] + num];
            if(target.stagenum > 1 && clip.x > target.x - target.hw && clip.x < target.x + target.hw)
            {
               if(clip.y > target.y && clip.y < target.y + target.offset)
               {
                  clip.explode = true;
                  clip.timeline.gotoAndPlay(2);
                  clip.dest = clip.counter + 22;
                  _score += target.score;
                  _scoreClip.tally.text = String(_score);
               }
            }
         }
      }
      
      private function checkCrow(clip:MovieClip) : void
      {
         if(_crow && clip.x > _crow.x + _crow.left && clip.x < _crow.x + _crow.right)
         {
            if(clip.y > _crow.y && clip.y < _crow.y + _crow.height)
            {
               clip.explode = true;
               clip.timeline.gotoAndPlay(2);
               clip.dest = clip.counter + 22;
               _score -= 25;
               if(_score < 0)
               {
                  _score = 0;
               }
               _scoreClip.tally.text = String(_score);
            }
         }
      }
   }
}

