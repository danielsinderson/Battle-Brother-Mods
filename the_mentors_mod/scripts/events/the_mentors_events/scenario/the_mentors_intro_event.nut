the_mentors_intro_event <- inherit("scripts/events/event", {
	m = {},
	function create()
	{
		local introText1 = "[img]gfx/ui/events/event_74.png[/img]The morning mist still clings to the ground when you find %mentor% already awake, barking corrections at %recruit% over the clumsy angle of a raised shield.%SPEECH_ON%No, no - like this. You drop that arm in a real fight and some raider takes it off at the elbow. I've buried better men than you for less.%SPEECH_OFF%The recruit adjusts, sullen but listening, and tries again. You watch for a while without a word. Two grey-bearded swords and two green ones barely old enough to shave - it is not much of a company, not yet. But every legend in the ledgers started as raw meat and someone stubborn enough to teach it. You mean to see the %companyname% written into those ledgers, one lesson at a time.";
		local introText2 = "[img]gfx/ui/events/event_23.png[/img]The fire has burned low, and %mentor% is deep into a story the recruits have clearly not heard before.%SPEECH_ON%...and by the time the line broke at %battlename%, there were maybe a dozen of us still standing. You don't forget a day like that. You carry it. And if you're lucky, you pass on what it taught you before it's your turn to fall.%SPEECH_OFF%%recruit% listens with wide eyes, hanging on every word. You lean back against a wagon wheel and let the old soldier talk. Skill you can drill into a man over weeks. But this - the knowing, the weight of it - that only comes from those who have already paid for it. The %companyname% has two men who have paid, and two who are ready to learn. That is a foundation worth building on.";
		local introText3 = "[img]gfx/ui/events/event_31.png[/img]%recruit% comes to you at dusk, jaw set, trying very hard to look like a soldier and not a frightened youth.%SPEECH_ON%They say I'm not ready. That I'll get someone killed. Maybe they're right. But I didn't sign on to stay a nobody in a nowhere village my whole life.%SPEECH_OFF%You study the recruit for a long moment. There is fear there, yes - but underneath it, that rare hunger the veterans keep muttering about, the kind that can be forged into something dangerous. You call %mentor% over and tell him plainly: this one is his to shape. The old fighter grunts, looks the youth up and down, and almost smiles. The %companyname% is small, and poor, and unknown. But it will not stay that way. Not with the right hands doing the teaching.";

		m.ID = "event.the_mentors_scenario_intro";
		m.IsSpecial = true;
		m.Screens.push({
			ID = "A",
			Text = "{ " + introText1 + " | " + introText2 + " | " + introText3 + " }",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Let the teaching begin.",
					function getResult( _event ) { return 0; }
				}
			],
			function start( _event )
			{
				Banner = "ui/banners/" + World.Assets.getBanner() + "s.png";
			}

		});
	}

	function onUpdateScore()
	{
		return;
	}

	function onPrepare()
	{
		m.Title = "The Mentors";
	}

	function onPrepareVariables( _vars )
	{
		local brothers = World.getPlayerRoster().getAll();

		// Roster order set by the scenario: [ mentor, mentor, student, student ].
		local mentor = brothers[Math.rand(0, 1)];
		local student = brothers[Math.rand(2, 3)];

		_vars.push([ "mentor", mentor.getName() ]);
		_vars.push([ "recruit", student.getName() ]);
		_vars.push([ "battlename", World.Statistics.getFlags().get("TheMentorsBattleName") ]);
	}

	function onClear()
	{
	}

});
