onClipEvent(load){
   function ObjCar(Nom, PosX, SpdMax, SpdMaxB, SpdUp, SpdDown, SpdBreak, TireMax, TireMod, Largeur)
   {
      var _loc1_ = this;
      _loc1_.Nom = Nom;
      _loc1_.Etat = "Idle";
      _loc1_.EtatOld = "Idle";
      _loc1_.PosX = PosX;
      _loc1_.BorneR = Largeur / 2;
      _loc1_.BorneL = Largeur / 2;
      _loc1_.SpdMax = SpdMax;
      _loc1_.SpdMaxB = SpdMaxB;
      _loc1_.SpdUp = SpdUp;
      _loc1_.SpdUpB = SpdUp * 4;
      _loc1_.SpdDown = SpdDown;
      _loc1_.SpdBreak = SpdBreak;
      _loc1_.SpdSpin = (_loc1_.SpdDown + _loc1_.SpdBreak) / 2;
      _loc1_.SpdSpinMin = 20;
      _loc1_.TireMax = TireMax;
      _loc1_.TireMod = TireMod;
      _loc1_.SpdNow = 0;
      _loc1_.SpdMod = 0;
      _loc1_.SpdBorderMax = 50;
      _loc1_.SpdBorderMod = 7;
      _loc1_.SpdBMin = 50;
      _loc1_.HitBorder = false;
      _loc1_.DistRun = 0;
      _loc1_.DistRunWarp = 0;
      _loc1_.Jumping = false;
      _loc1_.BoostOn = false;
      _loc1_.BoostDown = false;
      _loc1_.BSpdDown = 4;
      _loc1_.InPause = false;
      _loc1_.MoveX = 0;
      _loc1_.DestMoveX = 0;
      _loc1_.ModMoveX = 0;
      _loc1_.FrStart = 20;
      _loc1_.FrReturn = 5;
      _loc1_.FrSpin = 27;
      _loc1_.FrHit = 19;
      _loc1_.FrJump = 18;
      _loc1_.FrEndJump = 7;
      _loc1_.FrLand = 4;
      _loc1_.FrEndLand = 5;
      _loc1_.FrBStart = 20;
      _loc1_.FrWin = 40;
      _loc1_.FrTurn = 4;
   }
   function ObjObs(TypeObs, PosXRoad, Nom, ObsRef)
   {
      var _loc1_ = this;
      var _loc2_ = _parent;
      var _loc3_ = Nom;
      _loc1_.Nom = _loc3_;
      _loc1_.PosXRoad = PosXRoad;
      _loc1_.Type = TypeObs;
      _loc1_.Ref = ObsRef;
      _loc1_.ObsStartDist = _loc2_.Control[G_PlayerCar].GiveDist();
      _loc1_.Hitted = false;
      _loc1_.InPause = false;
      _loc1_.CanBeKill = false;
      _loc1_.StopScroll = false;
      if(_loc1_.Type eq "Flag")
      {
         if(G_StartRace == true)
         {
            G_StartRace = false;
            _loc2_.Route[_loc1_.Ref].Guide.gotoAndStop(160);
         }
         if(G_CurrentLap == 1)
         {
            _loc2_.Obs[_loc3_].ScaleMovie.Obj.gotoAndStop("Lap2");
         }
         else if(G_CurrentLap == 2)
         {
            _loc2_.Obs[_loc3_].ScaleMovie.Obj.gotoAndStop("Lap3");
         }
      }
      if(_loc1_.Type eq "PtsGrd")
      {
         _loc1_.NoPts = random(4) + 1;
         _loc2_.Obs[_loc1_.Type].ScaleMovie.gotoAndStop(_loc1_.NoPts);
      }
      if(_loc1_.Type eq "PtsUp")
      {
         _loc1_.NoPts = random(3) + 1;
         _loc2_.Obs[_loc1_.Type].ScaleMovie.gotoAndStop(_loc1_.NoPts);
      }
   }
   this.G_PlayerCar = "";
   this.G_FrLine = 0;
   this.G_Racing = false;
   this.G_FrD50 = 1;
   this.G_FrD40 = 20;
   this.G_FrD30 = 40;
   this.G_FrD20 = 60;
   this.G_FrD10 = 80;
   this.G_FrMid = 100;
   this.G_FrG10 = 120;
   this.G_FrG20 = 140;
   this.G_FrG30 = 160;
   this.G_FrG40 = 180;
   this.G_FrG50 = 200;
   this.G_FlagCurve = 0;
   this.G_Curve = "";
   this.G_CurveWarp = "";
   this.G_StartCurve = 0;
   this.G_FrStartCurve = 0;
   this.G_FrEndCurve = 0;
   this.G_RatioTurn = 0;
   this.G_BorderG = 103;
   this.G_BorderD = 365;
   this.G_MinPosX = 83;
   this.G_MaxPosX = 385;
   this.G_CentriForce = 0.03;
   this.G_SpdMinCentri = 50;
   this.G_FrObsRef = 340;
   this.G_FrObsRefHit = 300;
   this.G_RatioObsSpd = 10;
   this.G_LgRoadMin = 40;
   this.G_LgRoadMax = 400;
   this.G_RoadStartY = _parent.BorneStartY._y;
   this.G_RoadEndY = _parent.BorneEndY._y;
   this.G_LongRoadY = this.G_RoadEndY - this.G_RoadStartY;
   this.G_Level = eval("_root:PassLevel");
   this.G_NbLaps = 3;
   this.G_CurrentLap = 0;
   this.G_FlagSpdLine = "PasLa";
   this.G_StartRace = true;
   if(eval("_root:Challenge") == true)
   {
      this.G_Score = eval("_root:PassScore");
   }
   else
   {
      this.G_Score = 0;
   }
   this.G_TotTime = 30;
   this.G_BonusTime = 25;
   this.G_NowTime = this.G_TotTime;
   this.G_MinusJump = 8;
   this.G_InWarp = false;
   this.G_WarpGet = false;
   this.G_LgWarp = 0;
   this.G_Pause = false;
   this.G_ItemPause = false;
   this.G_BgModColor = false;
   this.G_StopControl = false;
   this.NextObs = 1;
   this.NextObsRef = 1;
   this.NextDepth = 100000;
   this.NbObsRef = 20;
   this.TabObs = new Array();
   this.TimeAdd = 5;
   this.PtsAdd1 = 250;
   this.PtsAdd2 = 500;
   this.PtsAdd3 = 1000;
   this.PtsAdd4 = -500;
   this.PtMinusCone = 250;
   this.PtMinusPlank = 500;
   this.RandBoost = 50;
   this.ObsSet1 = new Array("Not","PtsGrd","PtsGrd","PtsGrd","PtsGrd","TimeGrd","PATCH");
   this.ObsSet2 = new Array("Not","PtsUp","PtsUp","PtsUp","PtsUp","TimeUp","PATCH");
   CreerCar = function(Nom, PosX, SpdMax, SpdMaxB, SpdUp, SpdDown, SpdBreak, TireMax, TireMod, Largeur)
   {
      var _loc1_ = Nom;
      if(this[_loc1_] == null)
      {
         this[_loc1_] = new ObjCar(_loc1_,PosX,SpdMax,SpdMaxB,SpdUp,SpdDown,SpdBreak,TireMax,TireMod,Largeur);
      }
   };
   ObjCar.prototype.Idle = function()
   {
      with(this)
      {
         if(G_Racing == true)
         {
            CalculSpdMod();
            CalculSpdNow();
            if(SpdNow > 0)
            {
               Etat = "Start";
            }
         }
      }
   };
   ObjCar.prototype.Start = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrStart)
         {
            Etat = "Run";
         }
      }
   };
   ObjCar.prototype.BStart = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrBStart)
         {
            Etat = "BRun";
         }
      }
   };
   ObjCar.prototype.Run = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
      }
   };
   ObjCar.prototype.BRun = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(BoostOn == false)
         {
            Etat eq "Run";
         }
      }
   };
   ObjCar.prototype.TurnL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrTurn)
         {
            Etat = "TurningL";
         }
      }
   };
   ObjCar.prototype.BTurnL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrTurn)
         {
            Etat = "BTurningL";
         }
         else if(BoostOn == false)
         {
            Etat eq "TurnL";
         }
      }
   };
   ObjCar.prototype.TurningL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
      }
   };
   ObjCar.prototype.BTurningL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(BoostOn == false)
         {
            Etat eq "TurningL";
         }
      }
   };
   ObjCar.prototype.ReturnL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrReturn)
         {
            Etat = "Run";
         }
      }
   };
   ObjCar.prototype.BReturnL = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrReturn)
         {
            Etat = "BRun";
         }
         else if(BoostOn == false)
         {
            Etat eq "ReturnL";
         }
      }
   };
   ObjCar.prototype.TurnR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrTurn)
         {
            Etat = "TurningR";
         }
      }
   };
   ObjCar.prototype.BTurnR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrTurn)
         {
            Etat = "BTurningR";
         }
         else if(BoostOn == false)
         {
            Etat eq "TurnR";
         }
      }
   };
   ObjCar.prototype.TurningR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
      }
   };
   ObjCar.prototype.BTurningR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(BoostOn == false)
         {
            Etat eq "TurningR";
         }
      }
   };
   ObjCar.prototype.ReturnR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrReturn)
         {
            Etat = "Run";
         }
      }
   };
   ObjCar.prototype.BReturnR = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         ControlTurn();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrReturn)
         {
            Etat = "BRun";
         }
         else if(BoostOn == false)
         {
            Etat eq "ReturnR";
         }
      }
   };
   ObjCar.prototype.Spin = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         if(SpdNow > SpdSpinMin)
         {
            SpdMod = -1 * SpdSpin;
         }
         else
         {
            SpdMod = 0;
         }
         CalculDist();
         CheckBorder();
         CalculSpdNow();
         CalculXCurve();
         MoveCarX();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrSpin)
         {
            if(BoostOn == true)
            {
               Etat = "BRun";
            }
            else
            {
               Etat = "Run";
            }
         }
      }
   };
   ObjCar.prototype.Hit = function()
   {
      with(this)
      {
         CalculDist();
         CheckBorder();
         CalculSpdNow();
         CalculMoveX();
         CalculXCurve();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrHit)
         {
            if(BoostOn == true)
            {
               Etat = "BRun";
            }
            else
            {
               Etat = "Run";
            }
         }
      }
   };
   ObjCar.prototype.HitSlow = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         if(SpdNow > SpdSpinMin)
         {
            SpdMod = -1 * SpdSpin;
         }
         else
         {
            SpdMod = 0;
         }
         CalculDist();
         CheckBorder();
         CalculSpdNow();
         CalculXCurve();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrHit)
         {
            if(BoostOn == true)
            {
               Etat = "BRun";
            }
            else
            {
               Etat = "Run";
            }
         }
      }
   };
   ObjCar.prototype.StartJump = function()
   {
      with(this)
      {
         Jumping = true;
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrJump)
         {
            DistJump = SpdNow;
            Etat = "Jump";
         }
      }
   };
   ObjCar.prototype.Jump = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(DistJump > 0)
         {
            DistJump -= G_MinusJump;
         }
         else
         {
            Etat = "EndJump";
         }
      }
   };
   ObjCar.prototype.EndJump = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrEndJump)
         {
            Etat = "Land";
         }
      }
   };
   ObjCar.prototype.Land = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrLand)
         {
            Jumping = false;
            Etat = "EndLand";
         }
      }
   };
   ObjCar.prototype.EndLand = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrEndLand)
         {
            Etat = "Run";
         }
      }
   };
   ObjCar.prototype.BStartJump = function()
   {
      with(this)
      {
         Jumping = true;
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrJump)
         {
            DistJump = SpdNow;
            if(BoostOn == false)
            {
               Etat = "Jump";
            }
            else
            {
               Etat = "BJump";
            }
         }
      }
   };
   ObjCar.prototype.BJump = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(DistJump > 0)
         {
            DistJump -= G_MinusJump;
         }
         else if(BoostOn == false)
         {
            Etat = "EndJump";
         }
         else
         {
            Etat = "BEndJump";
         }
      }
   };
   ObjCar.prototype.BEndJump = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrEndJump)
         {
            if(BoostOn == false)
            {
               Etat = "Land";
            }
            else
            {
               Etat = "BLand";
            }
         }
      }
   };
   ObjCar.prototype.BLand = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrLand)
         {
            Jumping = false;
            if(BoostOn == false)
            {
               Etat = "EndLand";
            }
            else
            {
               Etat = "BEndLand";
            }
         }
      }
   };
   ObjCar.prototype.BEndLand = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         CalculDist();
         CalculSpdNow();
         if(_parent[G_PlayerCar].Etat._currentframe >= FrEndLand)
         {
            if(BoostOn == false)
            {
               Etat = "Run";
            }
            else
            {
               Etat = "BRun";
            }
         }
      }
   };
   ObjCar.prototype.PassGate = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
      }
   };
   ObjCar.prototype.BPassGate = function()
   {
      with(this)
      {
         CalculSpdMod();
         CheckBorder();
         CalculSpdNow();
      }
   };
   ObjCar.prototype.Win = function()
   {
      with(this)
      {
         ModMoveX = 0;
         MoveX = 0;
         SpdMod = 0;
         SpdNow = 0;
         if(_parent[G_PlayerCar].Etat._currentframe >= FrWin)
         {
            _root.TransScore = G_Score;
            _root.TransTime = G_NowTime;
            _parent.gotoAndStop("Win");
         }
      }
   };
   ObjCar.prototype.ChangeEtat = function(NewAction)
   {
      with(this)
      {
         EtatOld = Etat;
         Etat = NewAction;
         _parent[G_PlayerCar].gotoAndStop(NewAction);
      }
   };
   ObjCar.prototype.Actions = function()
   {
      with(this)
      {
         if(G_Pause == false)
         {
            if(BoostOn == true)
            {
               _parent.TimerBoost.nextFrame();
               if(_parent.TimerBoost._currentframe != 1)
               {
                  _parent.TimerBoost.SpdLine.gotoAndStop(_parent.Route._currentframe);
               }
               if((G_FlagSpdLine eq "PasLa" or G_FlagSpdLine eq "Out") and _parent.Control[G_PlayerCar].SpdNow >= _parent.Control[G_PlayerCar].SpdMaxB / 2)
               {
                  _parent.Boost.gotoAndStop("Joue");
                  G_FlagSpdLine = "In";
                  _parent.TimerBoost.SpdLine.ActLine.gotoAndStop("In");
               }
               else if(G_FlagSpdLine eq "In" and _parent.Control[G_PlayerCar].SpdNow < _parent.Control[G_PlayerCar].SpdMaxB / 2)
               {
                  G_FlagSpdLine = "Out";
                  _parent.TimerBoost.SpdLine.ActLine.gotoAndStop("Out");
               }
            }
            else if(G_FlagSpdLine eq "In")
            {
               G_FlagSpdLine = "Out";
               _parent.TimerBoost.SpdLine.ActLine.gotoAndStop("Out");
            }
         }
         if(G_Pause == true)
         {
            if(InPause == false)
            {
               InPause = true;
               _parent[G_PlayerCar].Etat.stop();
            }
         }
         else
         {
            if(InPause == true)
            {
               InPause = false;
               _parent[G_PlayerCar].Etat.play();
            }
            this[Etat]();
         }
         ControlSon();
      }
   };
   ObjCar.prototype.GiveSpd = function()
   {
      with(this)
      {
         return SpdNow;
      }
   };
   ObjCar.prototype.GiveDist = function()
   {
      with(this)
      {
         if(G_InWarp == false)
         {
            return DistRun;
         }
         return DistRunWarp;
      }
   };
   ObjCar.prototype.IniDist = function()
   {
      with(this)
      {
         DistRun = 0;
      }
   };
   ObjCar.prototype.CalculSpdMod = function()
   {
      with(this)
      {
         SpdMod = 0;
         CheckSpdUp();
         CheckBreak();
         CalculDist();
      }
   };
   ObjCar.prototype.CheckSpdUp = function()
   {
      with(this)
      {
         if(Key.isDown(38) or BoostOn == true)
         {
            if(BoosOn == true)
            {
               SpdMod += SpdUpB;
            }
            else
            {
               SpdMod += SpdUp;
            }
         }
         else if(BoostOn == true)
         {
            SpdMod = 0;
         }
         else
         {
            SpdMod -= SpdDown;
         }
      }
   };
   ObjCar.prototype.CheckBreak = function()
   {
      with(this)
      {
         if(Key.isDown(40))
         {
            SpdMod -= SpdBreak;
            _parent[G_PlayerCar].Etat.Break.gotoAndStop("On");
         }
         else
         {
            _parent[G_PlayerCar].Etat.Break.gotoAndStop("Off");
         }
      }
   };
   ObjCar.prototype.CheckBorder = function()
   {
      with(this)
      {
         if(PosX < G_BorderG or PosX > G_BorderD)
         {
            HitBorder = true;
         }
         else
         {
            HitBorder = false;
         }
      }
   };
   ObjCar.prototype.CalculSpdNow = function()
   {
      with(this)
      {
         if(BoostDown == true and BoostOn == false)
         {
            SpdMod = 0;
         }
         SpdNow += SpdMod;
         if(SpdNow < 0 and BoostOn == false)
         {
            SpdNow = 0;
         }
         else if(SpdNow < SpdBMin and BoostOn == true and SpdMod < 0)
         {
            SpdNow = SpdBMin;
         }
         else if(HitBorder == true)
         {
            if(SpdNow > SpdBorderMax)
            {
               SpdNow -= SpdBorderMod;
            }
         }
         else if(BoostOn == true)
         {
            if(SpdNow > SpdMaxB)
            {
               SpdNow = SpdMaxB;
            }
            BoostDown = true;
         }
         else if(SpdNow > SpdMax)
         {
            if(BoostDown == true)
            {
               SpdNow -= BSpdDown;
            }
            else
            {
               SpdNow = SpdMax;
            }
         }
         else if(BoostDown == true)
         {
            BoostDown = false;
         }
      }
   };
   ObjCar.prototype.CalculMoveX = function()
   {
      with(this)
      {
         ModMoveX = 0;
         CheckControlX();
         CalculXCurve();
         MoveCarX();
      }
   };
   ObjCar.prototype.CheckControlX = function()
   {
      with(this)
      {
         if(SpdNow == 0)
         {
            Etat = "Idle";
         }
         else
         {
            if(Key.isDown(39) and Key.isDown(37))
            {
               DestMoveX = 0;
            }
            else if(Key.isDown(39))
            {
               DestMoveX = TireMax;
            }
            else if(Key.isDown(37))
            {
               DestMoveX = TireMax * -1;
            }
            else
            {
               DestMoveX = 0;
            }
            if(DestMoveX < 0)
            {
               MoveX -= TireMod;
               if(MoveX < DestMoveX)
               {
                  MoveX = DestMoveX;
               }
            }
            else if(DestMoveX > 0)
            {
               MoveX += TireMod;
               if(MoveX > DestMoveX)
               {
                  MoveX = DestMoveX;
               }
            }
            else if(MoveX > 0)
            {
               MoveX -= TireMod;
               if(MoveX < 0)
               {
                  MoveX = 0;
               }
            }
            else if(MoveX < 0)
            {
               MoveX += TireMod;
               if(MoveX > 0)
               {
                  MoveX = 0;
               }
            }
            else
            {
               MoveX = 0;
            }
            var RatioSpd = SpdNow / SpdMax;
            RatioSpd = Math.sqrt(RatioSpd);
            RatioSpd *= 2;
            if(RatioSpd > 1)
            {
               RatioSpd = 1;
            }
            MoveX *= RatioSpd;
         }
      }
   };
   ObjCar.prototype.ControlTurn = function()
   {
      with(this)
      {
         if(Etat eq "Run" or Etat eq "BRun")
         {
            if(DestMoveX > 0)
            {
               if(BoostOn == true)
               {
                  Etat = "BTurnR";
               }
               else
               {
                  Etat = "TurnR";
               }
            }
            else if(DestMoveX < 0)
            {
               if(BoostOn == true)
               {
                  Etat = "BTurnL";
               }
               else
               {
                  Etat = "TurnL";
               }
            }
         }
         else if(Etat eq "TurnR" or Etat eq "BTurnR" or Etat eq "TurningR" or Etat eq "BTurningR")
         {
            if(DestMoveX < TireMax)
            {
               if(BoostOn == true)
               {
                  Etat = "BReturnR";
               }
               else
               {
                  Etat = "ReturnR";
               }
            }
         }
         else if(Etat eq "ReturnR" or Etat eq "BReturnR")
         {
            if(DestMoveX == TireMax)
            {
               if(BoostOn == true)
               {
                  Etat = "BTurnR";
               }
               else
               {
                  Etat = "TurnR";
               }
            }
         }
         else if(Etat eq "TurnL" or Etat eq "BTurnL" or Etat eq "TurningL" or Etat eq "BTurningL")
         {
            if(DestMoveX > TireMax * -1)
            {
               if(BoostOn == true)
               {
                  Etat = "BReturnL";
               }
               else
               {
                  Etat = "ReturnL";
               }
            }
         }
         else if(Etat eq "ReturnL" or Etat eq "BReturnL")
         {
            if(DestMoveX == TireMax * -1)
            {
               if(BoostOn == true)
               {
                  Etat = "BTurnR";
               }
               else
               {
                  Etat = "TurnR";
               }
            }
         }
      }
   };
   ObjCar.prototype.CalculXCurve = function()
   {
      with(this)
      {
         if(SpdNow > G_SpdMinCentri)
         {
            var RatioSpd = SpdNow / 100;
            var CurveDegre = G_FrMid - _parent.Route._currentframe;
            var CentriX = -1 * (G_CentriForce * CurveDegre);
            CentriX *= RatioSpd;
            ModMoveX += CentriX;
         }
      }
   };
   ObjCar.prototype.MoveCarX = function()
   {
      with(this)
      {
         var TotMoveX = MoveX + ModMoveX;
         var PosXNew = PosX + TotMoveX;
         if(PosXNew < G_MinPosX)
         {
            PosXNew = G_MinPosX;
         }
         else if(PosXNew > G_MaxPosX)
         {
            PosXNew = G_MaxPosX;
         }
         PosX = PosXNew;
         _parent[G_PlayerCar]._x = PosXNew;
      }
   };
   ObjCar.prototype.CalculDist = function()
   {
      with(this)
      {
         if(G_InWarp == false)
         {
            DistRun += SpdNow / SpdMaxB;
         }
         else
         {
            DistRunWarp += SpdNow / SpdMaxB;
         }
      }
   };
   ObjCar.prototype.HitWater = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2 * 0.8;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               Etat = "Spin";
            }
         }
      }
   };
   ObjCar.prototype.HitRedCone = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2 * 0.8;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               G_Score -= PtMinusCone;
               if(G_Score < 0)
               {
                  G_Score = 0;
               }
               Etat = "Hit";
               _parent.Control[NomObs].StopScroll = true;
               if(random(100) < 50)
               {
                  _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("HittedD");
               }
               else
               {
                  _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("HittedG");
               }
            }
         }
      }
   };
   ObjCar.prototype.HitPlank = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2 * 0.8;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               G_Score -= PtMinusPlank;
               if(G_Score < 0)
               {
                  G_Score = 0;
               }
               Etat = "HitSlow";
               _parent.Control[NomObs].StopScroll = true;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
            }
         }
      }
   };
   ObjCar.prototype.HitJump = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               if(BoostOn == true)
               {
                  Etat = "BStartJump";
               }
               else
               {
                  Etat = "StartJump";
               }
            }
         }
      }
   };
   ObjCar.prototype.HitBoost = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               BoostDown = false;
               BoostOn = true;
               Etat = "BStart";
               _parent.Control[NomObs].StopScroll = true;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
            }
         }
      }
   };
   ObjCar.prototype.HitPtsGrd = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               G_Score += eval("PtsAdd" + _parent.Control[NomObs].NoPts);
               if(G_Score < 0)
               {
                  G_Score = 0;
               }
               _parent.Control[NomObs].StopScroll = true;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
            }
         }
      }
   };
   ObjCar.prototype.HitPtsUp = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == true)
            {
               G_Score += eval("PtsAdd" + _parent.Control[NomObs].NoPts);
               if(G_Score < 0)
               {
                  G_Score = 0;
               }
               _parent.Control[NomObs].StopScroll = true;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
            }
         }
      }
   };
   ObjCar.prototype.HitTimeGrd = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               G_NowTime += TimeAdd;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
               _parent.Control[NomObs].StopScroll = true;
            }
         }
      }
   };
   ObjCar.prototype.HitTimeUp = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == true)
            {
               G_NowTime += TimeAdd;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
               _parent.Control[NomObs].StopScroll = true;
            }
         }
      }
   };
   ObjCar.prototype.HitKey = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == false)
            {
               _parent.InWarp.gotoAndStop("Joue");
               G_InWarp = true;
               G_CurveWarp = G_Curve;
               G_WarpGet = true;
               DistRunWarp = 0;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
               _parent.Map.Map.gotoAndStop("WarpZone");
               _parent.EnterWarp.play();
               _parent.TxtWarp.gotoAndPlay(2);
               ClearObs();
            }
         }
      }
   };
   ObjCar.prototype.HitKeyUp = function(NomObs)
   {
      with(this)
      {
         var ObsX = _parent.Obs[NomObs]._x;
         var DistCheck = _parent.Obs[NomObs]._width / 2;
         var CheckR = ObsX + DistCheck;
         var CheckL = ObsX - DistCheck;
         if(CheckR >= PosX - BorneL and CheckR <= PosX + BorneR or CheckL >= PosX - BorneL and CheckL <= PosX + BorneR or ObsX >= PosX - BorneL and ObsX <= PosX + BorneR)
         {
            _parent.Control[NomObs].Hitted = true;
            if(Jumping == true)
            {
               G_InWarp = true;
               G_CurveWarp = G_Curve;
               G_WarpGet = true;
               DistRunWarp = 0;
               _parent.Obs[NomObs].ScaleMovie.Obj.gotoAndStop("Hitted");
               _parent.Map.Map.gotoAndStop("WarpZone");
               _parent.EnterWarp.play();
               _parent.TxtWarp.gotoAndPlay(2);
               ClearObs();
            }
         }
      }
   };
   ObjCar.prototype.HitFlag = function(NomObs)
   {
      var _loc1_ = _parent;
      G_CurrentLap++;
      if(G_CurrentLap > 1)
      {
         _loc1_.Control[G_PlayerCar].IniDist();
         if(G_CurrentLap > G_NbLaps)
         {
            G_Racing = false;
            _loc1_.PassGate.play();
            _loc1_.Control[G_PlayerCar].Etat = "PassGate";
         }
         else
         {
            _loc1_.TxtLaps.nextFrame();
            _loc1_.Interface.Laps.nextFrame();
         }
      }
      _loc1_.Control[NomObs].Hitted = true;
   };
   ObjCar.prototype.HitCone = function(NomObs)
   {
      _parent.Control[NomObs].Hitted = true;
   };
   ObjCar.prototype.HitFlecheD = function(NomObs)
   {
      _parent.Control[NomObs].Hitted = true;
   };
   ObjCar.prototype.HitFlecheG = function(NomObs)
   {
      _parent.Control[NomObs].Hitted = true;
   };
   ObjCar.prototype.ControlSon = function()
   {
      with(this)
      {
         if(G_Pause == false)
         {
            if(Etat eq "Idle")
            {
               _parent.SonIdle.gotoAndStop("Joue");
            }
         }
         else
         {
            _parent.SonIdle.gotoAndStop("Arret");
         }
         if(G_Pause == false)
         {
            if(G_InWarp == true)
            {
               if(_parent.Mus._currentframe != 2)
               {
                  _parent.Mus.gotoAndStop("Arret");
               }
               if(_parent.InWarp._currentframe != 3)
               {
                  _parent.InWarp.gotoAndStop("Joue");
               }
               if(_parent.SonBizz._currentframe == 1)
               {
                  _parent.SonBizz.gotoAndPlay("Joue");
               }
            }
            else if(_parent.SonBizz._currentframe != 1)
            {
               _parent.SonBizz.gotoAndStop(1);
            }
         }
         if(G_Racing == true and G_Pause == false)
         {
            if(Key.isDown(38) and !Key.isDown(40) and BoostOn == false and Jumping == false and Etat ne "Spin" and Etat ne "HitSlow" and Etat ne "Win")
            {
               _parent.SonBreak.gotoAndStop(1);
               if(_parent.SonSpdUp._currentframe == 1)
               {
                  _parent.SonSpdUp.gotoAndPlay("Shift1");
               }
            }
            else if(_parent.Engine._currentframe == 3)
            {
               if(_parent.SonSlow._currentframe == 1 and Jumping == false and Etat ne "Spin" and BoostOn == false)
               {
                  _parent.SonSlow.gotoAndPlay("Break1");
               }
               _parent.Engine.gotoAndStop("Arret");
               _parent.SonSpdUp.gotoAndStop(1);
            }
            if(Key.isDown(40) and SpdNow > 0 and Jumping == false and Etat ne "Spin" and Etat ne "Win")
            {
               _parent.SonBreak.gotoAndStop(3);
            }
            else
            {
               _parent.SonBreak.gotoAndStop(1);
            }
            if(G_FlagSpdLine eq "PasLa")
            {
               if(_parent.Boost._currentframe != 2)
               {
                  _parent.Boost.gotoAndStop("Arret");
               }
            }
            else if(G_FlagSpdLine eq "In")
            {
               if(_parent.Boost._currentframe != 3)
               {
                  _parent.Boost.gotoAndStop("Joue");
               }
            }
            else if(_parent.Boost._currentframe != 2)
            {
               _parent.Boost.gotoAndStop("Arret");
            }
         }
         else if(G_Pause == true or G_Racing == false)
         {
            _parent.Engine.gotoAndStop("Arret");
            _parent.Boost.gotoAndStop("Arret");
            if(_parent.InWarp._currentframe != 2)
            {
               _parent.InWarp.gotoAndStop("Arret");
            }
         }
         if(Etat eq "Win")
         {
            _parent.Engine.gotoAndStop("Arret");
            _parent.Boost.gotoAndStop("Arret");
         }
      }
   };
   CreerObs = function(TypeObs, PosXRoad)
   {
      var _loc2_ = _parent;
      var _loc1_;
      var _loc3_;
      if(TabObs.length < NbObsRef)
      {
         _loc1_ = "Obs" + NextObs;
         NextObs += 1;
         _loc3_ = NextDepth;
         NextDepth -= 1;
         var ObsRef = "ObsGuide" + NextObsRef;
         NextObsRef += 1;
         if(NextObsRef > NbObsRef)
         {
            NextObsRef = 1;
         }
         _loc2_.Route["ObsGuide" + NextObsRef].Guide.gotoAndStop(1);
         if(_loc2_.Route["ObsGuide" + NextObsRef].Guide._currentframe == 1)
         {
            duplicateMovieClip(_loc2_.Obs[TypeObs],_loc1_,16384 + _loc3_);
            if(this[_loc1_] == null)
            {
               this[_loc1_] = new ObjObs(TypeObs,PosXRoad,_loc1_,ObsRef);
            }
            TabObs.push(_loc1_);
         }
         else
         {
            trace("FrGuide " + _loc2_.Route["ObsGuide" + NextObsRef].Guide._currentframe);
         }
      }
   };
   ObjObs.prototype.KillObs = function()
   {
      with(this)
      {
         _parent.Route[Ref].Guide.gotoAndStop(1);
         TabObs.splice(i,1);
         i -= 1;
         delete _parent.Control[Nom];
         _parent.Obs[Nom].removeMovieClip();
      }
   };
   ControlScroll = function()
   {
      var _loc1_ = _parent;
      var _loc3_;
      var _loc2_;
      if(G_Pause == false)
      {
         _loc3_ = _loc1_.Control[G_PlayerCar].GiveSpd();
         _loc2_ = _loc1_.Control[G_PlayerCar].GiveDist();
         ControlLine(_loc3_);
         ControlMap(_loc2_);
         if(G_FlagCurve == 1)
         {
            IniCurve();
         }
         if(G_Curve ne "")
         {
            ControlRoad();
         }
         ControlBg();
      }
      if(TabObs.length > 0)
      {
         i = 0;
         while(i < TabObs.length)
         {
            if(_loc1_.Control[TabObs[i]].StopScroll == false)
            {
               ControlObs(TabObs[i]);
            }
            else
            {
               CheckKillObs(TabObs[i]);
            }
            i++;
         }
      }
   };
   ControlLine = function(CurrentSpd)
   {
      var _loc2_ = _parent;
      var _loc3_ = int(CurrentSpd / G_RatioObsSpd);
      var _loc1_ = _loc2_.Route.Line._currentframe + _loc3_;
      if(_loc1_ > G_FrLine)
      {
         _loc1_ -= G_FrLine;
      }
      _loc2_.Route.Line.gotoAndStop(_loc1_);
      _loc2_.Route.Chemin.gotoAndStop(_loc1_);
   };
   ControlMap = function(DistRun)
   {
      var _loc1_;
      if(G_InWarp == false)
      {
         _loc1_ = int(DistRun);
      }
      else
      {
         _loc1_ = int(DistRun) + G_LgWarp;
      }
      if(_loc1_ > 0)
      {
         _parent.Map.Map.gotoAndStop(_loc1_);
      }
   };
   ControlRoad = function()
   {
      var _loc2_ = _parent;
      var CurrentDist = _loc2_.Control[G_PlayerCar].GiveDist();
      var _loc3_ = CurrentDist - G_StartCurve;
      var _loc1_;
      if(G_FrEndCurve < G_FrStartCurve)
      {
         _loc1_ = G_FrStartCurve - int(_loc3_ * G_RatioTurn);
         if(_loc1_ < G_FrEndCurve)
         {
            _loc1_ = G_FrEndCurve;
         }
      }
      else
      {
         _loc1_ = G_FrStartCurve + int(_loc3_ * G_RatioTurn);
         if(_loc1_ > G_FrEndCurve)
         {
            _loc1_ = G_FrEndCurve;
         }
      }
      _loc2_.Route.gotoAndStop(_loc1_);
      _loc2_.Route.Gazon.GazonD.gotoAndStop(_loc1_);
      _loc2_.Route.Gazon.GazonG.gotoAndStop(_loc1_);
      if(_loc1_ == G_FrEndCurve)
      {
         G_StartCurve = 0;
         G_FrStartCurve = 0;
         G_FrEndCurve = 0;
      }
   };
   ControlBg = function()
   {
      var _loc1_ = _parent.Map.Map.Degre._rotation;
      if(_loc1_ < 0)
      {
         _loc1_ = 360 + _loc1_;
      }
      _loc1_ = _loc1_ * 3 + 1;
      _parent.Bg.gotoAndStop(int(_loc1_));
   };
   IniCurve = function()
   {
      G_FlagCurve = 0;
      G_StartCurve = _parent.Control[G_PlayerCar].GiveDist();
      G_FrStartCurve = _parent.Route._currentframe;
      G_FrEndCurve = eval("G_Fr" + G_Curve);
   };
   ControlObs = function(NomObs)
   {
      var _loc1_ = _parent;
      var _loc2_ = NomObs;
      var _loc3_;
      if(G_Pause == false)
      {
         var ObsRef = _loc1_.Control[_loc2_].Ref;
         var CurrentFrRef = _loc1_.Route[ObsRef].Guide._currentframe;
         _loc3_ = CurrentFrRef + int(_loc1_.Control[G_PlayerCar].SpdNow / G_RatioObsSpd);
         _loc1_.Route[ObsRef].Guide.gotoAndStop(_loc3_);
         _loc1_.Obs[_loc2_].gotoAndStop(_loc3_);
         _loc1_.pt = new Object();
         _loc1_.pt.x = 0;
         _loc1_.pt.y = 0;
         _loc1_.Route[ObsRef].Guide.ObsRef.localToGlobal(_loc1_.pt);
         var CurrentLg = (_loc1_.pt.y - G_RoadStartY) * (G_LgRoadMax - G_LgRoadMin) / G_LongRoadY + G_LgRoadMin;
         var ModPosX = _loc1_.Control[_loc2_].PosXRoad * CurrentLg / G_LgRoadMin;
         _loc1_.Obs[_loc2_]._x = _loc1_.pt.x + ModPosX;
         _loc1_.Obs[_loc2_]._y = _loc1_.pt.y;
         if(_loc3_ >= G_FrObsRefHit and _loc1_.Control[_loc2_].Hitted == false)
         {
            _loc1_.Control[G_PlayerCar]["Hit" + _loc1_.Control[_loc2_].Type](_loc2_);
         }
         if(_loc3_ >= G_FrObsRef and _loc1_.Control[_loc2_].StopScroll == false)
         {
            _loc1_.Control[_loc2_].KillObs();
         }
      }
      CheckObsPause(_loc2_);
   };
   CheckKillObs = function(NomObs)
   {
      var _loc1_ = NomObs;
      if(_parent.Control[_loc1_].CanBeKill == true)
      {
         _parent.Control[_loc1_].KillObs();
      }
      CheckObsPause(_loc1_);
   };
   ClearObs = function()
   {
      var _loc1_ = _parent;
      i = 0;
      while(i < TabObs.length)
      {
         _loc1_.Route[_loc1_.Control[TabObs[i]].Ref].Guide.gotoAndStop(400);
         i++;
      }
   };
   CheckObsPause = function(NomObs)
   {
      var _loc1_ = _parent;
      var _loc2_ = NomObs;
      if(G_Pause == true)
      {
         if(_loc1_.Control[_loc2_].InPause == false)
         {
            _loc1_.Control[_loc2_].InPause = true;
            _loc1_.Obs[_loc2_].ScaleMovie.Obj.Etat.stop();
         }
      }
      else if(_loc1_.Control[_loc2_].InPause == true)
      {
         _loc1_.Control[_loc2_].InPause = false;
         _loc1_.Obs[_loc2_].ScaleMovie.Obj.Etat.play();
      }
   };
   ControlTime = function()
   {
      var _loc1_ = _parent;
      if(G_Pause == true or G_Racing == false)
      {
         _loc1_.Interface.Timer.Conteur.stop();
      }
      else
      {
         _loc1_.Interface.Timer.Conteur.play();
         if(G_NowTime == 0)
         {
            G_Racing = false;
            set("_root:TimeUp",true);
            _loc1_.gotoAndStop("Win");
         }
      }
   };
   ControlScore = function()
   {
      _parent.Interface.TxtScore = G_Score;
   };
   PauseItems = function()
   {
      var _loc1_ = _parent;
      if(G_Pause == true)
      {
         if(G_ItemPause == false)
         {
            G_ItemPause = true;
            if(_loc1_.TimerBoost._currentframe > 1)
            {
               _loc1_.TimerBoost.stop();
               _loc1_.TimerBoost.SpdLine.ActLine.Lines.stop();
               _loc1_.TimerBoost.SpdLine.ActLine.Lines.Lines.stop();
            }
            if(_loc1_.EnterWarp._currentframe > 1)
            {
               _loc1_.EnterWarp.stop();
            }
            if(_loc1_.ExitWarp._currentframe > 1)
            {
               _loc1_.ExitWarp.stop();
            }
            if(_loc1_.PassGate._currentframe > 1)
            {
               _loc1_.PassGate.stop();
            }
            if(_loc1_.SonBizz._currentframe > 1)
            {
               _loc1_.SonBizz.stop();
            }
            if(G_BgModColor == true)
            {
               _loc1_.Bg.Bg1.stop();
               _loc1_.Bg.Bg2.stop();
            }
            _loc1_.TxtLaps.Text.stop();
            _loc1_.TxtWarp.stop();
         }
      }
      else if(G_ItemPause == true)
      {
         G_ItemPause = false;
         if(_loc1_.TimerBoost._currentframe > 1)
         {
            _loc1_.TimerBoost.play();
            _loc1_.TimerBoost.SpdLine.ActLine.Lines.play();
            _loc1_.TimerBoost.SpdLine.ActLine.Lines.Lines.play();
         }
         if(_loc1_.EnterWarp._currentframe > 1)
         {
            _loc1_.EnterWarp.play();
         }
         if(_loc1_.ExitWarp._currentframe > 1)
         {
            _loc1_.ExitWarp.play();
         }
         if(_loc1_.PassGate._currentframe > 1)
         {
            _loc1_.PassGate.play();
         }
         if(_loc1_.SonBizz._currentframe > 1)
         {
            _loc1_.SonBizz.play();
         }
         if(G_BgModColor == true)
         {
            _loc1_.Bg.Bg1.play();
            _loc1_.Bg.Bg2.play();
         }
         _loc1_.TxtLaps.Text.play();
         if(_loc1_.TxtWarp._currentframe != 1)
         {
            _loc1_.TxtWarp.play();
         }
      }
   };
}
