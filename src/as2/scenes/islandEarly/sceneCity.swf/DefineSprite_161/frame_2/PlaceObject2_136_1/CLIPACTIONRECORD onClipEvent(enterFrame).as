_y += VelocityY * _parent.secsPerStep;
if(_y > Ground)
{
   _y = Ground - 1;
   VelocityY = -VelocityY * _parent.Friction;
}
VelocityY += _parent.Acceleration * _parent.secsPerStep;
if(_y < OriginalY - 90)
{
   _visible = false;
}
