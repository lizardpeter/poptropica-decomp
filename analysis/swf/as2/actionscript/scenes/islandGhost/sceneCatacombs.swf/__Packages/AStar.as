class AStar
{
   var dest;
   var dist;
   var links;
   var map;
   var queue;
   var visit_id;
   function AStar(world)
   {
      this.map = world;
      this.visit_id = 0;
      this.queue = new BHeap();
   }
   function setMapInfo(dfunc, edges)
   {
      this.links = edges;
      this.dist = dfunc;
   }
   function findPath(begin, end)
   {
      this.dest = end;
      var _loc2_;
      var _loc3_;
      if(begin instanceof Array)
      {
         while(begin.length > 0)
         {
            _loc3_ = begin.pop();
            _loc2_ = this.makeNode(_loc3_.loc,_loc3_.cost,null);
            this.queue.addObj(_loc2_.dtot + this.dist.call(this.map,_loc2_.loc,end),_loc2_);
         }
         _loc2_ = this.queue.getMin();
      }
      else
      {
         _loc2_ = this.makeNode(begin,0,null);
      }
      this.visit_id = this.visit_id + 1;
      _loc2_ = this.pathLoop(_loc2_);
      this.queue.empty();
      return _loc2_;
   }
   function pathLoop(n)
   {
      while(n.loc != this.dest)
      {
         n.loc.visited = this.visit_id;
         this.expandNode(n);
         n = this.queue.getMin();
         if(n == null)
         {
            break;
         }
      }
      return n;
   }
   function makeNode(myLoc, d, p)
   {
      var _loc1_ = {};
      _loc1_.loc = myLoc;
      _loc1_.dtot = d;
      _loc1_.prev = p;
      return _loc1_;
   }
   function expandNode(n)
   {
      var _loc10_ = n.loc;
      var _loc7_ = n.dtot;
      var _loc6_ = this.links.call(this.map,_loc10_);
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc8_ = _loc6_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = _loc6_[_loc2_];
         if(_loc3_.loc.visited != this.visit_id)
         {
            _loc4_ = this.makeNode(_loc3_.loc,_loc7_ + _loc3_.cost,n);
            _loc5_ = _loc4_.dtot + this.dist.call(this.map,_loc4_.loc,this.dest);
            this.queue.addObj(_loc5_,_loc4_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function findGoal(begin)
   {
      var _loc2_;
      var _loc3_;
      if(begin instanceof Array)
      {
         while(begin.length > 0)
         {
            _loc3_ = begin.pop();
            _loc2_ = this.makeNode(_loc3_.loc,_loc3_.cost,null);
            this.queue.addObj(_loc2_.dtot + this.dist.call(this.map,_loc2_.loc),_loc2_);
         }
         _loc2_ = this.queue.getMin();
      }
      else
      {
         _loc2_ = this.makeNode(begin.loc,begin.cost,null);
      }
      this.visit_id = this.visit_id + 1;
      _loc2_ = this.goalLoop(_loc2_);
      this.queue.empty();
      return _loc2_;
   }
   function goalLoop(n)
   {
      while(this.dist.call(this.map,n.loc) != 0)
      {
         n.loc.visited = this.visit_id;
         this.goalExpand(n);
         n = this.queue.getMin();
         if(n == null)
         {
            break;
         }
      }
      return n;
   }
   function goalExpand(n)
   {
      var _loc10_ = n.loc;
      var _loc7_ = n.dtot;
      var _loc6_ = this.links.call(this.map,_loc10_);
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc8_ = _loc6_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = _loc6_[_loc2_];
         if(_loc3_.loc.visited != this.visit_id)
         {
            _loc4_ = this.makeNode(_loc3_.loc,_loc7_ + _loc3_.cost,n);
            _loc5_ = _loc4_.dtot + this.dist.call(this.map,_loc4_.loc);
            this.queue.addObj(_loc5_,_loc4_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
