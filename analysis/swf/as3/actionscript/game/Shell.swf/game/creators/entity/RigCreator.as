package game.creators.entity
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.character.Rig;
   import game.data.animation.entity.RigParser;
   
   public class RigCreator
   {
      
      private var _jointCreator:JointCreator;
      
      private var _partCreator:PartCreator;
      
      public var rigParser:RigParser;
      
      public function RigCreator()
      {
         super();
         _jointCreator = new JointCreator();
         _partCreator = new PartCreator();
         rigParser = new RigParser();
      }
      
      public function create(param1:Group, param2:Entity, param3:XML) : Rig
      {
         var _loc4_:Rig = new Rig();
         _loc4_.data = rigParser.parse(param3);
         createJointsParts(param1,param2,_loc4_);
         return _loc4_;
      }
      
      public function createJointsParts(param1:Group, param2:Entity, param3:Rig) : void
      {
         _jointCreator.createJoints(param1,param2,param3);
         _partCreator.createParts(param1,param2,param3);
      }
   }
}

