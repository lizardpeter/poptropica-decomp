if(this._parent.incorrectMessage == 1)
{
   message1._visible = true;
   message2._visible = false;
   message3._visible = false;
}
else if(this._parent.incorrectMessage == 2)
{
   message1._visible = false;
   message2._visible = true;
   message3._visible = false;
}
else if(this._parent.incorrectMessage == 3)
{
   message1._visible = false;
   message2._visible = false;
   message3._visible = true;
}
trace(this._parent.incorrectMessage);
