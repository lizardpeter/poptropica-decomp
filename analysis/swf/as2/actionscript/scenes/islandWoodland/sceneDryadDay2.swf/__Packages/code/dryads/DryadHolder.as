class code.dryads.DryadHolder extends MovieClip
{
   var from;
   var mDryad_BTN;
   var onEnterFrame;
   var step;
   var target;
   static var __instance;
   var c = 0;
   var maxDryads = 0;
   var i = 0;
   function DryadHolder()
   {
      super();
      __instance = this;
      this.mDryad_BTN._visible = false;
   }
   function SpawnDryads($max)
   {
      _root.trc("Spawning " + $max + " dryads!");
      this.maxDryads += $max;
      this.onEnterFrame = Delegate.create(this,this.CreateDryad);
      this.step = Math.ceil(Math.random() * 4);
   }
   function SpawnDryads2($from, $num)
   {
      this.from = $from;
      this.maxDryads += $num;
      this.onEnterFrame = Delegate.create(this,this.CreateDryad2);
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
   function CreateDryad()
   {
      if(this.c < this.maxDryads)
      {
         if(this.i >= this.step)
         {
            _root.trc(this.ClosestEmitter() + ":" + this.target);
            this.attachMovie("dryadMC","dryad" + this.c,this.getNextHighestDepth(),{_x:this.ClosestEmitter()._x,_y:this.ClosestEmitter()._y,_xscale:50,_yscale:50}).Init(this.target);
            this.c = this.c + 1;
            this.i = 0;
            this.step = Math.ceil(Math.random() * 4);
         }
         else
         {
            this.i = this.i + 1;
         }
      }
      else if(!_root.camera.scene.char.avatar.checkEvent("woodland_encounteredDryads"))
      {
         _root.camera.scene.char.avatar.completeEvent("woodland_encounteredDryads");
         _root.manualSay(this.target,"They don\'t look too friendly!");
      }
   }
   function CreateDryad2()
   {
      if(this.c < this.maxDryads)
      {
         if(this.i >= this.step)
         {
            this.attachMovie("dryadMC","dryad" + this.c,this.getNextHighestDepth(),{_x:this.from._x,_y:this.from._y,_xscale:50,_yscale:50}).Init2(this.from);
            this.c = this.c + 1;
            this.i = 0;
            this.step = Math.ceil(Math.random() * 4);
         }
         else
         {
            this.i = this.i + 1;
         }
      }
   }
   function ClosestEmitter()
   {
      var _loc3_ = 3000;
      var _loc4_;
      var _loc2_ = 1;
      while(_loc2_ <= 6)
      {
         if(Distance(this._parent["emitter" + _loc2_],this._parent.char) < _loc3_)
         {
            _loc3_ = Distance(this._parent["emitter" + _loc2_],this._parent.char);
            _loc4_ = this._parent["emitter" + _loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   static function Distance($target, $char)
   {
      return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
   }
}
