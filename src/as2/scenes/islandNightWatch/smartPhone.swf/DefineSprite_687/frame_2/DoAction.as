button_cancel.onPress = function()
{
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
