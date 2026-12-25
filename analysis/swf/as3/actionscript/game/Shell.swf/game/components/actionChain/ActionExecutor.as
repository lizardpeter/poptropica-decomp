package game.components.actionChain
{
   import ash.core.Component;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.SceneUtil;
   
   public class ActionExecutor extends Component
   {
      
      public var curBatch:int;
      
      private var group:Group;
      
      private var _node:SpecialAbilityNode;
      
      private var head:ExecutionItem;
      
      private var lockCount:int;
      
      public function ActionExecutor(param1:Group)
      {
         super();
         this.group = param1;
         lockCount = 0;
         curBatch = 0;
      }
      
      public function start(param1:SpecialAbilityNode) : void
      {
         _node = param1;
         curBatch = curBatch + 1;
      }
      
      public function stop() : void
      {
         curBatch = curBatch + 1;
      }
      
      public function update(param1:Number) : void
      {
         var _loc2_:ExecutionItem = null;
         _loc2_ = head;
         for(; _loc2_ != null; _loc2_ = _loc2_.next)
         {
            if(_loc2_.state == 2)
            {
               if(_loc2_.action.update != null)
               {
                  _loc2_.action.update(param1);
               }
            }
            else if(_loc2_.state == 1)
            {
               _loc2_.timer -= param1;
               if(_loc2_.timer <= 0)
               {
                  executeItem(_loc2_);
               }
            }
            else if(_loc2_.state == 4)
            {
               _loc2_.timer -= param1;
               if(_loc2_.timer <= 0)
               {
                  if(_loc2_.batchId == this.curBatch)
                  {
                     if(_loc2_.action.lockInput && --lockCount <= 0)
                     {
                        lockCount = 0;
                        SceneUtil.lockInput(this.group,false);
                     }
                     if(_loc2_.callback != null)
                     {
                        _loc2_.callback(_loc2_.action);
                     }
                  }
                  cutItem(_loc2_);
               }
            }
            else if(_loc2_.state == 3)
            {
               if(_loc2_.batchId == this.curBatch)
               {
                  execComplete(_loc2_);
                  if(_loc2_.state == 4)
                  {
                     continue;
                  }
               }
               cutItem(_loc2_);
            }
         }
      }
      
      public function execComplete(param1:ExecutionItem) : void
      {
         if(param1.action.endDelay > 0)
         {
            param1.state = 4;
            param1.timer = param1.action.endDelay;
         }
         else
         {
            if(param1.action.lockInput && --lockCount <= 0)
            {
               lockCount = 0;
               SceneUtil.lockInput(this.group,false);
            }
            if(param1.callback != null)
            {
               param1.callback(param1.action);
            }
         }
      }
      
      public function addAction(param1:ActionCommand, param2:Function) : void
      {
         var _loc3_:ExecutionItem = new ExecutionItem(param1,param2,curBatch);
         _loc3_.next = head;
         if(head)
         {
            head.prev = _loc3_;
         }
         head = _loc3_;
         if(param1.lockInput)
         {
            lockCount = lockCount + 1;
            SceneUtil.lockInput(group,true);
         }
         if(param1.startDelay > 0)
         {
            _loc3_.state = 1;
            _loc3_.timer = param1.startDelay;
         }
         else
         {
            executeItem(_loc3_);
         }
      }
      
      private function executeItem(param1:ExecutionItem) : void
      {
         param1.state = 2;
         param1.action.preExecute(param1.actionDone,group,_node);
      }
      
      private function cutItem(param1:ExecutionItem) : void
      {
         if(param1 == head)
         {
            head = param1.next;
            if(head)
            {
               head.prev = null;
            }
         }
         else
         {
            param1.prev.next = param1.next;
            if(param1.next)
            {
               param1.next.prev = param1.prev;
            }
         }
      }
      
      public function addActions(param1:Vector.<ActionCommand>, param2:Function) : void
      {
         var _loc3_:ActionCommand = null;
         var _loc4_:ExecutionItem = null;
         var _loc5_:int = 0;
         _loc5_ = param1.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = param1[_loc5_];
            _loc4_ = new ExecutionItem(_loc3_,param2,curBatch);
            _loc4_.next = head;
            if(head)
            {
               head.prev = _loc4_;
            }
            head = _loc4_;
            if(_loc3_.startDelay > 0)
            {
               _loc4_.timer = _loc3_.startDelay;
               _loc4_.state = 1;
            }
            else
            {
               executeItem(_loc4_);
            }
            _loc5_--;
         }
      }
   }
}

