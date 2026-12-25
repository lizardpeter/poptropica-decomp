class code.RealityTVModel
{
   function RealityTVModel()
   {
      this.losses = new Array();
      this.so = new Object();
      this.playedGames = new Array();
      this.voteArray = new Array();
      this.round = 1;
      this.loadingChars = new Array();
      this.allPlayers = new Array();
      this.players = new Array();
      this.gameData = new Array();
      this.playerNames = new Array();
      this.usedLooks = new Array();
      this.lookNumbers = new Array(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24);
      this.ousted = new Array();
      this.proud = false;
      this.loadedChars = 0;
      this.tweenArray = new Array();
      this.navigating = false;
      this.speech = new Array();
      this.currentPhrase = 0;
   }
}
