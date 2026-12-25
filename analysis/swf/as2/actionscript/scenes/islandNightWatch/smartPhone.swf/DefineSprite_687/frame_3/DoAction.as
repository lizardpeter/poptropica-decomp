function enableEndCall()
{
   button_endCall._alpha = 100;
   button_endCall.onPress = function()
   {
      _root.trc("ending call");
      reset();
      if(_parent.lastState == "contacts")
      {
         _parent.gotoState("contacts");
      }
      else
      {
         _parent.gotoState("home");
      }
   };
}
button_endCall._alpha = 50;
