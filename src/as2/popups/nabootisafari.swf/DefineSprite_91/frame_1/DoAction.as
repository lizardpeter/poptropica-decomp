_parent.targetAngle = Math.random() * 180 - 90;
onEnterFrame = function()
{
   if(Math.random() * 50 < 1)
   {
      _parent.targetAngle = Math.random() * 180 - 90;
   }
   pupil._rotation += (_parent.targetAngle - pupil._rotation) / 4;
};
