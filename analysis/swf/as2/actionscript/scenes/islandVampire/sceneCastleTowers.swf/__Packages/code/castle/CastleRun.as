class code.castle.CastleRun
{
   static var __scene;
   static var player;
   static var runPoints;
   static var runner = {};
   static var chaser = {};
   static var turnIntoBat = false;
   static var timeOut = 0;
   static var struggling = false;
   static var garlicked = false;
   function CastleRun()
   {
   }
   static function NextPoint($character)
   {
      function SettleOnPoint()
      {
         if($character.char.speed == 0 && $character.char.vSpeed == 0 && Distance(__scene["r" + $character.currentPoint],$character.char) < 20)
         {
            if($character == runner && Distance($character.char,player) < 150)
            {
               _root.trc(runner.currentPoint);
               if($character.currentPoint == 3)
               {
                  PauseRunner("ReadyBram");
               }
               else
               {
                  delete runner.char.avatar.onEnterFrame;
                  if(runner.currentPoint < runner.maxPoint)
                  {
                     runner.currentPoint++;
                     NextPoint(runner);
                  }
                  else
                  {
                     __scene.ActivateLadderHit();
                  }
               }
            }
            else if($character == chaser && Distance($character.char,runner.char) < 50)
            {
               _root.trc("Start Struggle!");
               delete $character.char.avatar.onEnterFrame;
               Struggle();
            }
            else if($character != runner && $character.currentPoint < runner.currentPoint && struggling == false)
            {
               if(turnIntoBat == false)
               {
                  _root.trc("Chaser Next Point");
                  delete $character.char.avatar.onEnterFrame;
                  if(chaser.currentPoint < chaser.maxPoint)
                  {
                     $character.currentPoint++;
                     NextPoint(chaser);
                  }
               }
               else
               {
                  delete $character.char.avatar.onEnterFrame;
                  __scene.BramIntoBat();
               }
            }
         }
      }
      if($character.char._y > __scene["r" + $character.currentPoint]._y)
      {
         $character.char.vSpeed = -25;
         if($character.char._x < __scene["r" + $character.currentPoint]._x)
         {
            $character.char._xscale = -100;
         }
         else
         {
            $character.char._xscale = 100;
         }
         com.greensock.TweenLite.to($character.char,1,{_x:__scene["r" + $character.currentPoint]._x});
      }
      $character.char.clickClipTarget(__scene["r" + $character.currentPoint]);
      $character.char.reachedTargetFunction = function()
      {
         $character.char.avatar.onEnterFrame = Delegate.create(this,SettleOnPoint);
      };
   }
   static function ResetCamera()
   {
      __scene.panChar = player;
      _root.takeClick._visible = false;
   }
   static function Struggle()
   {
      function CheckForGarlic()
      {
         if(_root.camera.scene.usedGarlic == true && Distance(chaser.char,player) < 100)
         {
            delete runner.char.sayFunction;
            delete chaser.char.sayFunction;
            _root.manualSay(chaser.char,"Aghh!\ngarlic!");
            chaser.char.action("grief");
            _global.setTimeout(Delegate.create(this,Dizzy),1600);
            NextPoint(runner);
            delete chaser.char.avatar.onEnterFrame;
            chaser.char.avatar.onEnterFrame = TimeOut;
            struggling = false;
         }
      }
      struggling = true;
      delete runner.char.avatar.onEnterFrame;
      delete chaser.char.avatar.onEnterFrame;
      if(chaser.currentPoint < chaser.maxPoint)
      {
         chaser.currentPoint++;
      }
      runner.currentPoint++;
      __scene._root.manualSay(runner.char,"Eeek!");
      runner.char.action("grief");
      runner.char.sayFunction = function()
      {
         delete runner.char.sayFunction;
         if(struggling == true)
         {
            switch(random(2))
            {
               case 0:
                  __scene._root.manualSay(chaser.char,"My sweet Annabelle!\nGive me a kiss!");
                  break;
               case 1:
                  __scene._root.manualSay(chaser.char,"At last my lovely Annabelle!\nWe can be together forever!");
            }
            chaser.char.sayFunction = function()
            {
               delete chaser.char.sayFunction;
               if(struggling == true)
               {
                  __scene._root.manualSay(runner.char,"Help me!\nUse the garlic on him!");
                  runner.char.action("grief");
                  runner.char.sayFunction = function()
                  {
                     delete runner.char.sayFunction;
                     __scene._root.manualSay(runner.char,"Hurry!\nI can\'t hold him off!");
                     runner.char.action("grief");
                     runner.char.sayFunction = function()
                     {
                        delete runner.char.sayFunction;
                        __scene._root.manualSay(chaser.char,"Mwahaha!\nNow I got you!");
                        chaser.char.action("laugh");
                        chaser.char.sayFunction = function()
                        {
                           delete chaser.char.sayFunction;
                           __scene._root.manualSay(runner.char,"Noooooooo!");
                           runner.char.action("grief");
                           __scene.FailScene();
                        };
                     };
                  };
               }
            };
         }
      };
      chaser.char.avatar.onEnterFrame = Delegate.create(chaser.char.avatar,CheckForGarlic);
   }
   static function Dizzy()
   {
      chaser.char.action("dizzy");
   }
   static function CheckForGarlic2()
   {
      if(_root.camera.scene.usedGarlic == true && Distance(chaser.char,player) < 100 && garlicked == false)
      {
         garlicked = true;
         chaser.char.speed = 0;
         _root.manualSay(chaser.char,"Hissss!\nI hate garlic!");
      }
   }
   static function PauseRunner($function)
   {
      delete runner.char.avatar.onEnterFrame;
      runner.currentPoint++;
      if($function != null && $function != "")
      {
         __scene[$function]();
      }
   }
   static function ResumeRunner()
   {
      NextPoint(runner);
   }
   static function TimeOut()
   {
      timeOut++;
      if(timeOut >= 150)
      {
         delete chaser.char.avatar.onEnterFrame;
         timeOut = 0;
         ResumeChaser();
      }
   }
   static function PauseChaser()
   {
      delete chaser.char.avatar.onEnterFrame;
      turnIntoBat = true;
      if(chaser.char.vSpeed == 0 && chaser.char.speed == 0)
      {
         __scene.BramIntoBat();
      }
   }
   static function ResumeChaser()
   {
      garlicked = false;
      _root.trc("RESUME CHASER!");
      NextPoint(chaser);
   }
   static function Distance($target, $char)
   {
      return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
   }
}
