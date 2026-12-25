package game.components.entity.character.part
{
   import ash.core.Component;
   import game.data.animation.entity.PartAnimationData;
   
   public class Joint extends Component
   {
      
      public static const PREFIX:String = "joint_";
      
      public var id:String;
      
      public var partAnimData:PartAnimationData;
      
      public var initX:Number = 0;
      
      public var initY:Number = 0;
      
      public var isSet:Boolean = false;
      
      public var ignoreRotation:Boolean = false;
      
      public var ignoreRig:Boolean = false;
      
      public function Joint()
      {
         super();
      }
   }
}

