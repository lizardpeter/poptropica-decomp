package game.components.motion.nape
{
   import ash.core.Component;
   import nape.constraint.PivotJoint;
   
   public class NapePivotJoint extends Component
   {
      
      public var pivotJoint:PivotJoint;
      
      public function NapePivotJoint(param1:PivotJoint)
      {
         super();
         this.pivotJoint = param1;
      }
   }
}

