class code.dryads.DryadHolder extends MovieClip
{
   var c = 0;
   var maxDryads = 0;
   var i = 0;
   function DryadHolder()
   {
      super();
      code.dryads.DryadHolder.__instance = this;
      this.mDryad_BTN._visible = false;
   }
   function SpawnDryads($max)
   {
      _root.trc("Spawning " + $max + " dryads!");
      this.maxDryads += $max;
      this.onEnterFrame = Delegate.create(this, this.CreateDryad);
      this.step = Math.ceil(Math.random() * 4);
   }
   function SpawnDryads2($from, $num)
   {
      this.from = $from;
      this.maxDryads += $num;
      this.onEnterFrame = Delegate.create(this, this.CreateDryad2);
      this.step = Math.ceil(Math.random() * 4);
   }
   function ShewDryads()
   {
      this.c = 10000;
      for(var _loc2_ in this)
      {
         if(this[_loc2_] instanceof code.dryads.Dryad)
         {
            _loc2_.PickOff();
         }
      }
   }
   function CreateDryad() /*: 7 */
   {
      if(this.c < this.maxDryads)
      {
         if(this.i >= this.step)
         {
            _root.trc(this.ClosestEmitter() + ":" + this.target);
            this.attachMovie("dryadMC", "dryad" + this.c, this.getNextHighestDepth(), {_x: this.ClosestEmitter()._x, _y: this.ClosestEmitter()._y, _xscale: 50, _yscale: 50}).Init(this.target);
            this.c++;
            this.i = 0;
            this.step = Math.ceil(Math.random() * 4);
         }
         else
         {
            this.i++;
         }
      }
      else if(!_root.camera.scene.char.avatar.checkEvent("woodland_encounteredDryads"))
      {
         _root.camera.scene.char.avatar.completeEvent("woodland_encounteredDryads");
         _root.manualSay(this.target, "They don't look too friendly!");
      }
   }
   function CreateDryad2() /*: 6 */
   {
      if(this.c < this.maxDryads)
      {
         if(this.i >= this.step)
         {
            this.attachMovie("dryadMC", "dryad" + this.c, this.getNextHighestDepth(), {_x: this.from._x, _y: this.from._y, _xscale: 50, _yscale: 50}).Init2(this.from);
            this.c++;
            this.i = 0;
            this.step = Math.ceil(Math.random() * 4);
         }
         else
         {
            this.i++;
         }
      }
   }
   function ClosestEmitter()
   {
      var _loc3_ = 3000;
      var _loc4_ = undefined;
      for(var _loc2_ = 1; _loc2_ <= 6; _loc2_++)
      {
         if(code.dryads.DryadHolder.Distance(this._parent["emitter" + _loc2_], this._parent.char) < _loc3_)
         {
            _loc3_ = code.dryads.DryadHolder.Distance(this._parent["emitter" + _loc2_], this._parent.char);
            _loc4_ = this._parent["emitter" + _loc2_];
         }
      }
      return _loc4_;
   }
   static function Distance($target, $char) /*: 3 2 1 */
   {
      return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
   }
}
