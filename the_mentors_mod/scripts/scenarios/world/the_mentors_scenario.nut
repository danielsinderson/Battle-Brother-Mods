// The Mentors origin.
//
// Builds on the random world/company state pioneered by Sato's "Established
// Company" origin (https://github.com/jcsato/sato_established_company_mod), but
// replaces the starting roster with a guaranteed teacher-and-student mix:
//
//   * Two veteran combat brothers at level 3, with decent talent stars and no
//     permanent injuries - the mentors.
//   * Two lowborn brothers at level 1 with excellent potential - the students.
//
// Everything else about the start (faction relations, renown, money, food,
// tools, mood, the battle/champion flavor names, the intro event) is kept in
// the spirit of Established Company so the world still feels lived-in.

the_mentors_scenario <- inherit("scripts/scenarios/world/starting_scenario", {
		m = {
			MoodEffects = null
		},
		function create() {
			m.ID = "scenario.the_mentors";
			m.Name = "The Mentors";
			m.Description = "[p=c][img]gfx/ui/events/event_64.png[/img][/p][p]Every sword arm you swing today was taught by someone who swung it before you. Two grizzled veterans have thrown in with your banner, and with them a pair of green recruits who have yet to see real blood - but who show the kind of promise old soldiers spend their lives hoping to find. Forge the students in the fire the mentors have already survived, and the company you build may outlast every name in the ledgers.\n\n[color=#bcad8c]A quick start into a randomized world with two seasoned combatants and two raw but gifted recruits.[/color][/p]";
			m.Difficulty = 1;
			m.Order = 16;
		}

		function onSpawnAssets() {
			local roster = World.getPlayerRoster();
			local names = [];

			for (local i = 0; i < 4; i = ++i) {
				local bro;
				bro = roster.create("scripts/entity/tactical/player");
				bro.m.HireTime = Time.getVirtualTimeF();

				while (names.find(bro.getNameOnly()) != null) {
					bro.setName(Const.Strings.CharacterNames[Math.rand(0, Const.Strings.CharacterNames.len() - 1)]);
				}

				names.push(bro.getNameOnly());
			}

			generateBattleName();
			generateChampionName();

			m.MoodEffects = [{
					positive = false,
					magnitude = 0.5,
					reason = "Lost his trusty weapon in a retreat"
				},
				{
					positive = false,
					magnitude = 0.5,
					reason = "Was mocked for not being able to whistle"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Felt better about himself due to his singing talent"
				},
				{
					positive = true,
					magnitude = 1.0,
					reason = "Bedded a duke\'s wife and lived"
				},
				{
					positive = false,
					magnitude = 1.0,
					reason = "His sweetheart left him for another man"
				},
				{
					positive = true,
					magnitude = 1.0,
					reason = "Found new love"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Had the best meal of his life"
				},
				{
					positive = false,
					magnitude = 0.5,
					reason = "Hasn\'t slept well in weeks"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Gained confidence in his abilities"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Learned about saving for retirement"
				},
				{
					positive = false,
					magnitude = 0.5,
					reason = "Realized he has no savings"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Learned how to operate a loom"
				},
				{
					positive = false,
					magnitude = 0.5,
					reason = "Forgot how to spell his name"
				},
				{
					positive = true,
					magnitude = 1.0,
					reason = "Learned a new combat technique"
				},
				{
					positive = false,
					magnitude = 1.0,
					reason = "His father died"
				},
				{
					positive = true,
					magnitude = 1.0,
					reason = "His cousin died"
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Learned to play an instrument"
				},
				{
					positive = true,
					magnitude = 1.0,
					reason = "Led the company to victory against " + World.Statistics.getFlags().get("TheMentorsChampionName")
				},
				{
					positive = false,
					magnitude = 1.0,
					reason = "Lost many comrades in " + World.Statistics.getFlags().get("TheMentorsBattleName")
				},
				{
					positive = true,
					magnitude = 0.5,
					reason = "Proved himself in battle"
				}
			];

			local bros = roster.getAll();

			// --- The mentors: two veteran combat brothers, level 3, decent stars,
			//     and guaranteed free of permanent injuries. ---
			local melee_mentors = [bros[0]];
			foreach(mentor in melee_mentors) {
				mentor.setStartValuesEx(getMeleeMentorBackground(false));
				removeExcludedTraits(mentor);

				// Level them to 3. As with Established Company, the level-ups are
				// left pending so the player resolves them - the decent talent
				// stars below steer those rolls toward strong attributes.
				mentor.m.PerkPoints = 2;
				mentor.m.LevelUps = 2;
				mentor.m.Level = 3;

				// Decent stars: either two two-star talents and a one-star,
				// or one three-star talent and two one-stars.
				setTalentStars(mentor, getMentorStars(), "melee_mentor");
				addMentorFlavor(mentor);
				getRandomMoodEffects(mentor, false);
			}
			melee_mentors[0].setPlaceInFormation(3);



			local ranged_mentors = [bros[1]];
			foreach(mentor in ranged_mentors) {
				mentor.setStartValuesEx(getRangedMentorBackground(false));
				removeExcludedTraits(mentor);

				// Level them to 3. As with Established Company, the level-ups are
				// left pending so the player resolves them - the decent talent
				// stars below steer those rolls toward strong attributes.
				mentor.m.PerkPoints = 2;
				mentor.m.LevelUps = 2;
				mentor.m.Level = 3;

				// Decent stars: either two two-star talents and a one-star,
				// or one three-star talent and two one-stars.
				setTalentStars(mentor, getMentorStars(), "ranged_mentor");
				addMentorFlavor(mentor);
				getRandomMoodEffects(mentor, false);
			}
			ranged_mentors[0].setPlaceInFormation(4);

			// --- The students: two lowborn brothers, level 1, excellent potential. ---
			local melee_students = [bros[2]];
			foreach(student in melee_students) {
				student.setStartValuesEx(getMeleeMenteeBackground());
				removeExcludedTraits(student);

				// Excellent potential: two three-star talents and a two-star.
				setTalentStars(student, [3, 3, 2], "melee_mentee");
				addStudentFlavor(student);
				getRandomMoodEffects(student, false);
			}
			melee_students[0].setPlaceInFormation(5);

			local ranged_students = [bros[3]];
			foreach(student in ranged_students) {
				student.setStartValuesEx(getRangedMenteeBackground());
				removeExcludedTraits(student);

				// Excellent potential: two three-star talents and a two-star.
				setTalentStars(student, [3, 3, 2], "ranged_mentee");
				addStudentFlavor(student);
				getRandomMoodEffects(student, false);
			}
			ranged_students[0].setPlaceInFormation(6);

			local foodBudget = Math.rand(100, 140) - (World.Assets.getEconomicDifficulty() * 20);
			local foodItems = getFoodItems(foodBudget);
			foreach(foodItem in foodItems) {
				World.Assets.getStash().add(foodItem);
			}

			local businessReputation = Math.floor(Math.rand(100, 300) * 0.1) * 10;
			World.Assets.m.BusinessReputation = businessReputation;

			local moralReputation = Math.rand(30, 70);
			World.Assets.m.MoralReputation = moralReputation;

			local moneyModifer = Math.rand(300, 500) - (World.Assets.getEconomicDifficulty() * 200);
			foreach(bro in bros) {
				local broHasInjury = bro.getSkills().hasSkillOfType(Const.SkillType.Injury);
				local broMoneyModifier = Math.min(500, bro.getBackground().m.HiringCost) * Math.max(1, (bro.getLevel() - (1 * (broHasInjury ? 1 : 0))));

				moneyModifer -= broMoneyModifier;
			}
			World.Assets.m.Money = Math.floor((World.Assets.m.Money + moneyModifer) * 0.1) * 10;
			if (World.Assets.m.Money < 100)
				World.Assets.m.Money = Math.floor(Math.rand(100, 300) * 0.1) * 10;

			local toolResources = 110 - (World.Assets.getEconomicDifficulty() * 30);

			World.Assets.m.ArmorParts = Math.rand(0, toolResources);
			toolResources -= World.Assets.m.ArmorParts;
			World.Assets.m.Medicine = Math.rand(0, toolResources);
			toolResources -= World.Assets.m.Medicine;
			World.Assets.m.Ammo = toolResources;

			m.MoodEffects = null;
		}

		// Rolls a mentor's talent star spread: either two two-star talents and
		// a one-star, or one three-star talent and two one-stars.
		function getMentorStars() {
			local options = [
				[2, 1, 1],
				[1, 2, 1],
				[2, 2, 1],
				[3, 1, 1],
				[1, 3, 1],
				[2, 2, 2],
				[3, 2, 1],
				[2, 3, 1]
			];
			return options[Math.rand(0, options.len() - 1)];
		}

		// Returns a shuffled copy of _arr, so star counts land on a random
		// attribute within the chosen set rather than always the same slot.
		function shuffled(_arr) {
			local pool = clone _arr;
			local result = [];
			while (pool.len() > 0) {
				local index = Math.rand(0, pool.len() - 1);
				result.push(pool[index]);
				pool.remove(index);
			}
			return result;
		}

		// Assign talent "stars" to a brother. Existing talents are cleared, then
		// each entry in _starCounts is applied to a distinct attribute. Mentors
		// (bro_type "ranged_mentor"/"melee_mentor") draw their three attributes
		// from a curated set of triples; everyone else draws from a pool weighted
		// toward generally useful, melee-leaning stats.
		function setTalentStars(_bro, _starCounts, bro_type) {
			for (local i = 0; i < _bro.m.Talents.len(); i = ++i) {
				_bro.m.Talents[i] = 0;
			}

			// Mentors draw their three talents from a curated set of attribute
			// triples (rather than an independently-weighted pool), so every roll
			// produces a coherent, thematically sound combination.
			if (bro_type == "ranged_mentor") {
				local sets = [
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Initiative],
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Hitpoints],
					[Const.Attributes.RangedSkill, Const.Attributes.Initiative, Const.Attributes.Hitpoints],
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Bravery],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.Hitpoints],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.Fatigue]
				];
				local chosenSet = sets[Math.rand(0, sets.len() - 1)];
				foreach(i, attribute in chosenSet) {
					_bro.m.Talents[attribute] = _starCounts[i];
				}
				return;
			} else if (bro_type == "melee_mentor") {
				local sets = [
					[Const.Attributes.MeleeDefense, Const.Attributes.MeleeSkill, Const.Attributes.Hitpoints],
					[Const.Attributes.MeleeDefense, Const.Attributes.MeleeSkill, Const.Attributes.Fatigue],
					[Const.Attributes.MeleeDefense, Const.Attributes.MeleeSkill, Const.Attributes.Initiative]
				];
				local chosenSet = sets[Math.rand(0, sets.len() - 1)];
				foreach(i, attribute in chosenSet) {
					_bro.m.Talents[attribute] = _starCounts[i];
				}
				return;
			} else if (bro_type == "ranged_mentee") {
				local sets = [
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Initiative],
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Hitpoints],

					[Const.Attributes.MeleeSkill, Const.Attributes.Fatigue, Const.Attributes.Bravery],
					[Const.Attributes.RangedSkill, Const.Attributes.Fatigue, Const.Attributes.Bravery],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.Bravery],

					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.Hitpoints],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.Fatigue],
					[Const.Attributes.RangedSkill, Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense]
				];
				local chosenSet = sets[Math.rand(0, sets.len() - 1)];
				foreach(i, attribute in chosenSet) {
					_bro.m.Talents[attribute] = _starCounts[i];
				}
				return;
			} else if (bro_type == "melee_mentee") {
				local sets = [
					[Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense, Const.Attributes.Hitpoints],
					[Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense, Const.Attributes.Fatigue],
					[Const.Attributes.MeleeSkill, Const.Attributes.MeleeDefense, Const.Attributes.Initiative],

					[Const.Attributes.MeleeDefense, Const.Attributes.Hitpoints, Const.Attributes.Bravery],
					[Const.Attributes.MeleeDefense, Const.Attributes.Fatigue, Const.Attributes.Bravery],
					[Const.Attributes.MeleeDefense, Const.Attributes.Hitpoints, Const.Attributes.Initiative],

					[Const.Attributes.MeleeSkill, Const.Attributes.Fatigue, Const.Attributes.Initiative],
				];
				local chosenSet = sets[Math.rand(0, sets.len() - 1)];
				foreach(i, attribute in chosenSet) {
					_bro.m.Talents[attribute] = _starCounts[i];
				}
				return;
			} else {
				local weightedPool = [
					Const.Attributes.MeleeSkill,
					Const.Attributes.Fatigue,
					Const.Attributes.MeleeDefense,
					Const.Attributes.Hitpoints,
					Const.Attributes.Initiative,
					Const.Attributes.Bravery,
					// Const.Attributes.RangedDefense,
					Const.Attributes.RangedSkill
				];

				local chosen = [];
				foreach(starCount in _starCounts) {
					local attribute;
					do {
						attribute = weightedPool[Math.rand(0, weightedPool.len() - 1)];
					} while (chosen.find(attribute) != null);

					chosen.push(attribute);
					_bro.m.Talents[attribute] = starCount;
				}
				return;
			}
		}

		// Traits that should never appear on a mentor or student. Rolled traits
		// are only known once the background is applied, so this is called
		// after setStartValuesEx() for each bro.
		function getExcludedTraits() {
			return [
				"trait.clubfooted",
				"trait.asthmatic",
				"trait.disloyal",
				"trait.craven",
				"trait.clumsy",
				"trait.dastard",
				"trait.dumb",
				"trait.fainthearted",
				"trait.fragile",
				"trait.insecure",
				"trait.superstitious"
			];
		}

		function removeExcludedTraits(_bro) {
			foreach(traitID in getExcludedTraits()) {
				if (_bro.getSkills().hasSkill(traitID)) {
					_bro.getSkills().remove(_bro.getSkills().getSkillByID(traitID));
				}
			}
		}

		function addMentorFlavor(_bro) {
			local battleName = World.Statistics.getFlags().get("TheMentorsBattleName");
			local championName = World.Statistics.getFlags().get("TheMentorsChampionName");
			local lines = [
				"A hardened veteran of " + battleName + ", this one has survived more fights than most men see in a lifetime - and the younger hands look to him to learn how they might do the same.",
				"Having stood against " + championName + " and lived to tell of it, this seasoned fighter carries scars enough to teach caution, and skill enough to teach everything else.",
				"Years of soldiering have made this one a steady presence in the shield wall. The company keeps him close, hoping his hard-won experience rubs off on the greener recruits."
			];

			_bro.getBackground().m.RawDescription += "\n\n" + lines[Math.rand(0, lines.len() - 1)];
		}

		function addStudentFlavor(_bro) {
			local lines = [
				"Raw and untested, but there is a rare spark of promise here - the kind of natural talent that veterans notice, and hope to shape before a battlefield does it for them.",
				"Green as spring grass and barely able to hold a spear straight, yet something about this one suggests they could become truly dangerous, given the right teacher and enough time to live.",
				"The company took this one on more for potential than for skill. There is a gift buried in there somewhere, waiting for a seasoned hand to draw it out."
			];

			_bro.getBackground().m.RawDescription += "\n\n" + lines[Math.rand(0, lines.len() - 1)];
		}

		function getMeleeMenteeBackground() {
			local LOWBORN_BACKGROUNDS = [
				"apprentice_background",
				"beggar_background",
				"brawler_background",
				"butcher_background",
				"caravan_hand_background",
				"cripple_background",
				"daytaler_background",
				"deserter_background",
				"eunuch_background",
				"executioner_background",
				"farmhand_background",
				"fisherman_background",
				"flagellant_background",
				"gambler_background",
				"gravedigger_background",
				"graverobber_background",
				"historian_background",
				"houndmaster_background",
				"juggler_background",
				"killer_on_the_run_background",
				"lumberjack_background",
				"mason_background",
				"militia_background",
				"miller_background",
				"miner_background",
				"monk_background",
				"peddler_background",
				"ratcatcher_background",
				"refugee_background",
				"squire_background",
				"tailor_background",
				"thief_background",
				"vagabond_background",
				"wildman_background"
			];

			if (Const.DLC.Desert) {
				LOWBORN_BACKGROUNDS.extend([
					"beggar_southern_background",
					"butcher_southern_background",
					"cripple_southern_background",
					"daytaler_southern_background",
					"fisherman_southern_background",
					"indebted_background",
					"southern_indebted_background",
					"barbarian_indebted_background",
					"peddler_southern_background",
					"tailor_southern_background",
					"thief_southern_background"
				]);
			}

			return LOWBORN_BACKGROUNDS;
		}

		function getRangedMenteeBackground() {
			local LOWBORN_BACKGROUNDS = [
				"bowyer_background",
				"cripple_background",
				"deserter_background",
				"juggler_background",
				"militia_background",
				"poacher_background",
				"shepherd_background",
				"squire_background"
			];

			if (Const.DLC.Desert) {
				LOWBORN_BACKGROUNDS.extend([
					"cripple_southern_background",
					//"indebted_background",
					//"southern_indebted_background",
					//"barbarian_indebted_background",
					"shepherd_southern_background"
				]);
			}

			return LOWBORN_BACKGROUNDS;
		}

		function getMeleeMentorBackground() {
			local COMBAT_BACKGROUNDS = [
				"bastard_background",
				"disowned_noble_background",
				"adventurous_noble_background",
				"hedge_knight_background",
				"raider_background",
				"retired_soldier_background",
				"sellsword_background",
				"swordmaster_background"
			];
		}

		if (Const.DLC.Wildmen) {
			COMBAT_BACKGROUNDS.extend([
				"barbarian_background"
			]);
		};

		if (Const.DLC.Desert) {
			COMBAT_BACKGROUNDS.extend([
				"assassin_southern_background",
				"gladiator_background"
				//"nomad_background"
			]);
		};

		if (Const.DLC.Paladins) {
			COMBAT_BACKGROUNDS.extend([
				"oathtaker_background"
			]);
		};

		return COMBAT_BACKGROUNDS;
	}

	function getRangedMentorBackground() {
		local COMBAT_BACKGROUNDS = [
			"poacher_background",
			"witchhunter_background"
			"hunter_background",
			"sellsword_background"
		];
	}

	if (Const.DLC.Unhold) {
		COMBAT_BACKGROUNDS.extend([
			"beast_hunter_background"
		]);
	};

	if (Const.DLC.Desert) {
		COMBAT_BACKGROUNDS.extend([
			"nomad_ranged_background"
		]);
	};

	if (Const.DLC.Paladins) {
		COMBAT_BACKGROUNDS.extend([
			"anatomist_background"
		]);
	};

	return COMBAT_BACKGROUNDS;
}

function generateBattleName() {
	local regionIndex = Math.rand(0, Const.Strings.TerrainRegionNames.len() - 1);
	while (Const.Strings.TerrainRegionNames[regionIndex].len() <= 0) {
		regionIndex = Math.rand(0, Const.Strings.TerrainRegionNames.len() - 1);
	}
	local regionList = Const.Strings.TerrainRegionNames[regionIndex]
	local regionName = removeFromBeginningOfText("The ", removeFromBeginningOfText("the ", regionList[Math.rand(0, regionList.len() - 1)]));

	local battleName = "The Battle of the " + regionName;

	World.Statistics.getFlags().set("TheMentorsBattleName", battleName);
}

function generateChampionName() {
	local championName = "";
	local championType = Math.rand(1, 4);

	if (championType == 1)
		championName = Const.World.Common.generateName(Const.Strings.BanditLeaderNames);
	else if (championType == 2)
		championName = Const.World.Common.generateName(Const.Strings.BarbarianNames) + " " + Const.Strings.BarbarianTitles[Math.rand(0, Const.Strings.BarbarianTitles.len() - 1)];
	else if (championType == 3)
		championName = Const.Strings.SouthernNames[Math.rand(0, Const.Strings.SouthernNames.len() - 1)] + " " + Const.Strings.NomadChampionTitles[Math.rand(0, Const.Strings.NomadChampionTitles.len() - 1)];
	else if (championType == 4)
		championName = Const.World.Common.generateName(Const.Strings.KnightNames) + " " + Const.Strings.FallenHeroTitles[Math.rand(0, Const.Strings.FallenHeroTitles.len() - 1)];

	World.Statistics.getFlags().set("TheMentorsChampionName", championName);
}

function getRandomMoodEffects(bro, hasInjury = false) {
	local extraMoodEffects = [];

	if (Math.rand(1, 100) <= 33) {
		if (bro.getBackground().getID() == "background.cultist") {
			if (Math.rand(1, 100) <= 50) {
				extraMoodEffects.extend([{
					positive = true,
					magnitude = 1.0,
					reason = "Was given a vision of greatness from Davkul"
				}]);
			} else {
				extraMoodEffects.extend([{
					positive = false,
					magnitude = 1.0,
					reason = "Had a terrifying vision from Davkul"
				}]);
			}
		} else if (bro.getBackground().getEthnicity() == 1) {
			if (Math.rand(1, 100) <= 50) {
				extraMoodEffects.extend([{
					positive = true,
					magnitude = 1.0,
					reason = "Was given a vision of greatness from the Gilder"
				}]);
			} else {
				extraMoodEffects.extend([{
					positive = false,
					magnitude = 1.0,
					reason = "Had a terrifying vision from the Gilder"
				}]);
			}
		} else {
			if (Math.rand(1, 100) <= 50) {
				extraMoodEffects.extend([{
					positive = true,
					magnitude = 1.0,
					reason = "Was given a vision of greatness from the Old Gods"
				}]);
			} else {
				extraMoodEffects.extend([{
					positive = false,
					magnitude = 1.0,
					reason = "Had a terrifying vision from the Old Gods"
				}]);
			}
		}
	}

	if (hasInjury) {
		extraMoodEffects.extend([{
				positive = true,
				magnitude = 0.5,
				reason = "Learned to live with his injuries"
			},
			{
				positive = false,
				magnitude = 1.0,
				reason = "Was forever changed by an injury"
			},
		]);
	}

	local numEffects = Math.rand(2, 3);
	for (local i = 0; i < numEffects && m.MoodEffects.len() > 0; i = ++i) {
		local useExtraEffect = extraMoodEffects.len() > 0 && Math.rand(1, 100) <= 33;
		local moodEffect = useExtraEffect ? extraMoodEffects.remove(Math.rand(0, extraMoodEffects.len() - 1)) : m.MoodEffects.remove(Math.rand(0, m.MoodEffects.len() - 1));

		if (!useExtraEffect) {
			local currentMoodState = bro.getMoodState();

			if (currentMoodState < Const.MoodState.Concerned) {
				while (!moodEffect.positive) {
					m.MoodEffects.push(moodEffect);
					moodEffect = m.MoodEffects.remove(Math.rand(0, m.MoodEffects.len() - 1));
				}
			}

			if (currentMoodState > Const.MoodState.InGoodSpirit) {
				while (moodEffect.positive) {
					m.MoodEffects.push(moodEffect);
					moodEffect = m.MoodEffects.remove(Math.rand(0, m.MoodEffects.len() - 1));
				}
			}
		}

		moodEffect.positive ? bro.improveMood(moodEffect.magnitude, moodEffect.reason) : bro.worsenMood(moodEffect.magnitude, moodEffect.reason);
	}
}

function getRelationsListFor(_relationsType, _positive) {
	if (_relationsType == 1) {
		if (_positive) {
			return [
				"Helped them fight off bandits",
				"Found missing villagers",
				"Killed the beasts slaughtering their livestock",
				"Protected caravans on their trade routes",
				"Returned an artifact to them",
				"Slew a witch terrorizing them",
				"Delivered cargo for the trade master",
				"Helped some kids who were stuck on a roof",
				"Impressed the locals with your showmanship",
				"Sold them a miracle cure",
				"Negotiated with the tax collector on their behalf",
				"Trained their militia"
			];
		} else {
			return [
				"Raided their granaries",
				"Killed some of their villagers",
				"Caused trouble in the tavern",
				"Raided their caravans",
				"Stole an artifact from them",
				"They think you\'re in league with witches",
				"One of your men put out a villager\'s eye",
				"A basket weaving contest went horribly wrong",
				"Annoyed some of the locals",
				"Tried to grift them with snake oil",
				"Exposed their militia as incompetent"
			];
		}
	}

	if (_relationsType == 2) {
		if (_positive) {
			return [
				"Helped bring them victory in " + World.Statistics.getFlags().get("TheMentorsBattleName"),
				"Ended the scourge of " + World.Statistics.getFlags().get("TheMentorsChampionName"),
				"Protected one of their lords from assassins on the road",
				"Slew marauding greenskins in their territory",
				"Protected one of their emissaries to the south",
				"Reunited a duke with his wayward son",
				"Saved their soldiers being overwhelmed by bandits"
			];
		} else {
			return [
				"One of your men bed a duke\'s wife",
				"There are rumors you raided their supply caravans",
				"Failed to protect one of their emissaries",
				"Embarrassed a noble in front of his peers",
				"Stopped a plot to assassinate a troublesome bastard",
				"Embarrassed their soldiers in training"
			];
		}
	}

	if (_relationsType == 3) {
		if (_positive) {
			return [
				"Impressed the vizier with your performance in the arena",
				"Protected merchants from snakes outside the city",
				"Slew nomads defying their rule",
				"Put down a slave insurrection",
				"Helped a vizier find the woman of his dreams",
				"Some of your men renounced the Old Gods"
			];
		} else {
			return [
				"Disappointed the vizier with your poor arena performance",
				"One of your men bedded a woman promised to a high-ranking official",
				"Your men injured a famous gladiatior",
				"Your men profaned the Gilder",
				"Freed a group of Indebted from manhunters"
			];
		}
	}
}

function getFoodItems(crowns) {
	local FOOD_ITEMS = [
		"bread_item",
		"cured_rations_item",
		"cured_venison_item",
		"dried_fish_item",
		"dried_fruits_item",
		"goat_cheese_item",
		"ground_grains_item",
		"mead_item",
		"pickled_mushrooms_item",
		"roots_and_berries_item",
		"smoked_ham_item",
		"wine_item"
	];

	if (Const.DLC.Desert) {
		FOOD_ITEMS.extend([
			"dates_item",
			"dried_lamb_item",
			"rice_item"
		]);
	}

	local foodItemsToAdd = [];

	while (crowns >= 50) {
		local foodItem = new("scripts/items/supplies/" + FOOD_ITEMS[Math.rand(0, FOOD_ITEMS.len() - 1)]);
		foodItem.randomizeAmount();
		foodItem.randomizeBestBefore();
		foodItemsToAdd.push(foodItem);
		crowns -= foodItem.getValue();
	}

	return foodItemsToAdd;
}

function onSpawnPlayer() {
	local randomVillage;

	for (local i = 0; i != World.EntityManager.getSettlements().len(); i = ++i) {
		randomVillage = World.EntityManager.getSettlements()[i];

		if (!randomVillage.isIsolatedFromRoads() && randomVillage.getSize() >= 2)
			break;
	}

	local randomVillageTile = randomVillage.getTile();
	local navSettings = World.getNavigator().createSettings();
	navSettings.ActionPointCosts = Const.World.TerrainTypeNavCost_Flat;

	do {
		local x = Math.rand(Math.max(2, randomVillageTile.SquareCoords.X - 4), Math.min(Const.World.Settings.SizeX - 2, randomVillageTile.SquareCoords.X + 4));
		local y = Math.rand(Math.max(2, randomVillageTile.SquareCoords.Y - 4), Math.min(Const.World.Settings.SizeY - 2, randomVillageTile.SquareCoords.Y + 4));

		if (!World.isValidTileSquare(x, y))
			continue;
		else {
			local tile = World.getTileSquare(x, y);

			if (tile.Type == Const.World.TerrainType.Ocean || tile.Type == Const.World.TerrainType.Shore || tile.IsOccupied)
				continue;
			else if (tile.getDistanceTo(randomVillageTile) <= 1)
				continue;
			else {
				local path = World.getNavigator().findPath(tile, randomVillageTile, navSettings, 0);

				if (!path.isEmpty()) {
					randomVillageTile = tile;
					break;
				}
			}
		}
	}
	while (1);

	local settlements = World.FactionManager.getFactionsOfType(Const.FactionType.Settlement);
	foreach(settlement in settlements) {
		local numModifiers = Math.rand(0, 2);
		local positiveVillageRelations = getRelationsListFor(1, true);
		local negativeVillageRelations = getRelationsListFor(1, false);

		for (local i = 0; i < numModifiers; i = ++i) {
			local isModifierPositive = Math.rand(1, 100) > 40;
			local modifierMagnitude = Math.rand(2, 10) * (isModifierPositive ? 1 : -1);
			local modifierReason = isModifierPositive ? positiveVillageRelations.remove(Math.rand(0, positiveVillageRelations.len() - 1)) : negativeVillageRelations.remove(Math.rand(0, negativeVillageRelations.len() - 1))
			settlement.addPlayerRelation(modifierMagnitude, modifierReason);
		}
	}

	local owningFaction = randomVillage.getOwner();
	local nobles = World.FactionManager.getFactionsOfType(Const.FactionType.NobleHouse);
	local hostileNoble = null;
	while (hostileNoble == null) {
		local hostileNobleIndex = Math.rand(0, nobles.len() - 1);
		if (owningFaction.getID() != nobles[hostileNobleIndex].getID()) {
			hostileNoble = nobles.remove(hostileNobleIndex);
			hostileNoble.setPlayerRelation(50.0);
			local severeRelationsReasons = [
				"You betrayed them in " + World.Statistics.getFlags().get("TheMentorsBattleName"),
				"You slew one of their lords in battle",
				"You helped a rival conquer one of their villages",
				"You kidnapped a noble family for ransom"
			];
			hostileNoble.addPlayerRelation(Math.rand(-45.0, -40.0), severeRelationsReasons[Math.rand(0, severeRelationsReasons.len() - 1)]);
		}
	}
	foreach(noble in nobles) {
		noble.setPlayerRelation(50.0);
		local numModifiers = Math.rand(1, 2);
		local positiveNobleRelations = getRelationsListFor(2, true);
		local negativeNobleRelations = getRelationsListFor(2, false);

		for (local i = 0; i < numModifiers; i = ++i) {
			local isModifierPositive = Math.rand(1, 100) > 30;
			local modifierMagnitude = Math.rand(8, 14) * (isModifierPositive ? 1 : -1);
			local modifierReason = isModifierPositive ? positiveNobleRelations.remove(Math.rand(0, positiveNobleRelations.len() - 1)) : negativeNobleRelations.remove(Math.rand(0, negativeNobleRelations.len() - 1))
			noble.addPlayerRelation(modifierMagnitude, modifierReason);
		}
	}

	local cityStates = World.FactionManager.getFactionsOfType(Const.FactionType.OrientalCityState);
	local unfriendlyCityState = null;
	while (unfriendlyCityState == null) {
		local unfriendlyCityStateIndex = Math.rand(0, cityStates.len() - 1);
		if (owningFaction.getID() != cityStates[unfriendlyCityStateIndex]) {
			unfriendlyCityState = cityStates.remove(unfriendlyCityStateIndex);
			unfriendlyCityState.setPlayerRelation(50.0);
			local severeRelationsReasons = [
				"You accidentally slighted the vizier in public",
				"You despoiled one of their holy sites",
				"You helped a vizier\'s harem escape into the desert"
			];
			unfriendlyCityState.addPlayerRelation(Math.rand(-35.0, -25.0), severeRelationsReasons[Math.rand(0, severeRelationsReasons.len() - 1)]);
		}
	}
	foreach(cityState in cityStates) {
		cityState.setPlayerRelation(50.0);
		local numModifiers = Math.rand(1, 2);
		local positiveSouthernRelations = getRelationsListFor(3, true);
		local negativeSouthernRelations = getRelationsListFor(3, false);

		for (local i = 0; i < numModifiers; i = ++i) {
			local isModifierPositive = Math.rand(1, 100) > 30;
			local modifierMagnitude = Math.rand(5, 10) * (isModifierPositive ? 1 : -1);
			local modifierReason = isModifierPositive ? positiveSouthernRelations.remove(Math.rand(0, positiveSouthernRelations.len() - 1)) : negativeSouthernRelations.remove(Math.rand(0, negativeSouthernRelations.len() - 1))
			cityState.addPlayerRelation(modifierMagnitude, modifierReason);
		}
	}

	World.State.m.Player = World.spawnEntity("scripts/entity/world/player_party", randomVillageTile.Coords.X, randomVillageTile.Coords.Y);
	World.getCamera().setPos(World.State.m.Player.getPos());
	Time.scheduleEvent(TimeUnit.Real, 1000, function(_tag) {
		Music.setTrackList(Const.Music.IntroTracks, Const.Music.CrossFadeTime);
		World.Events.fire("event.the_mentors_scenario_intro");
	}, null);
}

function onInit() {
	if (!(World.Statistics.getFlags().get("TheMentorsEventsAdded"))) {
		local mentorEvents = IO.enumerateFiles("scripts/events/the_mentors_events");
		foreach(i, event in mentorEvents) {
			local instantiatedEvent = new(event);
			World.Events.m.Events.push(instantiatedEvent);
		};
	}
	World.Statistics.getFlags().set("TheMentorsEventsAdded", true);
}
});