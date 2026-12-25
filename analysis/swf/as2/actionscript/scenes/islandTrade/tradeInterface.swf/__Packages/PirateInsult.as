class PirateInsult
{
   var _visible;
   var _xscale;
   var _yscale;
   var onEnterFrame;
   static var Clip;
   static var Name;
   static var pid;
   function PirateInsult()
   {
   }
   static function Init(mc)
   {
      Clip = mc;
      mc._visible = false;
      pid = -1;
      var _loc2_ = _root.camera.scene.char.avatar.FunBrain_so;
      if(_loc2_.data.firstName != null)
      {
         Name = _loc2_.data.firstName + " " + _loc2_.data.lastName;
      }
      else
      {
         Name = "Sailor";
      }
   }
   static function DoShow(pName)
   {
      if(pid != -1)
      {
         return undefined;
      }
      Clip.fld.autoSize = "center";
      Clip.fld.text = pName + " says, \"" + GetInsult() + "\"";
      Clip.back._height = Clip.fld._height + 10;
      Clip._xscale = Clip._yscale = 0;
      Clip._visible = true;
      Clip.onEnterFrame = function()
      {
         this._xscale = this._yscale += 8;
         if(this._xscale >= 100)
         {
            delete this.onEnterFrame;
         }
      };
      pid = setInterval(DoHide,8000);
   }
   static function DoHide()
   {
      if(pid == -1)
      {
         return undefined;
      }
      Clip.onEnterFrame = function()
      {
         this._xscale = this._yscale -= 10;
         if(this._xscale <= 0)
         {
            this._visible = false;
            pid = -1;
         }
      };
      clearInterval(pid);
   }
   static function GetInsult()
   {
      var _loc1_ = "";
      if(Math.random() < 0.6)
      {
         _loc1_ += getExclaim() + ", " + Name + "! ";
      }
      var _loc2_ = Math.random();
      if(_loc2_ < 0.4)
      {
         _loc1_ += "Yer nothing but " + getA(getAdj()) + " " + getNoun() + "!";
      }
      else if(_loc2_ < 0.8)
      {
         _loc1_ += "Is that yer ship or " + getA(getDesc()) + " " + getShip() + "?";
      }
      else if(_loc2_ < 0.9)
      {
         _loc1_ += "I\'ll send ye down to Davy Jones!";
      }
      else
      {
         _loc1_ += "I never seen such " + getA(getAdj()) + " " + getNoun() + "!";
      }
      return _loc1_;
   }
   static function getAdj()
   {
      var _loc1_ = ["vile","mutinous","salty","awful","villainous","shark faced","filthy","traitorous","one-eyed","peg legged","ugly","scurvy","land-lubbing","mangy","flea-ridden","pot-bellied"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getNoun()
   {
      var _loc1_ = ["sea dog","buccaneer","bilge-rat","corsair","land-lubber","sea slug","barnacle","jellyfish","biscuit eater","cabin boy","skulldugger","scalliwag","pirate","varlet","sea urchin"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getDesc()
   {
      var _loc1_ = ["leaky","moldy","grimey","creaking","ancient","slimey","wretched","overgrown","bloated","floating","sinking","rusty"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getA(s)
   {
      var _loc1_ = s.charAt(0);
      if(_loc1_ == "a" || _loc1_ == "e" || _loc1_ == "i" || _loc1_ == "o" || _loc1_ == "u")
      {
         return "an " + s;
      }
      return "a " + s;
   }
   static function getShip()
   {
      var _loc1_ = ["turtle","whale","squid","octopus","krakken","anchor","plank of driftwood","porpoise"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getExclaim()
   {
      var _loc1_ = ["Ahoy","Blimey","Avast","Shiver me timbers","Yo-Ho","Jiggery Pokery","Heave-to","Weigh anchor","Walk the plank"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
}
