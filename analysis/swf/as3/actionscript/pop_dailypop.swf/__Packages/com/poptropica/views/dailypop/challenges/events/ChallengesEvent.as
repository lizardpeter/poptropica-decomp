class com.poptropica.views.dailypop.challenges.events.ChallengesEvent
{
   var type;
   static var QUIZ_SELECTED = "quiz_selected";
   static var CHALLENGES_GO = "challenges_go";
   function ChallengesEvent(pType)
   {
      this.type = pType;
   }
}
