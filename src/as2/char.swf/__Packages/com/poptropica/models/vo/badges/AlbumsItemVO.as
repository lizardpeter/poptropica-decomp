class com.poptropica.models.vo.badges.AlbumsItemVO extends com.poptropica.models.vo.supportClasses.VOBase
{
   function AlbumsItemVO(id, name, badgesEarned) /*: 6 4 3 5 */
   {
      super();
      this._id = id;
      this._name = name;
      this._badgesEarned = badgesEarned;
   }
   function get id()
   {
      return this._id;
   }
   function get name()
   {
      return this._name;
   }
   function get badgesEarned()
   {
      return this._badgesEarned;
   }
}
