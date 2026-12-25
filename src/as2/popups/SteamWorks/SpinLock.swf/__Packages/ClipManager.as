class ClipManager extends GroupManager
{
   function ClipManager()
   {
      super();
   }
   function addClip(clip, groupID)
   {
      super.addElement(clip, clip, groupID);
   }
   function moveElementToFront(clip)
   {
      mx.behaviors.DepthControl.bringToFront(clip);
   }
   function moveElementForward(clip)
   {
      mx.behaviors.DepthControl.bringForward(clip);
   }
   function moveElementToBack(clip)
   {
      mx.behaviors.DepthControl.sendToBack(clip);
   }
   function moveElementBackward(clip)
   {
      mx.behaviors.DepthControl.sendBackward(clip);
   }
   function moveGroupToFront(groupID)
   {
      super.groupApplyToElement(groupID, mx.behaviors.DepthControl.bringToFront);
   }
   function moveGroupForward(groupID)
   {
      super.groupApplyToElement(groupID, mx.behaviors.DepthControl.bringForward);
   }
   function moveGroupToBack(groupID)
   {
      super.groupApplyToElement(groupID, mx.behaviors.DepthControl.sendToBack);
   }
   function moveGroupBackward(groupID)
   {
      super.groupApplyToElement(groupID, mx.behaviors.DepthControl.sendBackward);
   }
}
