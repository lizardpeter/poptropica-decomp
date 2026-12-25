function startMessage()
{
   screenMessage._visible = true;
   screenMessage.t = 0;
   screenMessage.onEnterFrame = function()
   {
      this.t += 0.2;
      this._alpha = 200 * Math.sin(this.t) + 250;
   };
}
function selectDestination()
{
   if(this.desc[0] == _root.desc)
   {
      _root.manualSay(char, "I'm already here.");
      _root.closePopup();
   }
   else
   {
      _root.camera.scene.jet.desc = this.desc;
      _root.camera.scene.jet.takeOff();
      delete _root.closePopupFunction;
      _root.closePopup();
   }
}
function showScreen(frameNumber)
{
   screen.gotoAndStop(frameNumber);
   screen._alpha = 0;
   screen.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function hideScreen()
{
   screen.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._alpha -= 10;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
}
function checkIfWon()
{
   gamesWon = 0;
   if(char.avatar.checkEvent("gameshow_wonSpin"))
   {
      gamesWon++;
      light3.nextFrame();
   }
   if(char.avatar.checkEvent("gameshow_passedYoshi"))
   {
      gamesWon++;
      light6.nextFrame();
   }
   if(char.avatar.checkEvent("gameshow_wonScaredy"))
   {
      gamesWon++;
      light2.nextFrame();
   }
   if(char.avatar.checkEvent("gameshow_wonBrainiacs"))
   {
      gamesWon++;
      light5.nextFrame();
   }
   if(char.avatar.checkEvent("gameshow_wonKerplunk"))
   {
      gamesWon++;
      light4.nextFrame();
   }
   if(char.avatar.checkItem(1022))
   {
      light1.nextFrame();
   }
   if(gamesWon >= 5)
   {
      wonAllGames = true;
   }
   else
   {
      wonAllGames = false;
   }
}
char = _root.camera.scene.char;
_root.closePopupFunction = function()
{
   delete _root.closePopupFunction;
   _root.camera.scene.jet.cancelJet();
};
btn1.desc = ["GameShowMain", 3430, -200];
btn2.desc = ["Istanbul", 60, -200];
btn3.desc = ["Miami", 580, -200];
btn4.desc = ["BuenosAires", 3247, -200];
btn5.desc = ["Moscow", 562, -200];
btn6.desc = ["Tokyo", 178, -200];
screen._alpha = 0;
screenMessage._visible = false;
for(i = 1; i <= 6; i++)
{
   btn = this["btn" + i];
   btn.frameNum = i;
   btn.onRollOver = function()
   {
      _root.useArrow();
      showScreen(this.frameNum);
   };
   btn.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
      hideScreen();
   };
   btn.onRelease = selectDestination;
}
checkIfWon();
if(!char.avatar.checkItem(1022) && wonAllGames)
{
   startMessage();
}
