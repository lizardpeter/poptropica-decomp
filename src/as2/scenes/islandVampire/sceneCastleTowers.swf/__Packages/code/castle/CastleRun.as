class code.castle.CastleRun
{
   static var runner = {};
   static var chaser = {};
   static var turnIntoBat = false;
   static var timeOut = 0;
   static var struggling = false;
   static var garlicked = false;
   function CastleRun()
   {
   }
   static function NextPoint($character) /*: 4 0 */
   {
      function SettleOnPoint()
      {
         if($character.char.speed == 0 && $character.char.vSpeed == 0 && code.castle.CastleRun.Distance(code.castle.CastleRun.__scene["r" + $character.currentPoint], $character.char) < 20)
         {
            if($character == code.castle.CastleRun.runner && code.castle.CastleRun.Distance($character.char, code.castle.CastleRun.player) < 150)
            {
               _root.trc(code.castle.CastleRun.runner.currentPoint);
               if($character.currentPoint == 3)
               {
                  code.castle.CastleRun.PauseRunner("ReadyBram");
               }
               else
               {
                  delete code.castle.CastleRun.runner.char.avatar.onEnterFrame;
                  if(code.castle.CastleRun.runner.currentPoint < code.castle.CastleRun.runner.maxPoint)
                  {
                     code.castle.CastleRun.runner.currentPoint++;
                     code.castle.CastleRun.NextPoint(code.castle.CastleRun.runner);
                  }
                  else
                  {
                     code.castle.CastleRun.__scene.ActivateLadderHit();
                  }
               }
            }
            else if($character == code.castle.CastleRun.chaser && code.castle.CastleRun.Distance($character.char, code.castle.CastleRun.runner.char) < 50)
            {
               _root.trc("Start Struggle!");
               delete $character.char.avatar.onEnterFrame;
               code.castle.CastleRun.Struggle();
            }
            else if($character != code.castle.CastleRun.runner && $character.currentPoint < code.castle.CastleRun.runner.currentPoint && code.castle.CastleRun.struggling == false)
            {
               if(code.castle.CastleRun.turnIntoBat == false)
               {
                  _root.trc("Chaser Next Point");
                  delete $character.char.avatar.onEnterFrame;
                  if(code.castle.CastleRun.chaser.currentPoint < code.castle.CastleRun.chaser.maxPoint)
                  {
                     $character.currentPoint++;
                     code.castle.CastleRun.NextPoint(code.castle.CastleRun.chaser);
                  }
               }
               else
               {
                  delete $character.char.avatar.onEnterFrame;
                  code.castle.CastleRun.__scene.BramIntoBat();
               }
            }
         }
      }
      if($character.char._y > code.castle.CastleRun.__scene["r" + $character.currentPoint]._y)
      {
         $character.char.vSpeed = -25;
         if($character.char._x < code.castle.CastleRun.__scene["r" + $character.currentPoint]._x)
         {
            $character.char._xscale = -100;
         }
         else
         {
            $character.char._xscale = 100;
         }
         com.greensock.TweenLite.to($character.char, 1, {_x: code.castle.CastleRun.__scene["r" + $character.currentPoint]._x});
      }
      $character.char.clickClipTarget(code.castle.CastleRun.__scene["r" + $character.currentPoint]);
      $character.char.reachedTargetFunction = function()
      {
         $character.char.avatar.onEnterFrame = Delegate.create(this, SettleOnPoint);
      };
   }
   static function ResetCamera()
   {
      code.castle.CastleRun.__scene.panChar = code.castle.CastleRun.player;
      _root.takeClick._visible = false;
   }
   static function Struggle()
   {
      function CheckForGarlic()
      {
         if(_root.camera.scene.usedGarlic == true && code.castle.CastleRun.Distance(code.castle.CastleRun.chaser.char, code.castle.CastleRun.player) < 100)
         {
            delete code.castle.CastleRun.runner.char.sayFunction;
            delete code.castle.CastleRun.chaser.char.sayFunction;
            _root.manualSay(code.castle.CastleRun.chaser.char, "Aghh!\ngarlic!");
            code.castle.CastleRun.chaser.char.action("grief");
            _global.setTimeout(Delegate.create(this, code.castle.CastleRun.Dizzy), 1600);
            code.castle.CastleRun.NextPoint(code.castle.CastleRun.runner);
            delete code.castle.CastleRun.chaser.char.avatar.onEnterFrame;
            code.castle.CastleRun.chaser.char.avatar.onEnterFrame = code.castle.CastleRun.TimeOut;
            code.castle.CastleRun.struggling = false;
         }
      }
      code.castle.CastleRun.struggling = true;
      delete code.castle.CastleRun.runner.char.avatar.onEnterFrame;
      delete code.castle.CastleRun.chaser.char.avatar.onEnterFrame;
      if(code.castle.CastleRun.chaser.currentPoint < code.castle.CastleRun.chaser.maxPoint)
      {
         code.castle.CastleRun.chaser.currentPoint++;
      }
      code.castle.CastleRun.runner.currentPoint++;
      code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.runner.char, "Eeek!");
      code.castle.CastleRun.runner.char.action("grief");
      code.castle.CastleRun.runner.char.sayFunction = function()
      {
         delete code.castle.CastleRun.runner.char.sayFunction;
         if(code.castle.CastleRun.struggling == true)
         {
            switch(random(2))
            {
               case 0:
                  code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.chaser.char, "My sweet Annabelle!\nGive me a kiss!");
                  break;
               case 1:
                  code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.chaser.char, "At last my lovely Annabelle!\nWe can be together forever!");
                  break;
            }
            code.castle.CastleRun.chaser.char.sayFunction = function()
            {
               delete code.castle.CastleRun.chaser.char.sayFunction;
               if(code.castle.CastleRun.struggling == true)
               {
                  code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.runner.char, "Help me!\nUse the garlic on him!");
                  code.castle.CastleRun.runner.char.action("grief");
                  code.castle.CastleRun.runner.char.sayFunction = function()
                  {
                     delete code.castle.CastleRun.runner.char.sayFunction;
                     code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.runner.char, "Hurry!\nI can't hold him off!");
                     code.castle.CastleRun.runner.char.action("grief");
                     code.castle.CastleRun.runner.char.sayFunction = function()
                     {
                        delete code.castle.CastleRun.runner.char.sayFunction;
                        code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.chaser.char, "Mwahaha!\nNow I got you!");
                        code.castle.CastleRun.chaser.char.action("laugh");
                        code.castle.CastleRun.chaser.char.sayFunction = function()
                        {
                           delete code.castle.CastleRun.chaser.char.sayFunction;
                           code.castle.CastleRun.__scene._root.manualSay(code.castle.CastleRun.runner.char, "Noooooooo!");
                           code.castle.CastleRun.runner.char.action("grief");
                           code.castle.CastleRun.__scene.FailScene();
                        };
                     };
                  };
               }
            };
         }
      };
      code.castle.CastleRun.chaser.char.avatar.onEnterFrame = Delegate.create(code.castle.CastleRun.chaser.char.avatar, CheckForGarlic);
   }
   static function Dizzy()
   {
      code.castle.CastleRun.chaser.char.action("dizzy");
   }
   static function CheckForGarlic2()
   {
      if(_root.camera.scene.usedGarlic == true && code.castle.CastleRun.Distance(code.castle.CastleRun.chaser.char, code.castle.CastleRun.player) < 100 && code.castle.CastleRun.garlicked == false)
      {
         code.castle.CastleRun.garlicked = true;
         code.castle.CastleRun.chaser.char.speed = 0;
         _root.manualSay(code.castle.CastleRun.chaser.char, "Hissss!\nI hate garlic!");
      }
   }
   static function PauseRunner($function)
   {
      delete code.castle.CastleRun.runner.char.avatar.onEnterFrame;
      code.castle.CastleRun.runner.currentPoint++;
      if($function != null && $function != "")
      {
         code.castle.CastleRun.__scene[$function]();
      }
   }
   static function ResumeRunner()
   {
      code.castle.CastleRun.NextPoint(code.castle.CastleRun.runner);
   }
   static function TimeOut()
   {
      code.castle.CastleRun.timeOut++;
      if(code.castle.CastleRun.timeOut >= 150)
      {
         delete code.castle.CastleRun.chaser.char.avatar.onEnterFrame;
         code.castle.CastleRun.timeOut = 0;
         code.castle.CastleRun.ResumeChaser();
      }
   }
   static function PauseChaser()
   {
      delete code.castle.CastleRun.chaser.char.avatar.onEnterFrame;
      code.castle.CastleRun.turnIntoBat = true;
      if(code.castle.CastleRun.chaser.char.vSpeed == 0 && code.castle.CastleRun.chaser.char.speed == 0)
      {
         code.castle.CastleRun.__scene.BramIntoBat();
      }
   }
   static function ResumeChaser()
   {
      code.castle.CastleRun.garlicked = false;
      _root.trc("RESUME CHASER!");
      code.castle.CastleRun.NextPoint(code.castle.CastleRun.chaser);
   }
   static function Distance($target, $char) /*: 3 2 1 */
   {
      return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
   }
}
