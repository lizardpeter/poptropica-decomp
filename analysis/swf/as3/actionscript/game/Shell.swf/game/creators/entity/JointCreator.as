package game.creators.entity
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import game.components.entity.Sleep;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.Joint;
   import game.data.animation.entity.PartRigData;
   import game.util.EntityUtils;
   
   public class JointCreator
   {
      
      public function JointCreator()
      {
         super();
      }
      
      public function createJoints(param1:Group, param2:Entity, param3:Rig) : void
      {
         var _loc7_:Entity = null;
         var _loc4_:Joint = null;
         var _loc5_:PartRigData = null;
         var _loc6_:uint = 0;
         _loc6_ = 0;
         while(_loc6_ < param3.data.partNames.length)
         {
            _loc5_ = param3.data.getPartData(param3.data.partNames[_loc6_]);
            if(!param3.getJoint(_loc5_.jointId))
            {
               _loc7_ = new Entity();
               if(_loc5_.animDriven)
               {
                  _loc4_ = new Joint();
                  _loc4_.id = _loc5_.jointId;
                  _loc4_.ignoreRotation = _loc5_.ignoreRotation;
                  _loc7_.add(_loc4_);
               }
               _loc7_.add(new Spatial());
               _loc7_.add(new Id("joint_" + _loc5_.jointId));
               _loc7_.add(new Sleep(false,true));
               EntityUtils.addParentChild(_loc7_,param2);
               param3.addJoint(_loc7_);
               param1.addEntity(_loc7_);
            }
            _loc6_++;
         }
      }
   }
}

