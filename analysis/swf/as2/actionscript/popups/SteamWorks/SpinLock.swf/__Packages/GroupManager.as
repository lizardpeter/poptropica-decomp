class GroupManager
{
   var mGroups;
   var mLastAutoID = 0;
   function GroupManager()
   {
      this.mGroups = new Array();
   }
   function addElement(element, elementID, groupID)
   {
      var _loc2_ = groupID;
      var _loc3_ = elementID;
      var _loc4_ = new Object();
      if(_loc2_ == undefined)
      {
         _loc2_ = 0;
      }
      if(this.getElementByID(_loc3_,_loc2_) == null)
      {
         if(this.mGroups[_loc2_] == undefined)
         {
            this.mGroups[_loc2_] = new Array();
         }
         if(_loc3_ == undefined)
         {
            _loc3_ = this.mLastAutoID++;
         }
         _loc4_.id = _loc3_;
         _loc4_.groupID = _loc2_;
         _loc4_.element = element;
         this.mGroups[_loc2_].push(_loc4_);
         return _loc3_;
      }
      trace("GroupManager :: Element " + _loc3_ + " already exists!");
      return null;
   }
   function clear()
   {
      this.mGroups = new Array();
   }
   function getGroup(groupID)
   {
      var _loc2_ = this.mGroups[groupID];
      if(groupID == undefined)
      {
         _loc2_ = this.getAllElementsInternal();
      }
      return _loc2_;
   }
   function getTotalGroupElements(groupID)
   {
      var _loc2_ = this.mGroups[groupID];
      if(groupID == undefined)
      {
         _loc2_ = this.getAllElementsInternal();
      }
      return _loc2_.length;
   }
   function setGroup(groupID, elements)
   {
      this.mGroups[groupID] = elements;
   }
   function removeElement(id)
   {
      this.removeGroupedElement(id,0);
   }
   function removeGroupedElement(id, groupID)
   {
      this.getElementIndex(id,groupID,true);
   }
   function getElementByIndex(index)
   {
      return this.getGroupedElementByIndex(index,0);
   }
   function getGroupedElementByIndex(index, groupID)
   {
      if(groupID == undefined)
      {
         trace("GroupManager :: No Group id specified for getGroupedElementByIndex, exiting...");
         return null;
      }
      return this.mGroups[groupID][index].element;
   }
   function getElementByID(id, groupID)
   {
      var _loc3_;
      if(groupID != undefined)
      {
         return this.findElementByID(id,this.mGroups[groupID],false);
      }
      var _loc2_ = 0;
      while(_loc2_ < this.mGroups.length)
      {
         _loc3_ = this.findElementByID(id,this.mGroups[_loc2_],false);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
      trace("GroupManager :: " + id + " is new or does not refer to an element.");
      return null;
   }
   function getElementIndex(id, groupID, remove)
   {
      if(groupID != undefined)
      {
         return this.findElementIndex(id,this.mGroups[groupID],remove);
      }
      var _loc2_ = 0;
      if(_loc2_ < this.mGroups.length)
      {
         return this.findElementIndex(id,this.mGroups[_loc2_],remove);
      }
      trace("GroupManager :: " + id + " is new or does not refer to an element.");
      return null;
   }
   function getNextGroupID()
   {
      return this.mGroups.length;
   }
   function groupedElementApply(id, groupID, elementMethod, elementArgs)
   {
      var _loc3_ = this.getElementByID(id,groupID);
      var _loc2_ = _loc3_[elementMethod];
      _loc2_.apply(this,elementArgs);
   }
   function elementApply(id, elementMethod, elementArgs)
   {
      this.groupedElementApply(id,0,elementMethod,elementArgs);
   }
   function groupApply(groupID, elementMethod, elementArgs)
   {
      var _loc4_ = this.getGroup(groupID);
      var _loc3_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_].element;
         _loc5_ = _loc3_[elementMethod];
         _loc5_.apply(_loc3_,elementArgs);
         _loc2_ = _loc2_ + 1;
      }
   }
   function applyToAll(elementMethod, elementArgs)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mGroups.length)
      {
         this.groupApply(_loc2_,elementMethod,elementArgs);
         _loc2_ = _loc2_ + 1;
      }
   }
   function groupApplyToElement(groupID, elementMethod)
   {
      var _loc3_ = this.getGroup(groupID);
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_].element;
         elementMethod.apply(this,[_loc4_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getGroupApplyResults(groupID, elementMethod, elementArgs)
   {
      var _loc6_ = new Array();
      var _loc4_ = this.getGroup(groupID);
      var _loc3_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_].element;
         _loc5_ = _loc3_[elementMethod];
         _loc6_.push(_loc5_.apply(_loc3_,elementArgs));
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function deleteAllElements()
   {
      this.mGroups = new Array();
   }
   function getAllElements()
   {
      var _loc4_ = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.mGroups.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mGroups[_loc3_].length)
         {
            _loc4_.push(this.mGroups[_loc3_][_loc2_].element);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function getElementsOfKind(groupID, elementMethod, elementArgs, returnVal)
   {
      var _loc4_ = this.getGroup(groupID);
      var _loc6_ = new Array();
      var _loc3_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_].element;
         _loc5_ = _loc3_[elementMethod];
         if(_loc5_.apply(_loc3_,elementArgs) == returnVal)
         {
            _loc6_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function getAllElementsInternal()
   {
      var _loc4_ = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.mGroups.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.mGroups[_loc3_].length)
         {
            _loc4_.push(this.mGroups[_loc3_][_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function findElementIndex(id, group, remove)
   {
      var _loc3_;
      var _loc1_ = 0;
      while(_loc1_ < group.length)
      {
         _loc3_ = group[_loc1_];
         if(id == _loc3_.id)
         {
            if(remove)
            {
               group.splice(_loc1_,1);
            }
            return _loc1_;
         }
         _loc1_ = _loc1_ + 1;
      }
      return null;
   }
   function findElementByID(id, group, remove)
   {
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < group.length)
      {
         _loc2_ = group[_loc1_];
         if(id == _loc2_.id)
         {
            if(remove)
            {
               group.splice(_loc1_,1);
            }
            return _loc2_.element;
         }
         _loc1_ = _loc1_ + 1;
      }
      return null;
   }
}
