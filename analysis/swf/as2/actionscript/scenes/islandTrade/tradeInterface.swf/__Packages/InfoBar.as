class InfoBar extends MovieClip
{
   var blink;
   var col;
   var fld;
   var fldCargoTot;
   var fldGold;
   var fldPort;
   var hideFunc;
   var lock;
   var nxtDepth;
   var oldCargo;
   var oldGold;
   var onEnterFrame;
   var player;
   var showFunc;
   var spin;
   var t;
   var vx;
   var vy;
   function InfoBar()
   {
      super();
      this.nxtDepth = 1;
      this.lock = 0;
      this.oldCargo = new Array();
   }
   function setInfo()
   {
      this.oldGold = this.player.gold;
      TradeIsland.FixField(this.fldGold,TradeIsland.CommaNum(this.oldGold));
      var _loc3_ = this.player.ship.getCargos();
      this.oldCargo.length = _loc3_.length;
      var _loc4_ = 0;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         this["fldCargo" + _loc2_].text = this.oldCargo[_loc2_] = _loc3_[_loc2_];
         _loc4_ += _loc3_[_loc2_];
         _loc2_ = _loc2_ - 1;
      }
      var _loc5_ = this.player.ship.getSpace() + _loc4_;
      TradeIsland.FixField(this.fldCargoTot,_loc4_ + "/" + _loc5_);
   }
   function doShow(p)
   {
      this.player = p;
      if(this.player.curPort == null)
      {
         this.fldPort.text = "At Sea";
      }
      else
      {
         this.fldPort.text = this.player.curPort.name;
      }
      this.setInfo();
      this.lock = 1;
      this.player.addEventListener("statsChanged",this);
      this.player.addEventListener("noCargoSpace",this);
      this._visible = true;
      this.onEnterFrame = this.showFunc;
   }
   function statsChanged(e)
   {
      var _loc4_ = this.player.gold - this.oldGold;
      if(_loc4_ != 0)
      {
         this.oldGold = this.player.gold;
         TradeIsland.FixField(this.fldGold,TradeIsland.CommaNum(this.oldGold));
         this.fldChanged(this.fldGold,_loc4_);
         this.coinBurst(this.fldGold._x,this.fldGold._y);
      }
      var _loc3_ = this.player.ship.getCargos();
      var _loc6_ = 0;
      var _loc5_;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc4_ = _loc3_[_loc2_] - this.oldCargo[_loc2_];
         _loc6_ += _loc3_[_loc2_];
         if(_loc4_ != 0)
         {
            _loc5_ = this["fldCargo" + _loc2_];
            _loc5_.text = this.oldCargo[_loc2_] = _loc3_[_loc2_];
            this.fldChanged(_loc5_,_loc4_);
         }
         _loc2_ = _loc2_ - 1;
      }
      var _loc7_ = this.player.ship.getSpace() + _loc6_;
      TradeIsland.FixField(this.fldCargoTot,_loc6_ + "/" + _loc7_);
   }
   function fldChanged(fld, amt)
   {
      var _loc2_ = this.attachMovie("FloatText","ft" + this.nxtDepth,this.nxtDepth++);
      _loc2_._x = fld._x;
      _loc2_._y = fld._y + 14;
      if(amt < 0)
      {
         _loc2_.fld.textColor = "0xFF0000";
         TradeIsland.FixField(_loc2_.fld,amt.toString());
      }
      else
      {
         TradeIsland.FixField(_loc2_.fld,"+" + amt);
      }
      this.lock = this.lock + 1;
      _loc2_.onEnterFrame = this.floatUp;
   }
   function coinBurst(x, y)
   {
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ <= 4)
      {
         _loc2_ = this.attachMovie("Coin","c" + this.nxtDepth,this.nxtDepth++);
         _loc2_._x = x;
         _loc2_._y = y;
         _loc2_.vx = -3 + 2 * _loc3_;
         _loc2_.vy = -4 - 6 * Math.random();
         _loc2_.spin = -0.2 + 0.4 * Math.random();
         _loc2_.t = 0;
         _loc2_._rotation = 64 * Math.random();
         _loc2_._xscale = _loc2_._yscale = 50 + 40 * Math.random();
         _loc2_.onEnterFrame = this.doFall;
         _loc3_ = _loc3_ + 1;
      }
   }
   function doFall()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 0.8;
      this._yscale -= 1.5;
      this._xscale = this._yscale * Math.sin(this.t);
      this.t += this.spin;
      if(this._yscale <= 30)
      {
         this.removeMovieClip();
      }
   }
   function doHide()
   {
      if(this._visible == false)
      {
         return undefined;
      }
      this.lock = this.lock - 1;
      if(this.lock <= 0)
      {
         this.lock = 0;
         this.player.removeEventListener("statsChanged",this);
         this.player.removeEventListener("noCargoSpace",this);
         this.onEnterFrame = this.hideFunc;
      }
   }
   function noCargoSpace(e)
   {
      this.lock = this.lock + 1;
      var _loc2_ = this.createEmptyMovieClip("flasher",this.nxtDepth++);
      _loc2_.fld = this.fldCargoTot;
      _loc2_.t = 0;
      _loc2_.blink = 16711680;
      _loc2_.col = this.fldCargoTot.textColor;
      _loc2_.onEnterFrame = this.blinkFld;
   }
   function blinkFld()
   {
      if(this.t % 6 == 0)
      {
         if(this.fld.textColor == this.col)
         {
            this.fld.textColor = this.blink;
         }
         else
         {
            this.fld.textColor = this.col;
         }
      }
      if(++this.t > 40)
      {
         this.fld.textColor = this.col;
         this._parent.doHide();
         this.removeMovieClip();
      }
   }
   function floatUp()
   {
      this._y -= 1.5;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this._parent.doHide();
         this.removeMovieClip();
      }
   }
}
