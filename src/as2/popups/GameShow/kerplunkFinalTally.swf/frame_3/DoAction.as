function runScores1()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         char1.action("wave");
         screen.nameText._visible = true;
         screen.nameText.text = c1Name;
         screen.timer._visible = true;
         convertTime(score1);
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait == 110)
            {
               screen.nameText._visible = false;
               screen.timer._visible = false;
            }
            if(wait > 120)
            {
               if(score2 > score1)
               {
                  char2.action("cry");
               }
               else
               {
                  char2.action("wave");
                  char1.action("cry");
               }
               screen.nameText._visible = true;
               screen.nameText.text = c2Name;
               screen.timer._visible = true;
               convertTime(score2);
               wait = 0;
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait == 110)
                  {
                     screen.nameText._visible = false;
                     screen.timer._visible = false;
                  }
                  if(wait > 120)
                  {
                     char.action("laugh");
                     if(score2 > score1)
                     {
                        char1.action("cry");
                     }
                     else
                     {
                        char2.action("cry");
                     }
                     screen.nameText._visible = true;
                     screen.nameText.text = cName;
                     screen.timer._visible = true;
                     convertTime(charScore);
                     wait = 0;
                     this.onEnterFrame = function()
                     {
                        wait++;
                        if(wait == 110)
                        {
                           screen.nameText._visible = false;
                           screen.timer._visible = false;
                        }
                        if(wait > 120)
                        {
                           screen.timer._visible = true;
                           if(score1 > score2)
                           {
                              if(score2 > charScore)
                              {
                                 screen.nameText.text = cName;
                                 char.action("laugh");
                                 _root.camera.scene.winCourse1();
                              }
                              else
                              {
                                 screen.nameText.text = c2Name;
                                 char2.action("laugh");
                                 _root.camera.scene.loseCourse1();
                              }
                           }
                           else if(score1 > charScore)
                           {
                              screen.nameText.text = cName;
                              char.action("laugh");
                              _root.camera.scene.winCourse1();
                           }
                           else
                           {
                              screen.nameText.text = c1Name;
                              char1.action("laugh");
                              _root.camera.scene.loseCourse1();
                           }
                           screen.nameText._visible = true;
                           screen.timer.text = "WINNER";
                           delete this.onEnterFrame;
                        }
                     };
                  }
               };
            }
         };
      }
   };
}
function runScores2()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         char.action("wave");
         screen.nameText._visible = true;
         screen.nameText.text = cName;
         screen.timer._visible = true;
         convertTime(charScore);
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait == 110)
            {
               screen.nameText._visible = false;
               screen.timer._visible = false;
            }
            if(wait > 120)
            {
               if(score2 > charScore)
               {
                  char2.action("cry");
               }
               else
               {
                  char2.action("wave");
                  char.action("cry");
               }
               screen.nameText._visible = true;
               screen.nameText.text = c2Name;
               screen.timer._visible = true;
               convertTime(score2);
               wait = 0;
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait == 110)
                  {
                     screen.nameText._visible = false;
                     screen.timer._visible = false;
                  }
                  if(wait > 120)
                  {
                     char1.action("wave");
                     if(score1 > charScore)
                     {
                        char1.action("cry");
                     }
                     else
                     {
                        char2.action("cry");
                     }
                     screen.nameText._visible = true;
                     screen.nameText.text = c1Name;
                     screen.timer._visible = true;
                     convertTime(score1);
                     wait = 0;
                     this.onEnterFrame = function()
                     {
                        wait++;
                        if(wait == 110)
                        {
                           screen.nameText._visible = false;
                           screen.timer._visible = false;
                        }
                        if(wait > 120)
                        {
                           screen.timer._visible = true;
                           if(score1 > score2)
                           {
                              if(score2 > charScore)
                              {
                                 screen.nameText.text = cName;
                                 char.action("laugh");
                                 _root.camera.scene.winCourse2();
                              }
                              else
                              {
                                 screen.nameText.text = c2Name;
                                 char2.action("laugh");
                                 _root.camera.scene.loseCourse2();
                              }
                           }
                           else if(score1 > charScore)
                           {
                              screen.nameText.text = cName;
                              char.action("laugh");
                              _root.camera.scene.winCourse2();
                           }
                           else
                           {
                              screen.nameText.text = c1Name;
                              char1.action("laugh");
                              _root.camera.scene.loseCourse2();
                           }
                           screen.nameText._visible = true;
                           screen.timer.text = "WINNER";
                           delete this.onEnterFrame;
                        }
                     };
                  }
               };
            }
         };
      }
   };
}
function runScores3() /*: 7 */
{
   var wait = 0;
   this.onEnterFrame = function() /*: 7 */
   {
      wait++;
      if(wait > 30)
      {
         char.action("wave");
         screen.nameText._visible = true;
         screen.nameText.text = cName;
         screen.timer._visible = true;
         convertTime(charScore);
         wait = 0;
         this.onEnterFrame = function() /*: 7 */
         {
            wait++;
            if(wait == 110)
            {
               screen.nameText._visible = false;
               screen.timer._visible = false;
            }
            if(wait > 120)
            {
               if(score2 > charScore)
               {
                  char2.action("cry");
               }
               else
               {
                  char2.action("wave");
                  char.action("cry");
               }
               screen.nameText._visible = true;
               screen.nameText.text = c2Name;
               screen.timer._visible = true;
               convertTime(score2);
               wait = 0;
               this.onEnterFrame = function() /*: 7 */
               {
                  wait++;
                  if(wait == 110)
                  {
                     screen.nameText._visible = false;
                     screen.timer._visible = false;
                  }
                  if(wait > 120)
                  {
                     char1.action("wave");
                     if(score1 > charScore)
                     {
                        char1.action("cry");
                     }
                     else
                     {
                        char2.action("cry");
                     }
                     screen.nameText._visible = true;
                     screen.nameText.text = c1Name;
                     screen.timer._visible = true;
                     convertTime(score1);
                     wait = 0;
                     this.onEnterFrame = function() /*: 7 */
                     {
                        wait++;
                        if(wait == 110)
                        {
                           screen.nameText._visible = false;
                           screen.timer._visible = false;
                        }
                        if(wait > 120)
                        {
                           screen.timer._visible = true;
                           if(score1 > score2)
                           {
                              if(score2 > charScore)
                              {
                                 screen.nameText.text = cName;
                                 char.action("laugh");
                                 caurina.transitions.Tweener.addTween(bg, {_x: 392, time: 2, transition: "easeInOutSine"});
                                 caurina.transitions.Tweener.addTween(screen, {_x: 390, time: 2, transition: "easeInOutSine"});
                                 caurina.transitions.Tweener.addTween(floaters, {_x: 389, time: 2, transition: "easeInOutSine"});
                                 caurina.transitions.Tweener.addTween(charHolder, {_x: 344, time: 2, transition: "easeInOutSine", onComplete: inventorWalkIn});
                              }
                              else
                              {
                                 screen.nameText.text = c2Name;
                                 char2.action("laugh");
                                 _root.camera.scene.loseCourse2();
                              }
                           }
                           else if(score1 > charScore)
                           {
                              screen.nameText.text = cName;
                              char.action("laugh");
                              caurina.transitions.Tweener.addTween(bg, {_x: 392, time: 2, transition: "easeInOutSine"});
                              caurina.transitions.Tweener.addTween(screen, {_x: 390, time: 2, transition: "easeInOutSine"});
                              caurina.transitions.Tweener.addTween(floaters, {_x: 389, time: 2, transition: "easeInOutSine"});
                              caurina.transitions.Tweener.addTween(charHolder, {_x: 344, time: 2, transition: "easeInOutSine", onComplete: inventorWalkIn});
                           }
                           else
                           {
                              screen.nameText.text = c1Name;
                              char1.action("laugh");
                              _root.camera.scene.loseCourse2();
                           }
                           screen.nameText._visible = true;
                           screen.timer.text = "WINNER";
                           delete this.onEnterFrame;
                        }
                     };
                  }
               };
            }
         };
      }
   };
}
function inventorWalkIn()
{
   _root.trc("walkingIn");
   char3.clickClipTarget(inventorTarget);
   char3.reachedTargetFunction = function()
   {
      char3.coordinates.x = 20;
      char3.coordinates.y = 0;
      char3.localToGlobal(char3.coordinates);
      char3.coordinates.x += 25;
      char3.talkHeight = 120;
      _root.sayDepth = _root.popupDepth + 10;
      _root.camera.scene.pausedGame = false;
      _root.manualSay(char3, "Congratulations, " + cName + "!\nYou've managed to win\nKerplunk! Unbelievable!");
      char3.sayFunction = function()
      {
         _root.camera.scene.winCourse3();
      };
      delete this.reachedTargetFunction;
   };
}
function convertTime(t)
{
   var _loc3_ = Math.floor(t / 31 / 60);
   var _loc1_ = Math.floor(t / 31) - _loc3_ * 60;
   var _loc2_ = "";
   if(_loc1_ < 10)
   {
      _loc2_ = "0";
   }
   else
   {
      _loc2_ = "";
   }
   if(_loc1_ == 60)
   {
      _loc1_ = 0;
      _loc3_++;
   }
   screen.timer.text = String(_loc3_) + ":" + _loc2_ + String(_loc1_);
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
char._alpha = 100;
char1._alpha = 100;
char2._alpha = 100;
char3._alpha = 100;
delete char.onRollOver;
delete char.onRelease;
delete char.onPress;
delete char1.onRollOver;
delete char1.onRelease;
delete char1.onPress;
delete char2.onRollOver;
delete char2.onRelease;
delete char2.onPress;
delete char3.onRollOver;
delete char3.onRelease;
delete char3.onPress;
var score1 = 0;
var score2 = 0;
var charScore = _root.camera.scene.time;
var cName = _root.camera.scene.cName;
var c1Name = "Super Sweet";
var c2Name = "Skippy";
screen.contestantText._visible = false;
screen.timer._visible = false;
screen.nameText._visible = false;
if(_root.camera.scene.roomName == "Kerplunk 1")
{
   score1 = randRange(charScore + 60, charScore + 3720);
   score2 = randRange(charScore + 60, charScore + 3720);
   runScores1();
}
if(_root.camera.scene.roomName == "Kerplunk 2")
{
   score1 = randRange(charScore + 60, charScore + 3720);
   score2 = randRange(charScore + 60, charScore + 3720);
   runScores2();
}
if(_root.camera.scene.roomName == "Kerplunk 3")
{
   score1 = randRange(charScore + 60, charScore + 3720);
   score2 = randRange(charScore + 60, charScore + 3720);
   runScores3();
}
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
