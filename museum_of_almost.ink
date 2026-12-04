// 差一点博物馆 中文版（由文案表生成）
LIST galleries = trains, unsaid, names, pets, weather, letters, meetings, heroism
LIST exhibits = e_t1, e_t2, e_t3, e_u1, e_u2, e_n1, e_n2, e_n3, e_p1, e_p2, e_p3, e_w1, e_w2, e_w3, e_l1, e_l2, e_l3, e_m1, e_m2, e_m3, e_h1, e_h3
VAR unvisited = ()
VAR seen = ()
VAR shown = 0
VAR rejected = 0
VAR rooms = 0
VAR ticket = 0
VAR wing = ""
VAR ts = 0
VAR ts_e_t1 = 0
VAR ts_e_t2 = 0
VAR ts_e_t3 = 0
VAR ts_e_u1 = 0
VAR ts_e_u2 = 0
VAR ts_e_n1 = 0
VAR ts_e_n2 = 0
VAR ts_e_n3 = 0
VAR ts_e_p1 = 0
VAR ts_e_p2 = 0
VAR ts_e_p3 = 0
VAR ts_e_w1 = 0
VAR ts_e_w2 = 0
VAR ts_e_w3 = 0
VAR ts_e_l1 = 0
VAR ts_e_l2 = 0
VAR ts_e_l3 = 0
VAR ts_e_m1 = 0
VAR ts_e_m2 = 0
VAR ts_e_m3 = 0
VAR ts_e_h1 = 0
VAR ts_e_h3 = 0
-> entrance

=== entrance ===
# CLEAR
# scene: facade
# image: facade
The Museum of Almost # title
Open at night. The collection is different every visit. # subtitle
+ [Buy a ticket]
- 
~ unvisited = LIST_ALL(galleries)
~ ticket = RANDOM(1000, 9999)
~ ts = RANDOM(0, 9999)
# CLEAR
# scene: lobby
# image: ticket
Ticket No. {ticket}. Admission: one evening. # ticket
# image: lumen
A small moth in a neat gray vest lands on the ticket counter. # aside
“Good evening. I’m Lumen, the night docent.” # lumen
“This museum collects the things in your life that almost happened.” # lumen
“Not the big decisions. Not which school, who to be with, which city to move to. Those aren’t ours.” # lumen
“We collect the small forks: the train you almost caught, the words you almost said, the sunset you almost looked up for.” # lumen
“So small you’ve probably forgotten them.” # lumen
“If something looks wrong, rub your eyes.” # lumen
“It will look different.” # lumen
- (lobby_opts)
* [Ask where the swapped-out exhibits go]
    “Back to storage. Storage is very big. Most of this building is storage.” # lumen
    -> lobby_opts
* [Ask why a moth works here]
    “The lights.” # lumen
    Lumen stares at the nearest exhibit light a little too long. # aside
    “Also, the hours suit me.” # lumen
    -> lobby_opts
+ [Follow Lumen inside]
- -> visit_gallery(LIST_RANDOM(unvisited ^ (unsaid, pets, letters, meetings, heroism))) -> visit_gallery(LIST_RANDOM(unvisited ^ (trains, names, weather))) -> rotunda

=== rotunda ===
# CLEAR
# scene: rotunda
The Rotunda # heading
A round, echoing hall. In the middle, on a velvet cushion, lies a coin. # aside
“The museum has two wings, and a coin has two sides. You see what I mean?” # lumen
+ [Toss the coin]
- 
~ temp side = RANDOM(0, 1)
{ side == 0:
    ~ wing = "east"
    # coin: heads
    Heads. # coinresult
    “The East Wing, then. Other people. Everyone you almost met, almost told, almost helped.” # lumen
- else:
    ~ wing = "west"
    # coin: tails
    Tails. # coinresult
    “The West Wing, then. Just you. The trains, the names, the weather.” # lumen
}
+ [Go {wing == "east":east|west}]
- 
{ wing == "east":
    ~ unvisited = unvisited ^ (unsaid, pets, letters, meetings, heroism)
- else:
    ~ unvisited = unvisited ^ (trains, names, weather)
}
-> visit_some(3) -> newest_acquisition

=== visit_some(n) ===
{ n > 0 && LIST_COUNT(unvisited) > 0:
    -> visit_gallery(LIST_RANDOM(unvisited)) -> visit_some(n - 1) ->
}
->->

=== visit_gallery(g) ===
~ unvisited -= g
~ rooms++
# CLEAR
# scene: {g}
Gallery {rooms}: {gallery_name(g)} # heading
“{gallery_intro(g)}” # lumen
-> exhibit(g) ->
{lumen_between()} # aside
-> exhibit(g) ->
+ [{~Keep walking|Leave this gallery|Follow the moth|Go through the next door}]
- ->->

=== exhibit(g) ===
~ temp p = RANDOM(35, 65)
~ temp e = LIST_RANDOM(exhibit_set(g) - seen)
~ seen += e
~ shown++
- (show)
~ set_ts(e)
Exhibit {shown}: {title(e)} # extitle
{object(e)} # object
{label(e)} # label
{p}% # stamp
{instead(e)} # instead
+ [↻Rub your eyes]
    ~ rejected++
    ~ p = RANDOM(35, 65)
    # reroll
    -> show
+ [{~Walk forward|Turn left|Turn right|Go upstairs|Go downstairs|Follow the light|Follow Lumen}]
- ->->

=== newest_acquisition ===
# CLEAR
# scene: newest
Newest Acquisition # heading
“One more. It arrived tonight. I accepted it before you even came in.” # lumen
~ temp p = RANDOM(35, 65)
Exhibit {shown + 1}: This Visit # extitle
A ticket, No. {ticket} # object
Tonight, you almost didn’t come in. You hesitated at the door of this page for {RANDOM(2, 9)} seconds, thinking about {~dinner|something else you should be doing|nothing at all}. # label
{p}% # stamp
Instead, you came in. You saw {shown} almosts. You rubbed your eyes {rejected} times. # instead
+ [Go to the gift shop]
- -> gift_shop

=== gift_shop ===
# CLEAR
# scene: shop
The Gift Shop # heading
There is only one thing for sale here: a postcard printed tonight, showing tonight’s collection. # aside
Greetings from the Museum of Almost # postcard-head
-> postcard_titles(seen) ->
Ticket No. {ticket} · {shown} exhibits · eyes rubbed {rejected} times # postcard-foot
“Tomorrow the Engine turns again, and other almosts will hang on the walls.” # lumen
“Come back. Or almost come back. Either way, we’ll keep it.” # lumen
Lumen flies up toward the lights, and the galleries go dark one by one. # aside
The museum is closed # end
-> END

=== postcard_titles(l) ===
{ LIST_COUNT(l) > 0:
    {title(LIST_MIN(l))} # postcard-item
    -> postcard_titles(l - LIST_MIN(l))
}
->->

=== function exhibit_set(g) ===
{ g:
- trains: ~ return (e_t1, e_t2, e_t3)
- unsaid: ~ return (e_u1, e_u2)
- names: ~ return (e_n1, e_n2, e_n3)
- pets: ~ return (e_p1, e_p2, e_p3)
- weather: ~ return (e_w1, e_w2, e_w3)
- letters: ~ return (e_l1, e_l2, e_l3)
- meetings: ~ return (e_m1, e_m2, e_m3)
- heroism: ~ return (e_h1, e_h3)
}

=== function wd() ===
~ return "{~Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday}"

=== function mon() ===
~ return "{~January|March|April|June|August|September|October|November}"

=== function hour() ===
~ return "{~11:48 at night|12:10 past midnight|12:45 in the morning|9:56 on a rainy evening}"

=== function lumen_between() ===
~ return "{~Lumen drifts toward an exhibit light.|Downstairs, the Probability Engine hums and clicks.|A guard yawns by the door.|Lumen straightens a label by half a millimeter.|You hear someone tossing a coin in the basement.|The floor creaks in the spot where it always creaks.|For a moment you could swear Lumen is singing.}"

=== function gallery_name(g) ===
{ g:
- trains: Missed Trains
- unsaid: Things Left Unsaid
- names: Almost Names
- pets: The Animal Gallery
- weather: The Weather Room
- letters: The Dead Letter Room
- meetings: The Archive of Near Meetings
- heroism: The Gallery of Tiny Heroics
}

=== function gallery_intro(g) ===
{ g:
- trains: Mind the gap. Most things in here left without you.
- unsaid: Quietly, please. Everything in this gallery was almost said out loud.
- names: Things in here are sensitive about names. Try not to get any wrong.
- pets: Some of them bite.
- weather: A little damp. In here it is always about to rain.
- letters: Every envelope in this room has a stamp. Not one was ever sent.
- meetings: Everyone in this archive was once only a few steps away from you.
- heroism: There are no statues here. These heroics were too small to cast in bronze.
}

=== function set_ts(e) ===
{ e:
- e_t1: ~ ts_e_t1 = RANDOM(0, 9999)
- e_t2: ~ ts_e_t2 = RANDOM(0, 9999)
- e_t3: ~ ts_e_t3 = RANDOM(0, 9999)
- e_u1: ~ ts_e_u1 = RANDOM(0, 9999)
- e_u2: ~ ts_e_u2 = RANDOM(0, 9999)
- e_n1: ~ ts_e_n1 = RANDOM(0, 9999)
- e_n2: ~ ts_e_n2 = RANDOM(0, 9999)
- e_n3: ~ ts_e_n3 = RANDOM(0, 9999)
- e_p1: ~ ts_e_p1 = RANDOM(0, 9999)
- e_p2: ~ ts_e_p2 = RANDOM(0, 9999)
- e_p3: ~ ts_e_p3 = RANDOM(0, 9999)
- e_w1: ~ ts_e_w1 = RANDOM(0, 9999)
- e_w2: ~ ts_e_w2 = RANDOM(0, 9999)
- e_w3: ~ ts_e_w3 = RANDOM(0, 9999)
- e_l1: ~ ts_e_l1 = RANDOM(0, 9999)
- e_l2: ~ ts_e_l2 = RANDOM(0, 9999)
- e_l3: ~ ts_e_l3 = RANDOM(0, 9999)
- e_m1: ~ ts_e_m1 = RANDOM(0, 9999)
- e_m2: ~ ts_e_m2 = RANDOM(0, 9999)
- e_m3: ~ ts_e_m3 = RANDOM(0, 9999)
- e_h1: ~ ts_e_h1 = RANDOM(0, 9999)
- e_h3: ~ ts_e_h3 = RANDOM(0, 9999)
}

=== function title(e) ===
{ e:
- e_t1: The 7:42
- e_t2: The Way Home
- e_t3: The Last Bus
- e_u1: The Compliment
- e_u2: The Words
- e_n1: Your Other Name
- e_n2: The Band
- e_n3: The Thing with No Name
- e_p1: The Proud One
- e_p2: The Goldfish
- e_p3: The Neighbor’s Dog
- e_w1: The Umbrella
- e_w2: The Storm
- e_w3: The Sunset
- e_l1: The Postcard
- e_l2: The Reply
- e_l3: The Thank-You Card
- e_m1: The Bookshop
- e_m2: The Elevator
- e_m3: The Party
- e_h1: The Dropped Glove
- e_h3: The Uninvited Guest
}

=== function object(e) ===
{ e:
- e_t1: An unpunched ticket
- e_t2: A disposable sleep mask
- e_t3: A coin purse with exact change
- e_u1: A sentence folded in half
- e_u2: A jar of slightly awkward air
- e_n1: A blank hospital bracelet
- e_n2: A poster for a show that never happened
- e_n3: An unopened can of paint
- e_p1: A collar with no name tag
- e_p2: A torn fair ticket
- e_p3: A flattened tennis ball
- e_w1: A completely dry umbrella
- e_w2: A jar of rainwater
- e_w3: A camera with its lens cap on
- e_l1: A stamped postcard that was never sent
- e_l2: A message typed and deleted
- e_l3: A card with one word on it
- e_m1: A book with two bookmarks
- e_m2: An elevator button still lit
- e_m3: An invitation never answered
- e_h1: A single glove
- e_h3: A cup and a postcard
}

=== function label(e) ===
{ e:
- e_t1: On a {wd()} in {mon()}, you almost caught the 7:42. You were late by {~one shoelace|one coffee|one long goodbye}. If you had made it, you would have sat across from someone reading {~your favorite book|a map held upside down|a letter they kept refolding}.
- e_t2: You slept so well you almost missed your stop. The train would have taken you to {~the sea|three cities past your station|a place you never went back to}, and you would have had to explain yourself to the station staff.
- e_t3: At {hour()}, you almost ran for the last bus. {~It was packed with people even more tired than you, and you would have stood the whole way|You suddenly wanted to be a plastic bag caught on the rearview mirror. Okay, not a good idea}.
- e_u1: On a {wd()}, you almost told a {~classmate|stranger|neighbor} that their {~coat|nails|new tattoo} looked great. The words were right behind your teeth.
- e_u2: You almost said {~sorry|I like you} first. You had practiced it {~in the shower|on the way over|three times in the mirror}.
- e_n1: You were almost named {~Margaret|Theo|June|Felix|Rosalind|August}. It was {~decided by a coin toss|your grandmother’s idea|the name of a song your parents loved}. For a few hours, you were going to be that person.
- e_n2: You and a friend almost started a band called {~The Wednesday Problem|Soft Weather|When We Were Small|Elbow Room}. You had a logo, and you rehearsed {~Creep|the Bocchi the Rock theme|Fuwa Fuwa Time|Wonderwall}. In the end the {~guitarist|bassist|keyboardist|singer} wrote a song called “I Wait for You to Pass by the {~Street Corner|Window|Bakery|Library} in {~July|August|October}.” So corny.
- e_n3: You almost named your {~bike|potted plant|Wi-Fi|first car} {~Second Chance|Persephone|Big Steve|Little Comet}.
- e_p1: On a {wd()} at the animal shelter, a {~tuxedo cat|gray cat|tabby cat} almost {~adopted|bit|chose} you. It walked toward your hand, stopped, and reconsidered.
- e_p2: At a summer fair, you almost won a goldfish. The ring hit the bottle, spun twice, and {~fell off|rolled away to the left|caught on the barrier}. If you had won, the goldfish would have stayed with you for {~two weeks|a year}.
- e_p3: You almost asked your neighbor, while they were walking their dog, what the dog’s name was. You rarely saw the neighbor, but you saw the dog every morning for {~two years|a whole winter|six hundred days}.
- e_w1: On a {wd()} in {mon()}, you almost brought an umbrella. The forecast said a thirty percent chance of rain.
- e_w2: One June, the rain almost got heavy enough to close school. You could have stayed home {~watching cartoons|doing homework|playing with the cat}, {~lazy|cozy|listening to the rain}.
- e_w3: You almost looked up at exactly the moment the whole sky turned {~apricot|the color of a bruise|tongue pink}.
- e_l1: You almost sent a postcard from {~Lisbon|a gas station in Ohio|the seaside|an airport}. You wrote “wish you were here,” and you meant it.
- e_l2: At {hour()}, you almost reached out to someone you hadn’t talked to in {~four years|half a year|a week}. You typed {~eleven|thirty-one|two hundred} words.
- e_l3: You almost sent a thank-you card to a former {~teacher|elder|kind friend|coworker}. You stopped after “Dear.”
- e_m1: On a {wd()} in {mon()}, you and a stranger almost reached for the same {~book of poems|cookbook|guide to somewhere cold|photo book|art book} at the same moment. You didn’t speak (it was a library, after all), but you were both delighted to meet someone who shared your small, strange taste.
- e_m2: You almost held the elevator for {~an old man|a boy|a woman|an old lady} walking toward it. The doors were already closing. Your hand was already up.
- e_m3: You almost went to a party where you would have met {~your future best friend|someone who would change your mind about something|someone who knows your cousin}. You would have made a friend, and gotten so drunk you messed up the next day’s {~interview|homework}.
- e_h1: You almost ran after a stranger to give back the glove they dropped. You held it up and called “Excuse me!” at {~the wrong person|a passing bus}.
- e_h3: You almost carried a {~spider|cockroach|gecko|bee} outside instead of {~leaving the room|calling for help|pretending you hadn’t seen it}.
}

=== function instead(e) ===
{ e:
- e_t1: Instead, you waited eleven minutes on a cold bench and noticed for the first time that the station clock {~runs two minutes fast|is a little ahead of everyone|keeps its own schedule}.
- e_t2: Instead, you fell asleep against the window and woke up just as the train pulled into your stop. A close call. When your parents picked you up and heard about it, they {~nagged you about it for ages|were happy for you|told you about the times they missed their stop when they were young}.
- e_t3: Instead, you walked home. It took forty minutes. You still remember {~the smell of someone’s laundry hanging out to dry|piano music drifting from an open window|the moon fallen into a puddle}.
- e_u1: Instead, you missed the right moment, and your spoken English wasn’t good enough yet to put together a sentence that was {~playful enough|exactly what you felt|simple enough to say out loud}. That’s okay. Moments like this will come again.
- e_u2: Instead, they said it first. You both laughed about how long it took. {~But you don’t talk anymore|Sometimes you still remember it together|But you have both forgotten it by now}.
- e_n1: Instead, you got the name you have now. Do you like it?
- e_n2: Instead, soon after the idea, one of you moved back home, one {~joined a big company|joined a startup|started a business}, one {~went abroad|went to grad school}, and only the {~guitarist|bassist|keyboardist|singer} still makes music.
- e_n3: Instead, it never got a name, and {~you are about to replace it|you have taken good care of it all along}.
- e_p1: Instead, it chose a tall man in a yellow raincoat. {~They get along well|The man gets bitten all the time|They grew old together}.
- e_p2: Instead, you won nothing and bought a lemonade. {~It upset your stomach all the way home|It was a kid’s money-losing stand|It was so sour your teeth nearly fell out}.
- e_p3: Instead, you gave it a name of your own. You never knew that it was {~nothing like|exactly the same as} its real name.
- e_w1: Instead, you got caught in the rain and ran laughing under an awning, next to {~two strangers|a soaking wet dog|a man selling oranges}.
- e_w2: Instead, you went to school {~soaked to the bone|with shoes full of water|with a wet backpack}, and the whole class stared out the window all day, {~as if the world were ending|praying the rain would stop by the last bell|mourning for the classes that had gym today}.
- e_w3: Instead, you were looking at your phone. {~Your partner was sad you didn’t see that beauty together.|A notification popped up for the movie you’d been looking for forever. You were thrilled.|There’s a sunset every day, isn’t there?}
- e_l1: Instead, it lies in a drawer, no longer new. Would they want to know you thought of them?
- e_l2: Instead, you deleted them one by one. {~Maybe their life is better without you|Maybe your life is better without them|Maybe if you had sent it, you would have found out you were blocked}.
- e_l3: Instead, you became a little like them. That is a thank-you card too. It just arrives slowly.
- e_m1: Instead, you took it one second before they got there. They found another copy on the {~floor above|floor below|same floor}.
- e_m2: Instead, the doors closed. Through the gap you saw their face for half a second: a little {~tired|relieved}. But you got home {~33|41|59|28} seconds earlier than usual.
- e_m3: Instead, you stayed home and {~watched a movie|cleaned out the fridge|called your mom}. It turns out some people find you later, through another door.
- e_h1: Instead, you left the glove on a fence post, {~index finger|middle finger|ring finger} pointing up, while passersby kept staring. The next day it was gone.
- e_h3: Instead, it {~decided to go out for a walk on its own|seemed to vanish somewhere in the house}, and you were glad the two of you never met again.
}
