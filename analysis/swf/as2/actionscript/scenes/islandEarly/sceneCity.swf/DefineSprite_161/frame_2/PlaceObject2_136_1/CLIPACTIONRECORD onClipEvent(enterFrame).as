onClipEvent(enterFrame){
   _Y = _Y + VelocityY * _parent.secsPerStep;
   if(_Y > Ground)
   {
      _Y = Ground - 1;
      VelocityY = (- VelocityY) * _parent.Friction;
   }
   VelocityY += _parent.Acceleration * _parent.secsPerStep;
   if(_Y < OriginalY - 90)
   {
      _visible = false;
   }
}
