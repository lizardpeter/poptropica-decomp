class PirateInsult
{
   function PirateInsult()
   {
   }
   static function Init(mc)
   {
      PirateInsult.Clip = mc;
      mc._visible = false;
      PirateInsult.pid = -1;
      var _loc2_ = _root.camera.scene.char.avatar.FunBrain_so;
      if(_loc2_.data.firstName != null)
      {
         PirateInsult.Name = _loc2_.data.firstName + " " + _loc2_.data.lastName;
      }
      else
      {
         PirateInsult.Name = "Sailor";
      }
   }
   static function DoShow(pName)
   {
      if(PirateInsult.pid != -1)
      {
         return;
      }
      PirateInsult.Clip.fld.autoSize = "center";
      PirateInsult.Clip.fld.text = pName + " says, \"" + PirateInsult.GetInsult() + "\"";
      PirateInsult.Clip.back._height = PirateInsult.Clip.fld._height + 10;
      PirateInsult.Clip._xscale = PirateInsult.Clip._yscale = 0;
      PirateInsult.Clip._visible = true;
      PirateInsult.Clip.onEnterFrame = function()
      {
         this._xscale = this._yscale += 8;
         if(this._xscale >= 100)
         {
            delete this.onEnterFrame;
         }
      };
      PirateInsult.pid = setInterval(PirateInsult.DoHide, 8000);
   }
   static function DoHide()
   {
      if(PirateInsult.pid == -1)
      {
         return;
      }
      PirateInsult.Clip.onEnterFrame = function()
      {
         this._xscale = this._yscale -= 10;
         if(this._xscale <= 0)
         {
            this._visible = false;
            PirateInsult.pid = -1;
         }
      };
      clearInterval(PirateInsult.pid);
   }
   static function GetInsult()
   {
      var _loc1_ = "";
      if(Math.random() < 0.6)
      {
         _loc1_ += PirateInsult.getExclaim() + ", " + PirateInsult.Name + "! ";
      }
      var _loc2_ = Math.random();
      if(_loc2_ < 0.4)
      {
         _loc1_ += "Yer nothing but " + PirateInsult.getA(PirateInsult.getAdj()) + " " + PirateInsult.getNoun() + "!";
      }
      else if(_loc2_ < 0.8)
      {
         _loc1_ += "Is that yer ship or " + PirateInsult.getA(PirateInsult.getDesc()) + " " + PirateInsult.getShip() + "?";
      }
      else if(_loc2_ < 0.9)
      {
         _loc1_ += "I'll send ye down to Davy Jones!";
      }
      else
      {
         _loc1_ += "I never seen such " + PirateInsult.getA(PirateInsult.getAdj()) + " " + PirateInsult.getNoun() + "!";
      }
      return _loc1_;
   }
   static function getAdj()
   {
      var _loc1_ = ["vile", "mutinous", "salty", "awful", "villainous", "shark faced", "filthy", "traitorous", "one-eyed", "peg legged", "ugly", "scurvy", "land-lubbing", "mangy", "flea-ridden", "pot-bellied"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getNoun()
   {
      var _loc1_ = ["sea dog", "buccaneer", "bilge-rat", "corsair", "land-lubber", "sea slug", "barnacle", "jellyfish", "biscuit eater", "cabin boy", "skulldugger", "scalliwag", "pirate", "varlet", "sea urchin"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getDesc()
   {
      var _loc1_ = ["leaky", "moldy", "grimey", "creaking", "ancient", "slimey", "wretched", "overgrown", "bloated", "floating", "sinking", "rusty"];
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
      var _loc1_ = ["turtle", "whale", "squid", "octopus", "krakken", "anchor", "plank of driftwood", "porpoise"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
   static function getExclaim()
   {
      var _loc1_ = ["Ahoy", "Blimey", "Avast", "Shiver me timbers", "Yo-Ho", "Jiggery Pokery", "Heave-to", "Weigh anchor", "Walk the plank"];
      return _loc1_[Math.floor(_loc1_.length * Math.random())];
   }
}
