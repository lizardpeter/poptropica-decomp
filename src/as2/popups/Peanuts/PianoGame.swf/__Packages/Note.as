class Note
{
   function Note(name, octave)
   {
      utils.Logger.log("Note :: Creating Note : " + arguments, utils.Logger.ALL);
      this.mName = name;
      this.mOctave = octave;
   }
   function toString()
   {
      return this.mName + " : " + this.mOctave;
   }
   function getName()
   {
      return this.mName;
   }
   function getOctave()
   {
      return this.mOctave;
   }
   static function equal(note1, note2) /*: 3 2 1 */
   {
      if(note1.getName() == note2.getName() && note1.getOctave() == note2.getOctave())
      {
         return true;
      }
      else
      {
         return false;
      }
   }
}
