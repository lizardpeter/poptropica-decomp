class AeroBike extends MovieClip
{
   var char;
   var nextPhrase;
   var omega;
   var onEnterFrame;
   var onRelease;
   var pedal1;
   var pedal2;
   var pedalRadius;
   var playerIsOn;
   var running;
   var saveRelease;
   var seat;
   var spoke1;
   var spoke2;
   var spokeAngle;
   var timer;
   var wheel;
   var deg_per_rad = 57.29577951308232;
   var rad_per_deg = 0.017453292519943295;
   var slowSpeed = 0.1308996938995747;
   var fastSpeed = 0.2617993877991494;
   var phrases = ["Hmm... This gets a little\nboring after a while.","Exercise is really important.","I wonder if I should be\npatrolling the mall...","I sure have a lot\nof time on my hands.","I should definitely\nbuy one of these.","This is good training\nfor the Poptropolis Games!","I wish I had something\nto read. Maybe a book\nby Jeff Kinney.","It sure is creepy here at\nnight. I can\'t stop thinking\nabout the Jersey Devil.","Why don\'t my feet keep\nup with the pedals?"];
   var talkTimes = [300,700,1500,2500,4000,6000,12000,51000,101000];
   function AeroBike()
   {
      super();
      this.omega = 0;
      this.timer = 0;
      this.nextPhrase = 0;
      this.pedalRadius = this.spoke1._width;
      this.setAngle(6.283185307179586 * Math.random());
      this.playerIsOn = false;
   }
   function update()
   {
      this.spokeAngle += this.omega;
      if(this.playerIsOn)
      {
         this.timer++;
         if(this.timer == this.talkTimes[this.nextPhrase])
         {
            _root.manualSay(this.char,this.phrases[this.nextPhrase]);
            this.nextPhrase++;
         }
      }
      this.wheel._rotation += this.deg_per_rad * this.omega / 2;
      this.spoke1._rotation = this.spokeAngle * this.deg_per_rad;
      this.spoke2._rotation = 180 + this.spoke1._rotation;
      var _loc3_ = Math.cos(this.spokeAngle);
      var _loc4_ = Math.sin(this.spokeAngle);
      this.pedal1._x = this.spoke1._x + _loc3_ * this.pedalRadius;
      this.pedal1._y = this.spoke1._y + _loc4_ * this.pedalRadius;
      this.pedal1._rotation = -10 * _loc3_;
      this.pedal2._rotation = 10 * _loc3_;
      this.pedal2._x = this.spoke1._x - _loc3_ * this.pedalRadius;
      this.pedal2._y = this.spoke1._y - _loc4_ * this.pedalRadius;
   }
   function playerOn(mc)
   {
      this.char = mc;
      var _loc2_ = this.char.avatar;
      _loc2_.item._visible = false;
      _loc2_.head.eyes.gotoAndStop("open");
      _loc2_.head.mouth.gotoAndPlay("laugh");
      _loc2_.head.eyes.pupils.gotoAndStop("down");
      var _loc3_ = _loc2_.hand1;
      _loc3_.enterSave = _loc3_.onEnterFrame;
      delete _loc3_.onEnterFrame;
      _loc3_._visible = false;
      var _loc4_ = _loc3_.duplicateMovieClip("tempHand1",_loc2_.getNextHighestDepth());
      _loc4_._x = -61;
      _loc4_._y = -4;
      _loc2_.swing(_loc4_,_loc2_.arm1);
      _loc3_ = _loc2_.hand2;
      _loc3_.enterSave = _loc3_.onEnterFrame;
      delete _loc3_.onEnterFrame;
      _loc3_._visible = false;
      var _loc5_ = 0;
      while(_loc2_.getInstanceAtDepth(_loc5_ = _loc5_ - 1) != null)
      {
      }
      _loc4_ = _loc3_.duplicateMovieClip("tempHand2",_loc2_.getNextHighestDepth());
      _loc4_._x = -43;
      _loc4_._y = 0;
      _loc2_.swing(_loc4_,_loc2_.arm2);
      this.playerIsOn = true;
      this.char.enterSave = this.char.onEnterFrame;
      delete this.char.onEnterFrame;
      this.saveRelease = this.onRelease;
      this.onRelease = this.playerOff;
      this.char._x = this._x + this.seat._x;
      this.char._y = this._y + this.seat._y;
      this.char._xscale = - this.char.charScale;
      this.char.ground = this.char._y;
      this.running = false;
      this.char.avatar.gotoAndPlay("walk");
      this.timer = 0;
      this.onEnterFrame = this.rampUp;
   }
   function playerOff()
   {
      this.playerIsOn = false;
      var _loc3_ = this.char.avatar;
      _loc3_.item._visible = true;
      var _loc2_ = _loc3_.hand1;
      _loc2_.onEnterFrame = _loc2_.enterSave;
      _loc2_._visible = true;
      _loc2_ = _loc3_.hand2;
      _loc2_.onEnterFrame = _loc2_.enterSave;
      _loc2_._visible = true;
      _loc3_.tempHand1.removeMovieClip();
      _loc3_.tempHand2.removeMovieClip();
      this.char.onEnterFrame = this.char.enterSave;
      delete this.char.enterSave;
      this.char.action("stand");
      this.char.falling = true;
      this.char.ground = this.char._parent.baseGround;
      this.onRelease = this.saveRelease;
      this.onEnterFrame = this.rampDown;
   }
   function rampUp()
   {
      this.omega += (this.fastSpeed - this.omega) / 22;
      if(this.running == false && this.omega > this.slowSpeed)
      {
         this.running = true;
         this.char.avatar.gotoAndPlay("run");
      }
      else if(Math.abs(this.omega - this.fastSpeed) < 0.01)
      {
         this.omega = this.fastSpeed;
         this.onEnterFrame = this.update;
      }
      this.update();
   }
   function rampDown()
   {
      this.omega *= 0.94;
      this.update();
      if(this.omega <= 0)
      {
         this.omega = 0;
         delete this.onEnterFrame;
      }
   }
   function setAngle(theta)
   {
      this.spokeAngle = theta;
      this.spoke1._rotation = this.spokeAngle * this.deg_per_rad;
      this.spoke2._rotation = 180 + this.spoke1._rotation;
      var _loc2_ = Math.cos(this.spokeAngle);
      var _loc3_ = Math.sin(this.spokeAngle);
      this.pedal1._x = this.spoke1._x + _loc2_ * this.pedalRadius;
      this.pedal1._y = this.spoke1._y + _loc3_ * this.pedalRadius;
      this.pedal1._rotation = -10 * _loc2_;
      this.pedal2._rotation = 10 * _loc2_;
      this.pedal2._x = this.spoke1._x - _loc2_ * this.pedalRadius;
      this.pedal2._y = this.spoke1._y - _loc3_ * this.pedalRadius;
   }
}
