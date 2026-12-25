function doPoly()
{
   moveDial();
   movePaper();
   drawLine();
}
function stopPoly()
{
   movePaper();
}
function moveDial()
{
   dial._rotation = Math.random() * dialMultiplier - dialMultiplier / 2;
   t += 0.5 + Math.random() * 2;
   dial._rotation = (Math.random() * 2 + dialMultiplier) * Math.sin(t);
}
function movePaper()
{
   drawing._x += speed;
}
function drawLine()
{
   vertical = dial._width * Math.sin(dial._rotation / 180 * 3.141592653589793);
   drawing.lineTo(- (drawing._x + 110),vertical);
}
function askQuestion()
{
   switch(qNum)
   {
      case 1:
         q = "What is your name?";
         a1 = "Happy Foot";
         a2 = _root.avatar.FunBrain_so.data.firstName + " " + _root.avatar.FunBrain_so.data.lastName;
         a3 = "Laser Lips";
         c = 2;
         break;
      case 2:
         q = "What Poptropica island are you on?";
         a1 = "I am on Counterfeit Island.";
         a2 = "I am on Shark Tooth Island.";
         a3 = "I am on La La Land.";
         c = 1;
         break;
      case 3:
         q = "Did anyone contact you about “The Scream”?";
         a1 = "Yes, you just did.";
         a2 = "Yes, a strange man.";
         a3 = "Yes, Santa Claus.";
         c = 2;
         break;
      case 4:
         q = "Why were you at the museum last night?";
         a1 = "I love museums!";
         a2 = "I was trying to protect “The Scream”.";
         a3 = "I sleep walk.";
         c = 2;
         break;
      case 5:
         q = "Why were you hanging from the lamp above “The Scream”?";
         a1 = "I’m half monkey and like hanging on things.";
         a2 = "I was fixing a light bulb.";
         a3 = "I was trying to catch the thief.";
         c = 3;
         break;
      case 6:
         q = "Do you know the Black Widow?";
         a1 = "No, I don’t know the Black Widow.";
         a2 = "Yes, I am the Black Widow.";
         a3 = "Yes, I was bitten by one once.";
         c = 1;
   }
   question.text = q;
   answer1.text = a1;
   answer2.text = a2;
   answer3.text = a3;
   var _loc2_ = 1;
   while(_loc2_ <= 3)
   {
      if(_loc2_ == c)
      {
         scene["btn" + _loc2_].onRelease = answeredCorrectly;
      }
      else
      {
         scene["btn" + _loc2_].onRelease = answeredWrong;
      }
      _loc2_ = _loc2_ + 1;
   }
   _root.useArrow();
   dialMultiplier = minMul;
}
function disableButtons()
{
   _root.pointer.gotoAndStop("loading");
   var _loc2_ = 1;
   while(_loc2_ <= 3)
   {
      delete scene["btn" + _loc2_].onRelease;
      _loc2_ = _loc2_ + 1;
   }
}
function answeredCorrectly()
{
   disableButtons();
   scene["light" + qNum].i = 0;
   scene["light" + qNum].frame = 2;
   scene["light" + qNum].onEnterFrame = flashLight;
   changeQ.gotoAndPlay(2);
   changeQ.onEnterFrame = nextQuestion;
}
function nextQuestion()
{
   if(this.state == "closed")
   {
      if(qNum < 6)
      {
         qNum++;
         askQuestion();
      }
      else
      {
         this.stop();
         win();
      }
   }
   else if(this.state == "open")
   {
      delete this.onEnterFrame;
   }
}
function answeredWrong()
{
   disableButtons();
   dialMultiplier = maxMul;
   scene["light" + qNum].i = 0;
   scene["light" + qNum].frame = 3;
   scene["light" + qNum].onEnterFrame = flashLight;
}
function flashLight()
{
   if(this.i == 0)
   {
      this.j = 0;
      this.i = 1;
      this.gotoAndStop(this.frame);
   }
   if(this.i == 1)
   {
      switch(this.j)
      {
         case 15:
            this.gotoAndStop(1);
            break;
         case 30:
            this.gotoAndStop(this.frame);
            break;
         case 45:
            this.gotoAndStop(1);
            break;
         case 60:
            this.gotoAndStop(this.frame);
            break;
         case 75:
            if(this.frame == 3)
            {
               this.gotoAndStop(1);
            }
            this.i = 2;
      }
      this.j++;
   }
   else if(this.i == 2)
   {
      this.i = 0;
      delete this.onEnterFrame;
      askQuestion();
   }
}
function win()
{
   onEnterFrame = stopPoly;
   speed = 10;
   _root.camera.scene.completeInterrogation();
   _root.popupBack.btnClose.onRelease();
}
var qNum = 1;
var q;
var a1;
var a2;
var a3;
var c;
var scene = this;
var t = 0;
var speed = 1;
var drawPos = 0;
var count = 0;
drawing.lineStyle(1,10040064,100);
drawing.moveTo(-110,0);
var minMul = 0.2;
var maxMul = 10;
onEnterFrame = doPoly;
dialMultiplier = minMul;
btn1.onRelease = function()
{
   if(dialMultiplier == minMul)
   {
      dialMultiplier = maxMul;
   }
   else
   {
      dialMultiplier = minMul;
   }
};
qNum = 1;
askQuestion();
