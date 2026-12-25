function action()
{
   char.action("salute");
   if(electrified)
   {
      electrified = false;
      char.unElectrify();
   }
   else
   {
      electrified = true;
      char.electrify(16777215);
   }
}
char = _parent._parent._parent;
