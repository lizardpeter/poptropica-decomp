stop();
_parent.char1.sayFunction = function()
{
   _root.takeClick._visible = false;
   _parent.char1.followPlayer(_parent.char);
   _parent.char1.interaction = "phrase";
   _parent.char1.talkyText = "Meow";
   _parent.char1.sayFunction = null;
};
_root.responding = true;
_root.showSay(_parent.char1, "Meow");
