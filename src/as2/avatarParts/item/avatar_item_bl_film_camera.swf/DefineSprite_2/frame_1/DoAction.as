function action()
{
   _parent._parent._parent.action("salute");
}
function fire()
{
   _parent._parent._parent.charState = "stand";
   _root.manualSay(_parent._parent._parent, "Action!");
}
