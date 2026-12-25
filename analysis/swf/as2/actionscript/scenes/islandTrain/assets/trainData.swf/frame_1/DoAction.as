function initClueButton()
{
   clueButton.onRelease = doViewClues;
   clueButton.onRollOver = _root.useArrow;
   if(_root.camera.scene.char.avatar.checkEvent("train_startedInvestigation") == true)
   {
      clueButton._visible = true;
   }
   else
   {
      clueButton._visible = false;
   }
   clueButton.t = 0;
   clueButton.glow = new flash.filters.GlowFilter(16777215,0,8,8,2,2,false,false);
}
function cluesLoaded()
{
   cluesReady = true;
   if(charsReady == true)
   {
      _root.camera.scene.trainDataLoaded(clueManager);
      if(_root.camera.scene.char.avatar.checkEvent("train_foundManuscript"))
      {
         swapReporterSay();
      }
   }
}
function loadTrainChars(charList)
{
   if(charList == null || charList.length == 0)
   {
      trainCharsLoaded(charList);
      return undefined;
   }
   var _loc5_ = _root.camera.scene.char.avatar;
   var _loc4_ = TrainChars.Porter;
   _loc4_[0] = _loc5_.gender;
   _loc4_[2] = _loc5_.skinColor;
   _loc4_[3] = _loc5_.hairColor;
   _loc4_[5] = _loc5_.mouthFrame;
   var _loc3_ = charList.length - 1;
   while(_loc3_ >= 0)
   {
      charList[_loc3_].loadMovie("char.swf");
      _loc3_ = _loc3_ - 1;
   }
   this.onEnterFrame = function()
   {
      var _loc2_ = charList.length - 1;
      while(_loc2_ >= 0)
      {
         if(charList[_loc2_].loadingFinished != true)
         {
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
      delete this.onEnterFrame;
      trainCharsLoaded(charList);
   };
}
function trainCharsLoaded(charList)
{
   var _loc5_;
   var _loc3_;
   var _loc7_ = [0,0,0,0,"specific"];
   var _loc4_ = charList.length - 1;
   while(_loc4_ >= 0)
   {
      _loc3_ = charList[_loc4_];
      _loc5_ = TrainChars[_loc3_._name];
      _loc3_.createNPC.apply(_loc3_,_loc7_.concat(_loc5_));
      _loc3_.avatar.nextFrame();
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.interaction = "none";
      _loc3_.targetFunction = doChatMenu;
      _loc4_ = _loc4_ - 1;
   }
   charsReady = true;
   if(cluesReady == true)
   {
      _root.camera.scene.trainDataLoaded(clueManager);
      if(_root.camera.scene.char.avatar.checkEvent("train_foundManuscript"))
      {
         swapReporterSay();
      }
   }
   clueManager.addClueListener(this);
}
function onAddClue(clue)
{
   var _loc2_ = this.attachMovie("ClueClip","clueClip",this.getNextHighestDepth());
   _loc2_._x = 100;
   _loc2_._y = 520;
   _loc2_.gotoAndStop(clue.getID());
   _loc2_.enabled = false;
   _loc2_.wait = 0;
   _loc2_.onEnterFrame = shrinkIn;
}
function shrinkIn()
{
   this._y += (380 - this._y) / 4;
   this.wait++;
   if(this.wait > 30)
   {
      this.vx = 0;
      this.vy = 0;
      this.ax = 0;
      this.ay = 0;
      this.damp = 0.9;
      this.onEnterFrame = shrinkOut;
   }
}
function shrinkOut()
{
   this.ax += (clueButton._x - this._x) / 20;
   this.ay += (clueButton._y - this._y) / 20;
   if(this.ax < -1)
   {
      this.ax = -1;
   }
   if(this.ay > 1)
   {
      this.ay = 1;
   }
   this.vx += this.ax;
   this.vy += this.ay;
   this.vx *= this.damp;
   this.vy *= this.damp;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 6;
   if(this._xscale <= 10)
   {
      clueButton.onEnterFrame = doGlow;
      this.removeMovieClip();
   }
}
function doGlow()
{
   this.t += 0.15;
   this.glow.alpha = Math.sin(this.t);
   this._xscale = this._yscale = 100 + 10 * Math.sin(this.t);
   this.filters = [this.glow];
   if(this.t >= 3.141592653589793)
   {
      this.t = 0;
      this.filters = [];
      this._xscale = this._yscale = 100;
      delete this.onEnterFrame;
   }
}
function doViewClues()
{
   _root.trainChatChar = null;
   _root.popup("Train/interrogation.swf",true,true);
}
function showClueButton()
{
   clueButton._visible = true;
   clueButton.onEnterFrame = doGlow;
}
function doFadeIn()
{
   this._alpha += 4;
   if(this._alpha > 100)
   {
      this._alpha = 100;
      if(this.t != 0)
      {
         this.onEnterFrame = doGlow;
      }
      else
      {
         delete this.onEnterFrame;
      }
   }
}
function swapReporterSay()
{
   var _loc4_ = new SayText("npc","Did you find the device in Twain\'s cabin?");
   var _loc3_ = new SayText("char","Nope. Dead end.");
   var _loc1_ = clueManager.getClue(1);
   var _loc2_ = _loc1_.getResponse("NyTimes");
   _loc2_.sequence = [_loc4_,_loc3_];
   _loc1_ = clueManager.getClue(3);
   _loc2_ = _loc1_.getResponse("NyTimes");
   _loc2_.sequence = [_loc4_,_loc3_];
}
function doChatMenu()
{
   _root.trainChatChar = this;
   _root.popup("Train/interrogation.swf",true,true);
}
var charsReady = false;
var cluesReady = false;
var clueManager = new ClueManager(this);
clueManager.loadClues();
initClueButton();
