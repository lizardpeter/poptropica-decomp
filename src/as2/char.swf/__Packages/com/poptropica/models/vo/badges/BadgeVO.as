class com.poptropica.models.vo.badges.BadgeVO
{
   function BadgeVO(id, completed, name) /*: 5 3 4 2 */
   {
      this._id = id;
      this._completed = completed;
      this._name = name;
   }
   function get id()
   {
      return this._id;
   }
   function get completed()
   {
      return this._completed;
   }
   function get name()
   {
      return this._name;
   }
}
