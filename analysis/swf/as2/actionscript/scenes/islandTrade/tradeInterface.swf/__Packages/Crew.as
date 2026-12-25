class Crew
{
   var flags;
   var id;
   var mod;
   var name;
   var pct;
   var prop;
   var removeMovieClip;
   function Crew(i, s, mod_str)
   {
      this.id = i;
      this.name = s;
      this.splitMods(mod_str);
   }
   function splitMods(str)
   {
      var _loc2_ = str.split(":");
      if(isNaN(_loc2_[1]) == true)
      {
         this.flags = {};
         this.flags[_loc2_[0]] = _loc2_[1];
      }
      else
      {
         this.prop = _loc2_[0];
         this.mod = Number(_loc2_[1]);
      }
   }
   function modShip(s, sType)
   {
      if(this.pct == true)
      {
         if(this.prop == "fireSpeed")
         {
            s[this.prop] = sType[this.prop] * (1 + this.mod);
         }
         else
         {
            s[this.prop] = Math.ceil(sType[this.prop] * (1 + this.mod));
         }
      }
      else
      {
         s[this.prop] += this.mod;
      }
      if(this.flags != null)
      {
         for(var _loc3_ in this.flags)
         {
            s[_loc3_] = this.flags[_loc3_];
         }
      }
   }
   static function LoadCrew(clip, crewArray, dx)
   {
      function setCrewInfo()
      {
         var _loc5_ = (- 100 * dx) / Math.abs(dx);
         var _loc3_;
         var _loc1_;
         var _loc4_ = TradeIsland.Game.player.curPort.id;
         if(_loc4_ == null || _loc4_ == undefined)
         {
            _loc4_ = 0;
         }
         var _loc2_ = crewArray.length - 1;
         while(_loc2_ >= 0)
         {
            _loc3_ = crewArray[_loc2_];
            _loc1_ = clip["crew" + _loc2_];
            _loc1_.avatar.setLook(_loc3_.look.split(","));
            _loc1_.avatar.nextFrame();
            _loc1_.interaction = "phrase";
            _loc1_.talkyText = _loc3_.talk[_loc4_];
            _loc1_.npc = true;
            _loc1_.isMasked = true;
            _loc1_.isPlayer = false;
            _loc1_.ground = _loc1_._y;
            _loc1_.Static = true;
            _loc1_._xscale = _loc5_;
            _loc2_ = _loc2_ - 1;
         }
      }
      clip.crewPos._visible = false;
      var _loc6_ = clip.crewPos._x;
      var _loc9_ = clip.crewPos._y;
      var _loc3_;
      var loads = new Array(crewArray.length);
      var _loc4_ = crewArray.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = clip.createEmptyMovieClip("crew" + _loc4_,clip.getNextHighestDepth());
         _loc3_._x = _loc6_;
         _loc3_._y = _loc9_;
         _loc3_.isMasked = true;
         _loc3_.loadMovie("char.swf");
         loads[_loc4_] = _loc3_;
         _loc6_ += dx;
         _loc4_ = _loc4_ - 1;
      }
      _loc3_ = clip.createEmptyMovieClip("myCrewLoad",clip.getNextHighestDepth());
      _loc3_.onEnterFrame = function()
      {
         var _loc2_ = loads.length - 1;
         while(_loc2_ >= 0)
         {
            if(loads[_loc2_].loadingFinished)
            {
               TradeIsland.Splice(loads,_loc2_);
            }
            _loc2_ = _loc2_ - 1;
         }
         if(loads.length == 0)
         {
            setCrewInfo();
            this.removeMovieClip();
            clip.crewLoaded();
         }
      };
   }
}
