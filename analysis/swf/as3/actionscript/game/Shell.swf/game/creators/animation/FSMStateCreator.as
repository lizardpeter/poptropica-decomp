package game.creators.animation
{
   import ash.core.Component;
   import ash.core.Entity;
   import ash.core.Node;
   import flash.utils.describeType;
   import game.components.Viewport;
   import game.components.animation.FSMControl;
   import game.components.entity.character.animation.AnimationControl;
   import game.nodes.entity.character.CharacterStateNode;
   import game.systems.animation.FSMState;
   import game.systems.entity.character.states.CharacterState;
   import game.util.ClassUtils;
   
   public class FSMStateCreator
   {
      
      public function FSMStateCreator()
      {
         super();
      }
      
      public function createState(param1:Entity, param2:Class, param3:Class, param4:String = "") : FSMState
      {
         var _loc11_:FSMState = null;
         var _loc5_:Node = null;
         var _loc6_:XMLList = null;
         var _loc7_:Class = null;
         var _loc8_:String = null;
         var _loc9_:FSMControl = param1.get(FSMControl) as FSMControl;
         if(_loc9_)
         {
            _loc11_ = new param2();
            _loc5_ = new param3();
            _loc6_ = describeType(param3).factory.variable;
            for each(var _loc10_:XML in _loc6_)
            {
               if(_loc10_.@name != "entity" && _loc10_.@name != "previous" && _loc10_.@name != "next" && _loc10_.@name != "optional")
               {
                  _loc7_ = ClassUtils.getClassByName(_loc10_.@type);
                  _loc8_ = _loc10_.@name.toString();
                  _loc5_[_loc8_] = param1.get(_loc7_);
                  if(_loc5_[_loc8_])
                  {
                     Component(_loc5_[_loc8_]).nodesAddedTo++;
                  }
               }
            }
            _loc5_.entity = param1;
            _loc11_.setNode(_loc5_);
            if(param4 == "")
            {
               param4 = _loc11_.type;
            }
            _loc9_.addState(_loc11_,param4);
            return _loc11_;
         }
         return null;
      }
      
      public function createCharacterState(param1:Class, param2:Entity, param3:String = "") : CharacterState
      {
         var _loc7_:CharacterState = null;
         var _loc5_:Viewport = null;
         var _loc4_:AnimationControl = null;
         var _loc6_:Entity = null;
         var _loc8_:FSMControl = param2.get(FSMControl) as FSMControl;
         if(_loc8_)
         {
            _loc7_ = CharacterState(createState(param2,param1,CharacterStateNode,param3));
            _loc5_ = param2.get(Viewport);
            _loc5_.changed.add(_loc7_.setViewport);
            _loc7_.setViewport(_loc5_);
            _loc4_ = param2.get(AnimationControl);
            if(_loc4_)
            {
               _loc6_ = _loc4_.getEntityAt();
               if(!_loc6_.has(FSMControl))
               {
                  _loc6_.add(_loc8_);
               }
            }
            return _loc7_;
         }
         return null;
      }
      
      public function createCharacterStateSet(param1:Vector.<Class>, param2:Entity) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            createCharacterState(param1[_loc3_],param2,"");
            _loc3_++;
         }
      }
      
      public function createStateSet(param1:Vector.<Class>, param2:Entity, param3:Class) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            createState(param2,param1[_loc4_],param3);
            _loc4_++;
         }
      }
   }
}

