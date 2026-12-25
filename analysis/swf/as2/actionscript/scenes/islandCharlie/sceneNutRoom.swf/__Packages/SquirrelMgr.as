class SquirrelMgr
{
   var dispatchEvent;
   var seqs;
   var sqrls;
   var stateCount;
   function SquirrelMgr(sc)
   {
      mx.events.EventDispatcher.initialize(this);
      this.initSquirrels(sc);
      this.seqs = {};
   }
   function onStateDone(evt)
   {
      var _loc3_ = evt.target;
      var _loc4_ = this.seqs[_loc3_._name];
      if(_loc4_ == null)
      {
         return undefined;
      }
      if(_loc4_.length <= 0)
      {
         delete this.seqs[_loc3_._name];
         if(--this.stateCount == 0)
         {
            _root.trc("all done");
            this.dispatchEvent({target:this,type:"squirrelsDone"});
         }
      }
      else
      {
         _loc3_.setState.apply(_loc3_,_loc4_.shift());
      }
   }
   function doSequence(sqrlNum, seq)
   {
      var _loc2_ = this.sqrls[sqrlNum];
      this.seqs[_loc2_._name] = seq;
      _loc2_.setState.apply(_loc2_,seq.shift());
   }
   function startSquirrels()
   {
      var _loc3_;
      var _loc2_ = this.sqrls.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.sqrls[_loc2_];
         _loc3_.doStart();
         _loc2_ = _loc2_ - 1;
      }
   }
   function getSquirrel(i)
   {
      return this.sqrls[i];
   }
   function getSquirrels()
   {
      return this.sqrls;
   }
   function runTo(npc)
   {
      this.stateCount = this.sqrls.length;
      var _loc2_ = this.sqrls.length - 1;
      while(_loc2_ >= 0)
      {
         this.sqrls[_loc2_].chaseTarget(npc);
         _loc2_ = _loc2_ - 1;
      }
   }
   function setStateCount(n)
   {
      this.stateCount = n;
   }
   function applyAll(str, args)
   {
      var _loc2_ = this.sqrls.length - 1;
      while(_loc2_ >= 0)
      {
         this.sqrls[_loc2_][str].apply(this.sqrls[_loc2_],args);
         _loc2_ = _loc2_ - 1;
      }
   }
   function addListeners(type, f)
   {
      var _loc2_ = this.sqrls.length - 1;
      while(_loc2_ >= 0)
      {
         this.sqrls[_loc2_].addEventListener(type,f);
         _loc2_ = _loc2_ - 1;
      }
   }
   function initSquirrels(scene)
   {
      var _loc2_;
      var _loc4_ = mx.utils.Delegate.create(this,this.onStateDone);
      this.sqrls = [];
      var _loc3_ = 0;
      _loc2_ = scene["sq" + _loc3_];
      while(_loc2_ != null)
      {
         _loc2_.init();
         _loc2_.addEventListener("onStateDone",_loc4_);
         this.sqrls.push(_loc2_);
         _loc2_ = scene["sq" + (_loc3_ = _loc3_ + 1)];
      }
      this.sqrls[0].setFacing(-1);
      this.sqrls[3].setFacing(-1);
   }
}
