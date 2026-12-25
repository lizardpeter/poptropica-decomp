class SquirrelMgr
{
   function SquirrelMgr(sc)
   {
      mx.events.EventDispatcher.initialize(this);
      this.initSquirrels(sc);
      this.seqs = {};
   }
   function onStateDone(evt) /*: 8 7 */
   {
      var _loc3_ = evt.target;
      var _loc4_ = this.seqs[_loc3_._name];
      if(_loc4_ == null)
      {
         return;
      }
      else if(_loc4_.length <= 0)
      {
         delete this.seqs[_loc3_._name];
         if(--this.stateCount == 0)
         {
            _root.trc("all done");
            this.dispatchEvent({target: this, type: "squirrelsDone"});
         }
      }
      else
      {
         _loc3_.setState.apply(_loc3_, _loc4_.shift());
      }
   }
   function doSequence(sqrlNum, seq)
   {
      var _loc2_ = this.sqrls[sqrlNum];
      this.seqs[_loc2_._name] = seq;
      _loc2_.setState.apply(_loc2_, seq.shift());
   }
   function startSquirrels()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = this.sqrls.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.sqrls[_loc2_];
         _loc3_.doStart();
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
      for(var _loc2_ = this.sqrls.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.sqrls[_loc2_].chaseTarget(npc);
      }
   }
   function setStateCount(n)
   {
      this.stateCount = n;
   }
   function applyAll(str, args)
   {
      for(var _loc2_ = this.sqrls.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.sqrls[_loc2_][str].apply(this.sqrls[_loc2_], args);
      }
   }
   function addListeners(type, f)
   {
      for(var _loc2_ = this.sqrls.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.sqrls[_loc2_].addEventListener(type, f);
      }
   }
   function initSquirrels(scene)
   {
      var _loc2_ = undefined;
      var _loc4_ = mx.utils.Delegate.create(this, this.onStateDone);
      this.sqrls = [];
      var _loc3_ = 0;
      for(_loc2_ = scene["sq" + _loc3_]; _loc2_ != null; _loc2_ = scene["sq" + ++_loc3_])
      {
         _loc2_.init();
         _loc2_.addEventListener("onStateDone", _loc4_);
         this.sqrls.push(_loc2_);
      }
      this.sqrls[0].setFacing(-1);
      this.sqrls[3].setFacing(-1);
   }
}
