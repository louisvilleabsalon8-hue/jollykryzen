-- DETERMINATION + Mirc 5K  
-- iPad Adaptive Pack Selector V1  
-- Pick ONE pack from the on-screen menu.  
-- Uses the same gradual 8-per-0.10s batching approach that fixed Mahiru Arena.  
  
local env = (getgenv and getgenv()) or _G  
local MASTER_KEY = "__IPAD_ADAPTIVE_PACK_SELECTOR_V1"  
  
-- Clean up an older selector/menu if rerun.  
if env[MASTER_KEY] and env[MASTER_KEY].cleanup then  
    pcall(env[MASTER_KEY].cleanup)  
end  
  
local master = {connections = {}}  
env[MASTER_KEY] = master  
  
local Packs = {}  
  
Packs["DETERMINATION"] = {  
    {ids={12187323909, 12187320363, 12187354260, 12187342816, 12187280273, 12187303601, 12187262242, 12187288714, 12187341500, 12187271237, 12187341020}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/deltarune.ttf", name="deltarune font"},  
    {ids={6384899588}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/AUDIO_APPEARANCE.wav", name="replace intro with appearance.wav"},  
    {ids={8483887957}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_weaponpull.wav", name="replace sparkle pop with weaponpull"},  
    {ids={16537337310, 16537449730}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_break1.wav", name="all heads with ding"},  
    {ids={7658055825}, mode="id", with_id=6372755229, name="arena change to basalt"},  
    {ids={17016581922}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/break2.ogg", name="elim to break2"},  
    {ids={16810321565}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_closet_impact.ogg", name="change lose to deltarune"},  
    {ids={16770456156}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/mus_sfx_a_lithit.wav", name="replace d jump with deltarune sndswallow"},  
    {ids={177266782}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_select.wav", name="replace click ui with select deltarune"},  
    {ids={16492958314}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_scytheburst.wav", name="replace dash with deltadash"},  
    {ids={16802957270}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/heartbroken.png", name="change elim icon to undertale"},  
    {ids={103035811146294}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_b.wav", name="change map init sound to deltarune"},  
    {ids={81461991645938}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/lvl.png", name="change lvl icon"},  
    {ids={16810041280}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/mus_sfx_abreak.wav", name="change win to undertale"},  
    {ids={16530229695, 16530229541, 16530229616}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/mus_sfx_gigapunch.wav", name="kill to undertale"},  
    {ids={17138490999}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/heal.ogg", name="heal sfx"},  
    {ids={13854780042}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/heartleft.png", name="replace the N with heartleft"},  
    {ids={13854780213}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/heartright.png", name="replace the nosniy logo g with heartright"},  
    {ids={17803962335}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/undlogo.png", name="undertale the logo"},  
    {ids={18525513345}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_dimbox.wav", name="matchmaking to undertale"},  
    {ids={13110130082}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_credit_s.wav", name="hitmarker change"},  
    {ids={17153811469}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_breakc.wav", name="quick melee fail to snd"},  
    {ids={13188153054, 13188242420, 13220167472, 13220167337}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/lvl.png", name="change hud"},  
    {ids={17826470563}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Finale.ogg", name="countdown to finale"},  
    {ids={17026600996}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_heavydamage.wav", name="matchpoint"},  
    {ids={17467242617}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/sdfinal.ogg", name="sudden death"},  
    {ids={18221725850, 18239670056, 18221725850, 18221726246}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/snd_dumbvictory.wav", name="change win to dumbvictory"},  
    {ids={17697682466, 17733314783}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Hotel.mp3", name="change music"},  
    {ids={133917828562858, 121503061771505}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/58a20c59c8dd3432c6fa8221.png", name="flowey"},  
    {ids={133793956251748}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Archnemisis_heart_1.png", name="arch to x+"},  
    {ids={116941545385923}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Nemisis_heart_1.png", name="nem to x standard"},  
    {ids={106623367501544, 131795064007344, 73543520622815}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/f.png", name="bronze 3"},  
    {ids={80716950169934}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Silver_1_heart.png", name="silver 1 to d-"},  
    {ids={136100661820261}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/silver_2_heart.png", name="silver 2 to d"},  
    {ids={107898816876115}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/silver_3_heart.png", name="silver 3 to d+"},  
    {ids={134520747948636}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Gold_1_heart.png", name="gold 1 to c-"},  
    {ids={114166096331502}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Gold_2_heart.png", name="gold 2 to c"},  
    {ids={90039594400813}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Gold_3_heart.png", name="gold 3 to c+"},  
    {ids={133903971285645}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Plat_1_heart.png", name="plat 1 to b-"},  
    {ids={82834564754747}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Plat_2_heart.png", name="plat 2 to b"},  
    {ids={73345783863790}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Plat_3_heart.png", name="plat 3 to b+"},  
    {ids={113997689031026}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Diam_1_heart.png", name="diam 1 to a-"},  
    {ids={88059506918419}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Diam_2_heart.png", name="diam2 to A rank"},  
    {ids={112183171942172}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Diam_3_heart.png", name="diam 3 to a+"},  
    {ids={104871954739030}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Onyx_1_heart.png", name="o1 to s"},  
    {ids={109012386782238}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Onyx_2_heart.png", name="o2 to ss"},  
    {ids={127982903682334}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/Onyx_3_heart.png", name="o3 to u"},  
    {ids={106623367501544}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/bronze_1_heart_fixed_2_times.png", name="bronze 1 to heart"},  
    {ids={131795064007344}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/bronze_2_heart.png", name="b2 to heart"},  
    {ids={17175092502, 17094014569}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/streak.png", name="streak icon replacement"},  
    {ids={111599878354131}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/unranked_heart.png", name="unraked to heart"},  
    {ids={12187323909, 12187320363, 12187354260, 12187342816, 12187280273, 12187303601, 12187262242, 12187288714, 12187341500, 12187271237, 12187341020}, mode="cdn", url="https://raw.githubusercontent.com/prism658/undertale-txtpack/main/PixelOperator-Bold.ttf", name="deltarune font"},  
}  
  
    -- EDGE OF OBLIVION TEXTURES ONLY
    {ids={102279010908682}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/102279010908682_e010cb3a4f.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 102279010908682"},
    {ids={104310821229333}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/104310821229333_2ae8d3cf8c.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 104310821229333"},
    {ids={10641388938}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/10641388938_9147af4fb4.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 10641388938"},
    {ids={106578689045403}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/106578689045403_81c01e9987.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 106578689045403"},
    {ids={107980508139628}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/107980508139628_c7e898ad7b.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 107980508139628"},
    {ids={108034204128253}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/108034204128253_71224db262.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 108034204128253"},
    {ids={108807333479694}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/108807333479694_853c787267.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 108807333479694"},
    {ids={109677647627407}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/109677647627407_d254b2b579.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 109677647627407"},
    {ids={110605600098781}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/110605600098781_a3209c1903.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 110605600098781"},
    {ids={112197434580620}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/112197434580620_00df1b6057.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 112197434580620"},
    {ids={113247085656021}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/113247085656021_3559123583.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 113247085656021"},
    {ids={113396931816106}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/113396931816106_8a507063c6.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 113396931816106"},
    {ids={11454212680}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/11454212680_e7e2a30924.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 11454212680"},
    {ids={11454586164}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/11454586164_c0f9f7c62d.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 11454586164"},
    {ids={114755919822884}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/114755919822884_b3fcaf6bbe.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 114755919822884"},
    {ids={11477609299}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/11477609299_7428b1ad2d.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 11477609299"},
    {ids={11481072697}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/11481072697_dc2e94c0d6.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 11481072697"},
    {ids={115231206205800}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/115231206205800_b8fb4c04c7.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 115231206205800"},
    {ids={117597764017756}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/117597764017756_a136e78e43.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 117597764017756"},
    {ids={120788594624135}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/120788594624135_fcdd5cf8d7.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 120788594624135"},
    {ids={120842251128577}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/120842251128577_17bad9c4af.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 120842251128577"},
    {ids={124108598752765}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/124108598752765_b64c18c6cc.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 124108598752765"},
    {ids={127546530399199}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/127546530399199_2b132720b2.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 127546530399199"},
    {ids={128468444272062}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/128468444272062_c4ed7a8c2a.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 128468444272062"},
    {ids={129710620028028}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/129710620028028_840d5ad410.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 129710620028028"},
    {ids={132616246574913}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/132616246574913_96424fd659.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 132616246574913"},
    {ids={132722140180738}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/132722140180738_f06013d224.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 132722140180738"},
    {ids={134203428582715}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/134203428582715_9742b6ca2b.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 134203428582715"},
    {ids={13693185317}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/13693185317_8b32ea4244.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 13693185317"},
    {ids={13693269366}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/13693269366_766dcb0d0f.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 13693269366"},
    {ids={138722201148855}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/138722201148855_f3d3bc27f9.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 138722201148855"},
    {ids={140235444100501}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/140235444100501_516c4214a3.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 140235444100501"},
    {ids={14108672569}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/14108672569_693e4a877c.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 14108672569"},
    {ids={14108675388}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/14108675388_cc47e35017.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 14108675388"},
    {ids={14264260156}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/14264260156_b6d8ddd691.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 14264260156"},
    {ids={17589931499}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/17589931499_91f57ca2bb.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 17589931499"},
    {ids={18954512582}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/18954512582_8118f78cf8.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 18954512582"},
    {ids={71391425661565}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/71391425661565_2f7aab055e.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 71391425661565"},
    {ids={71698666337882}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/71698666337882_95e30f65e5.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 71698666337882"},
    {ids={72296286032554}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/72296286032554_b1cfffbc30.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 72296286032554"},
    {ids={73079405104538}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/73079405104538_76898c1710.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 73079405104538"},
    {ids={7546645012}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7546645012_81db41bd59.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7546645012"},
    {ids={7546645118}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7546645118_279cf4f772.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7546645118"},
    {ids={7546650097}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7546650097_0b1e5fcba4.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7546650097"},
    {ids={7546653951}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7546653951_65eac9f887.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7546653951"},
    {ids={7546654144}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7546654144_176d03ad21.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7546654144"},
    {ids={7547162198}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547162198_6e27dca9d6.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547162198"},
    {ids={7547169285}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547169285_0417c4c7ad.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547169285"},
    {ids={7547177270}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547177270_4948dc28e5.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547177270"},
    {ids={7547288171}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547288171_39701b4bf9.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547288171"},
    {ids={7547295153}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547295153_aefc7355be.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547295153"},
    {ids={7547298114}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547298114_7e115fc68c.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547298114"},
    {ids={7547298323}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547298323_de552b915a.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547298323"},
    {ids={7547298786}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547298786_78e1ddf0f3.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547298786"},
    {ids={7547303225}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547303225_4617eabcf0.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547303225"},
    {ids={7547304948}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547304948_1ae0b8715b.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547304948"},
    {ids={7547332968}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/7547332968_8c77192805.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 7547332968"},
    {ids={76321699672420}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/76321699672420_43a797e41a.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 76321699672420"},
    {ids={77699818743725}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/77699818743725_f25dced396.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 77699818743725"},
    {ids={82200204142602}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/82200204142602_fbd9a5f6c9.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 82200204142602"},
    {ids={83664439515591}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/83664439515591_e865820381.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 83664439515591"},
    {ids={85924344770136}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/85924344770136_0656020aaa.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 85924344770136"},
    {ids={88626939318613}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/88626939318613_0b9a6223bf.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 88626939318613"},
    {ids={91266217597471}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/91266217597471_8b77aab503.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 91266217597471"},
    {ids={92641270726850}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/92641270726850_23709b8c66.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 92641270726850"},
    {ids={93514117228809}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/93514117228809_3bee131710.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 93514117228809"},
    {ids={9439044431}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/9439044431_40347f14ab.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 9439044431"},
    {ids={97093313149367}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/97093313149367_836c0db150.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 97093313149367"},
    {ids={9873288083}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/9873288083_f55ae37496.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 9873288083"},
    {ids={9873319819}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/9873319819_9c817aa97b.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 9873319819"},
    {ids={9873322398}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_bins/9873322398_a2885370a9.bin", name="Edge of Oblivion - NUAR TexturePack LOCAL 9873322398"},
    {ids={10127374344}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_10127374344_slot0_color_10117876656_53e4ceeab7.png", name="Edge of Oblivion - NUAR TexturePack Color 10127374344"},
    {ids={101918138210782}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_101918138210782_slot0_color_112824752611348_896fe40b25.png", name="Edge of Oblivion - NUAR TexturePack Color 101918138210782"},
    {ids={102279010908682}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_102279010908682_slot0_color_88927716299506_e0a0f47cbf.png", name="Edge of Oblivion - NUAR TexturePack Color 102279010908682"},
    {ids={10266726935}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_10266726935_slot0_color_10266725832_6734a97020.png", name="Edge of Oblivion - NUAR TexturePack Color 10266726935"},
    {ids={103494574112019}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_103494574112019_slot0_color_99219932239487_f6deada271.png", name="Edge of Oblivion - NUAR TexturePack Color 103494574112019"},
    {ids={10395435848}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_10395435848_slot0_color_10395415519_9c9a3ee084.png", name="Edge of Oblivion - NUAR TexturePack Color 10395435848"},
    {ids={104310821229333}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_104310821229333_slot0_color_98259358275652_273c174dba.png", name="Edge of Oblivion - NUAR TexturePack Color 104310821229333"},
    {ids={10641388938}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_10641388938_slot0_color_10641384269_1ce6d80fc2.png", name="Edge of Oblivion - NUAR TexturePack Color 10641388938"},
    {ids={107980508139628}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_107980508139628_slot0_color_85422435934136_02bb6b9698.png", name="Edge of Oblivion - NUAR TexturePack Color 107980508139628"},
    {ids={108015957037112}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_108015957037112_slot0_color_71736266481074_b7b028f675.png", name="Edge of Oblivion - NUAR TexturePack Color 108015957037112"},
    {ids={108807333479694}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_108807333479694_slot0_color_116399912465134_c19a0ce452.png", name="Edge of Oblivion - NUAR TexturePack Color 108807333479694"},
    {ids={10916783325}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_10916783325_slot0_color_10916759001_343786ab99.png", name="Edge of Oblivion - NUAR TexturePack Color 10916783325"},
    {ids={110605600098781}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_110605600098781_slot0_color_109555757686449_bcb1f1bb8d.png", name="Edge of Oblivion - NUAR TexturePack Color 110605600098781"},
    {ids={11136764027}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11136764027_slot0_color_11136763154_c45a39e55d.png", name="Edge of Oblivion - NUAR TexturePack Color 11136764027"},
    {ids={11182886698}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11182886698_slot0_color_11182883045_b67b9157cb.png", name="Edge of Oblivion - NUAR TexturePack Color 11182886698"},
    {ids={112197434580620}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_112197434580620_slot0_color_85052251637831_80ec418995.png", name="Edge of Oblivion - NUAR TexturePack Color 112197434580620"},
    {ids={11236398909}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11236398909_slot0_color_10263068595_d007675ce7.png", name="Edge of Oblivion - NUAR TexturePack Color 11236398909"},
    {ids={11291819600}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11291819600_slot0_color_11291805965_98ba1eea71.png", name="Edge of Oblivion - NUAR TexturePack Color 11291819600"},
    {ids={113247085656021}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_113247085656021_slot0_color_131101052595213_fce1ea3605.png", name="Edge of Oblivion - NUAR TexturePack Color 113247085656021"},
    {ids={113396931816106}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_113396931816106_slot0_color_133904421681900_e91466de06.png", name="Edge of Oblivion - NUAR TexturePack Color 113396931816106"},
    {ids={114376200694449}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_114376200694449_slot0_color_136028954530001_28d71976f9.png", name="Edge of Oblivion - NUAR TexturePack Color 114376200694449"},
    {ids={11454212680}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11454212680_slot0_color_11454212345_6004422007.png", name="Edge of Oblivion - NUAR TexturePack Color 11454212680"},
    {ids={11454586164}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11454586164_slot0_color_11454576739_5b23045422.png", name="Edge of Oblivion - NUAR TexturePack Color 11454586164"},
    {ids={114755919822884}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_114755919822884_slot0_color_92825594011303_d45db943a5.png", name="Edge of Oblivion - NUAR TexturePack Color 114755919822884"},
    {ids={11477609299}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11477609299_slot0_color_11477602857_d9f876d1c8.png", name="Edge of Oblivion - NUAR TexturePack Color 11477609299"},
    {ids={11481072697}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11481072697_slot0_color_11481072646_3ebe903fcc.png", name="Edge of Oblivion - NUAR TexturePack Color 11481072697"},
    {ids={115231206205800}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_115231206205800_slot0_color_74478946851541_2207dd56fd.png", name="Edge of Oblivion - NUAR TexturePack Color 115231206205800"},
    {ids={11563404744}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11563404744_slot0_color_11563400994_76b2eaab91.png", name="Edge of Oblivion - NUAR TexturePack Color 11563404744"},
    {ids={11599939357}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11599939357_slot0_color_11599913556_18dae7e9a0.png", name="Edge of Oblivion - NUAR TexturePack Color 11599939357"},
    {ids={11635087199}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11635087199_slot0_color_11635085759_6aad9ca90d.png", name="Edge of Oblivion - NUAR TexturePack Color 11635087199"},
    {ids={11758363287}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11758363287_slot0_color_11758359156_3b0b815228.png", name="Edge of Oblivion - NUAR TexturePack Color 11758363287"},
    {ids={11775280412}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11775280412_slot0_color_11775280304_be7c52075a.png", name="Edge of Oblivion - NUAR TexturePack Color 11775280412"},
    {ids={11809137402}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11809137402_slot0_color_11809037638_4a1974b1bf.png", name="Edge of Oblivion - NUAR TexturePack Color 11809137402"},
    {ids={118253082815455}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_118253082815455_slot0_color_129114963478312_d50f34e095.png", name="Edge of Oblivion - NUAR TexturePack Color 118253082815455"},
    {ids={11871721916}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11871721916_slot0_color_11871721718_91365b0085.png", name="Edge of Oblivion - NUAR TexturePack Color 11871721916"},
    {ids={11871750439}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11871750439_slot0_color_11871750136_2cbc959e41.png", name="Edge of Oblivion - NUAR TexturePack Color 11871750439"},
    {ids={11891955813}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11891955813_slot0_color_11891950117_0ce7e51538.png", name="Edge of Oblivion - NUAR TexturePack Color 11891955813"},
    {ids={11899200615}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11899200615_slot0_color_11899180820_2b0020f839.png", name="Edge of Oblivion - NUAR TexturePack Color 11899200615"},
    {ids={11899276011}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11899276011_slot0_color_11899265508_0f43e9d899.png", name="Edge of Oblivion - NUAR TexturePack Color 11899276011"},
    {ids={120788594624135}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_120788594624135_slot0_color_87553328129266_30aa134106.png", name="Edge of Oblivion - NUAR TexturePack Color 120788594624135"},
    {ids={120842251128577}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_120842251128577_slot0_color_121183545336837_ba1fa726f6.png", name="Edge of Oblivion - NUAR TexturePack Color 120842251128577"},
    {ids={12130570060}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12130570060_slot0_color_12130327143_6c325fe3b7.png", name="Edge of Oblivion - NUAR TexturePack Color 12130570060"},
    {ids={122983782493186}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_122983782493186_slot0_color_130385009807307_e4060384a1.png", name="Edge of Oblivion - NUAR TexturePack Color 122983782493186"},
    {ids={12298589782}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12298589782_slot0_color_12298555496_882ea25ce3.png", name="Edge of Oblivion - NUAR TexturePack Color 12298589782"},
    {ids={12306805927}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12306805927_slot0_color_12306762451_3ac17af340.png", name="Edge of Oblivion - NUAR TexturePack Color 12306805927"},
    {ids={12331820147}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12331820147_slot0_color_12331771983_9b087491ea.png", name="Edge of Oblivion - NUAR TexturePack Color 12331820147"},
    {ids={127546530399199}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_127546530399199_slot0_color_73649644182192_e88abd94cc.png", name="Edge of Oblivion - NUAR TexturePack Color 127546530399199"},
    {ids={12789334049}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12789334049_slot0_color_12789305319_14beb9f856.png", name="Edge of Oblivion - NUAR TexturePack Color 12789334049"},
    {ids={128468444272062}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_128468444272062_slot0_color_84843102183352_3a8245c0a7.png", name="Edge of Oblivion - NUAR TexturePack Color 128468444272062"},
    {ids={12877641760}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12877641760_slot0_color_12877638743_f16dda59e4.png", name="Edge of Oblivion - NUAR TexturePack Color 12877641760"},
    {ids={12907950479}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_12907950479_slot0_color_12907506149_8be4b7cf08.png", name="Edge of Oblivion - NUAR TexturePack Color 12907950479"},
    {ids={129710620028028}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_129710620028028_slot0_color_72753856840825_ea56b30d36.png", name="Edge of Oblivion - NUAR TexturePack Color 129710620028028"},
    {ids={130757058490190}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_130757058490190_slot0_color_105572700547730_498bf76f81.png", name="Edge of Oblivion - NUAR TexturePack Color 130757058490190"},
    {ids={131008274355367}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_131008274355367_slot0_color_114032474867341_86895e6350.png", name="Edge of Oblivion - NUAR TexturePack Color 131008274355367"},
    {ids={132478721444555}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_132478721444555_slot0_color_130265562480470_d908c98674.png", name="Edge of Oblivion - NUAR TexturePack Color 132478721444555"},
    {ids={13251475321}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13251475321_slot0_color_13251242869_24fa23a249.png", name="Edge of Oblivion - NUAR TexturePack Color 13251475321"},
    {ids={132616246574913}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_132616246574913_slot0_color_101121404858270_4af9169f60.png", name="Edge of Oblivion - NUAR TexturePack Color 132616246574913"},
    {ids={132722140180738}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_132722140180738_slot0_color_111792398054098_9c10ab5b2b.png", name="Edge of Oblivion - NUAR TexturePack Color 132722140180738"},
    {ids={13389599870}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13389599870_slot0_color_13388632155_99aaf9ad2b.png", name="Edge of Oblivion - NUAR TexturePack Color 13389599870"},
    {ids={134203428582715}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_134203428582715_slot0_color_101412855436955_4dc84470ba.png", name="Edge of Oblivion - NUAR TexturePack Color 134203428582715"},
    {ids={134302502478931}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_134302502478931_slot0_color_74234723340519_706d9fe3dc.png", name="Edge of Oblivion - NUAR TexturePack Color 134302502478931"},
    {ids={13430734019}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13430734019_slot0_color_13430685553_6c555a83de.png", name="Edge of Oblivion - NUAR TexturePack Color 13430734019"},
    {ids={13693185317}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13693185317_slot0_color_10237720195_116a35eab9.png", name="Edge of Oblivion - NUAR TexturePack Color 13693185317"},
    {ids={13693269366}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13693269366_slot0_color_9920574687_ce9fdef226.png", name="Edge of Oblivion - NUAR TexturePack Color 13693269366"},
    {ids={13799767433}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13799767433_slot0_color_13799761549_77ba496ae6.png", name="Edge of Oblivion - NUAR TexturePack Color 13799767433"},
    {ids={13851697238}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13851697238_slot0_color_13851280815_c79b83290a.png", name="Edge of Oblivion - NUAR TexturePack Color 13851697238"},
    {ids={138722201148855}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_138722201148855_slot0_color_112922881524894_1bc05aabb1.png", name="Edge of Oblivion - NUAR TexturePack Color 138722201148855"},
    {ids={13883692179}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13883692179_slot0_color_13883691959_8d9b4d17bf.png", name="Edge of Oblivion - NUAR TexturePack Color 13883692179"},
    {ids={13911109718}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_13911109718_slot0_color_13911109353_41dc934a21.png", name="Edge of Oblivion - NUAR TexturePack Color 13911109718"},
    {ids={14108672569}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14108672569_slot0_color_14108671255_561b40c53e.png", name="Edge of Oblivion - NUAR TexturePack Color 14108672569"},
    {ids={14108675388}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14108675388_slot0_color_14108673018_b39ff1473b.png", name="Edge of Oblivion - NUAR TexturePack Color 14108675388"},
    {ids={14264260156}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14264260156_slot0_color_9920484153_7bac5f9c6a.png", name="Edge of Oblivion - NUAR TexturePack Color 14264260156"},
    {ids={14401240515}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14401240515_slot0_color_14401237523_5d39f9c7c5.png", name="Edge of Oblivion - NUAR TexturePack Color 14401240515"},
    {ids={14487736420}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14487736420_slot0_color_14463547866_7401369fd3.png", name="Edge of Oblivion - NUAR TexturePack Color 14487736420"},
    {ids={14531882027}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14531882027_slot0_color_14531875693_1a45b58fa3.png", name="Edge of Oblivion - NUAR TexturePack Color 14531882027"},
    {ids={14532212115}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14532212115_slot0_color_14532209969_f8cf72123c.png", name="Edge of Oblivion - NUAR TexturePack Color 14532212115"},
    {ids={14532880762}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14532880762_slot0_color_14532880328_8ae0944e22.png", name="Edge of Oblivion - NUAR TexturePack Color 14532880762"},
    {ids={14534182749}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14534182749_slot0_color_14534182520_0bc30957fe.png", name="Edge of Oblivion - NUAR TexturePack Color 14534182749"},
    {ids={14534432716}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14534432716_slot0_color_14487471711_262018f755.png", name="Edge of Oblivion - NUAR TexturePack Color 14534432716"},
    {ids={14546600063}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14546600063_slot0_color_14546579320_52a403046d.png", name="Edge of Oblivion - NUAR TexturePack Color 14546600063"},
    {ids={14548963272}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14548963272_slot0_color_14548912838_185cbb01ea.png", name="Edge of Oblivion - NUAR TexturePack Color 14548963272"},
    {ids={14568823995}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14568823995_slot0_color_14568823809_d38ac7ab83.png", name="Edge of Oblivion - NUAR TexturePack Color 14568823995"},
    {ids={14597592415}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14597592415_slot0_color_14597590288_d10e57e535.png", name="Edge of Oblivion - NUAR TexturePack Color 14597592415"},
    {ids={14631956701}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14631956701_slot0_color_14631956568_c9328df646.png", name="Edge of Oblivion - NUAR TexturePack Color 14631956701"},
    {ids={14664284367}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14664284367_slot0_color_14664269857_1d30a31eaa.png", name="Edge of Oblivion - NUAR TexturePack Color 14664284367"},
    {ids={14694827044}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14694827044_slot0_color_14694818234_9d30b32deb.png", name="Edge of Oblivion - NUAR TexturePack Color 14694827044"},
    {ids={14943965377}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_11236398909_slot0_color_10263068595_d007675ce7.png", name="Edge of Oblivion - NUAR TexturePack Color 14943965377"},
    {ids={14961451995}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14961451995_slot0_color_14961234760_519ffa7ef6.png", name="Edge of Oblivion - NUAR TexturePack Color 14961451995"},
    {ids={15249765636}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_15249765636_slot0_color_15249764712_f401de6ff8.png", name="Edge of Oblivion - NUAR TexturePack Color 15249765636"},
    {ids={15260885853}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_15260885853_slot0_color_15260847668_a839fde9bb.png", name="Edge of Oblivion - NUAR TexturePack Color 15260885853"},
    {ids={15909131319}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_15909131319_slot0_color_15909128285_f63edb5c11.png", name="Edge of Oblivion - NUAR TexturePack Color 15909131319"},
    {ids={15975998630}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_15975998630_slot0_color_15975998340_7cf341e321.png", name="Edge of Oblivion - NUAR TexturePack Color 15975998630"},
    {ids={15984257140}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_15984257140_slot0_color_15984256814_a4ee36d9ca.png", name="Edge of Oblivion - NUAR TexturePack Color 15984257140"},
    {ids={16011876699}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16011876699_slot0_color_16011876670_c17c922f84.png", name="Edge of Oblivion - NUAR TexturePack Color 16011876699"},
    {ids={16023402047}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16023402047_slot0_color_16023400535_cc1ac8ebb3.png", name="Edge of Oblivion - NUAR TexturePack Color 16023402047"},
    {ids={16023416565}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16023416565_slot0_color_16023415281_071704caad.png", name="Edge of Oblivion - NUAR TexturePack Color 16023416565"},
    {ids={16258230638}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16258230638_slot0_color_16258224789_b5975ab3a5.png", name="Edge of Oblivion - NUAR TexturePack Color 16258230638"},
    {ids={16739398313}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16739398313_slot0_color_16739397269_44d3dbf7c7.png", name="Edge of Oblivion - NUAR TexturePack Color 16739398313"},
    {ids={17109156005}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14532212115_slot0_color_14532209969_f8cf72123c.png", name="Edge of Oblivion - NUAR TexturePack Color 17109156005"},
    {ids={17336384715}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17336384715_slot0_color_17336384648_13143d48e5.png", name="Edge of Oblivion - NUAR TexturePack Color 17336384715"},
    {ids={17499992731}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17499992731_slot0_color_17499982714_8f03d2d363.png", name="Edge of Oblivion - NUAR TexturePack Color 17499992731"},
    {ids={17500005858}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17500005858_slot0_color_17500000141_a47d9868d8.png", name="Edge of Oblivion - NUAR TexturePack Color 17500005858"},
    {ids={17589931499}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17589931499_slot0_color_17589931460_f0381561a5.png", name="Edge of Oblivion - NUAR TexturePack Color 17589931499"},
    {ids={18249113079}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_18249113079_slot0_color_18249093568_f126ebfb58.png", name="Edge of Oblivion - NUAR TexturePack Color 18249113079"},
    {ids={18954512582}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_18954512582_slot0_color_18954440250_94dcb55d52.png", name="Edge of Oblivion - NUAR TexturePack Color 18954512582"},
    {ids={71391425661565}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_71391425661565_slot0_color_18129622046_f49860e183.png", name="Edge of Oblivion - NUAR TexturePack Color 71391425661565"},
    {ids={71698666337882}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_71698666337882_slot0_color_70369684461131_3111102a15.png", name="Edge of Oblivion - NUAR TexturePack Color 71698666337882"},
    {ids={72296286032554}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_72296286032554_slot0_color_81181520521474_7e89463f6f.png", name="Edge of Oblivion - NUAR TexturePack Color 72296286032554"},
    {ids={7271926038}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7271926038_slot0_color_7271925369_e31cc837c3.png", name="Edge of Oblivion - NUAR TexturePack Color 7271926038"},
    {ids={73079405104538}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_73079405104538_slot0_color_82080961280396_816343ea17.png", name="Edge of Oblivion - NUAR TexturePack Color 73079405104538"},
    {ids={7479225838}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7479225838_slot0_color_7479223296_faf3048f05.png", name="Edge of Oblivion - NUAR TexturePack Color 7479225838"},
    {ids={7479358587}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7479358587_slot0_color_7479287484_92efa9a03f.png", name="Edge of Oblivion - NUAR TexturePack Color 7479358587"},
    {ids={7479638022}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7479638022_slot0_color_7479626289_316f4c99a6.png", name="Edge of Oblivion - NUAR TexturePack Color 7479638022"},
    {ids={7546645012}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7546645012_slot0_color_7546644642_5cb4a11c75.png", name="Edge of Oblivion - NUAR TexturePack Color 7546645012"},
    {ids={7546650097}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7546650097_slot0_color_7546648254_c6a6f88509.png", name="Edge of Oblivion - NUAR TexturePack Color 7546650097"},
    {ids={7546653951}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7546653951_slot0_color_7546653328_48a6b1af3f.png", name="Edge of Oblivion - NUAR TexturePack Color 7546653951"},
    {ids={7547162198}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547162198_slot0_color_7546654401_a6e3d6fcc0.png", name="Edge of Oblivion - NUAR TexturePack Color 7547162198"},
    {ids={7547169285}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547169285_slot0_color_7547167347_13fa72109e.png", name="Edge of Oblivion - NUAR TexturePack Color 7547169285"},
    {ids={7547177270}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547177270_slot0_color_7547174345_56a7332bd7.png", name="Edge of Oblivion - NUAR TexturePack Color 7547177270"},
    {ids={7547288171}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547288171_slot0_color_7547178395_5a36e8e8b3.png", name="Edge of Oblivion - NUAR TexturePack Color 7547288171"},
    {ids={7547295153}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547295153_slot0_color_7547294684_2a5238a2ea.png", name="Edge of Oblivion - NUAR TexturePack Color 7547295153"},
    {ids={7547298114}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547298114_slot0_color_7547297050_af6b20939a.png", name="Edge of Oblivion - NUAR TexturePack Color 7547298114"},
    {ids={7547303225}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547303225_slot0_color_7547190453_65d9aceddb.png", name="Edge of Oblivion - NUAR TexturePack Color 7547303225"},
    {ids={7547304948}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547304948_slot0_color_7547304577_cba1cb356d.png", name="Edge of Oblivion - NUAR TexturePack Color 7547304948"},
    {ids={7547332968}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7547332968_slot0_color_7547301709_1ae1d2cc48.png", name="Edge of Oblivion - NUAR TexturePack Color 7547332968"},
    {ids={75569745231623}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_75569745231623_slot0_color_87709012931152_9cfa5145bf.png", name="Edge of Oblivion - NUAR TexturePack Color 75569745231623"},
    {ids={7602976494}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7602976494_slot0_color_7479482999_703c765d74.png", name="Edge of Oblivion - NUAR TexturePack Color 7602976494"},
    {ids={76321699672420}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_76321699672420_slot0_color_100482194147895_4542d30d1d.png", name="Edge of Oblivion - NUAR TexturePack Color 76321699672420"},
    {ids={7650618598}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7650618598_slot0_color_7650617684_c430f3cf64.png", name="Edge of Oblivion - NUAR TexturePack Color 7650618598"},
    {ids={7650627575}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_7650627575_slot0_color_7650626339_b6a1b38cb2.png", name="Edge of Oblivion - NUAR TexturePack Color 7650627575"},
    {ids={77699818743725}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_77699818743725_slot0_color_120697557002175_a61620f5e9.png", name="Edge of Oblivion - NUAR TexturePack Color 77699818743725"},
    {ids={80827859686964}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_80827859686964_slot0_color_99636752404097_3670d5ca5a.png", name="Edge of Oblivion - NUAR TexturePack Color 80827859686964"},
    {ids={82200204142602}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_82200204142602_slot0_color_14573515517_1182dfdf9e.png", name="Edge of Oblivion - NUAR TexturePack Color 82200204142602"},
    {ids={82631916574769}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_82631916574769_slot0_color_84585481491230_100ceb6df2.png", name="Edge of Oblivion - NUAR TexturePack Color 82631916574769"},
    {ids={82896503253796}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_82896503253796_slot0_color_73320145995689_516d19bf25.png", name="Edge of Oblivion - NUAR TexturePack Color 82896503253796"},
    {ids={85924344770136}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_85924344770136_slot0_color_120893977648971_e216a8066a.png", name="Edge of Oblivion - NUAR TexturePack Color 85924344770136"},
    {ids={86354187759942}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_86354187759942_slot0_color_110639965670053_5e9d909b88.png", name="Edge of Oblivion - NUAR TexturePack Color 86354187759942"},
    {ids={8649777854}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_8649777854_slot0_color_8569654579_8d58b299ca.png", name="Edge of Oblivion - NUAR TexturePack Color 8649777854"},
    {ids={8849772376}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_8849772376_slot0_color_8694631529_2486bb9efd.png", name="Edge of Oblivion - NUAR TexturePack Color 8849772376"},
    {ids={8849781327}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_8849781327_slot0_color_8694640556_813c8acfcc.png", name="Edge of Oblivion - NUAR TexturePack Color 8849781327"},
    {ids={88626939318613}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_88626939318613_slot0_color_100280957835959_6d2c8b1464.png", name="Edge of Oblivion - NUAR TexturePack Color 88626939318613"},
    {ids={8992188452}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_8992188452_slot0_color_7485489483_53ff6f01b2.png", name="Edge of Oblivion - NUAR TexturePack Color 8992188452"},
    {ids={9005803290}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9005803290_slot0_color_7479393107_b3e8920685.png", name="Edge of Oblivion - NUAR TexturePack Color 9005803290"},
    {ids={9005803316}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9005803316_slot0_color_6686111587_57974d8569.png", name="Edge of Oblivion - NUAR TexturePack Color 9005803316"},
    {ids={9006730521}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9006730521_slot0_color_7478216972_d0cbdf4e0b.png", name="Edge of Oblivion - NUAR TexturePack Color 9006730521"},
    {ids={9048278474}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9048278474_slot0_color_9048276229_14c4c4eb46.png", name="Edge of Oblivion - NUAR TexturePack Color 9048278474"},
    {ids={9055612459}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9055612459_slot0_color_9055556542_f82040d5d2.png", name="Edge of Oblivion - NUAR TexturePack Color 9055612459"},
    {ids={9056892199}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9056892199_slot0_color_9056444960_06269bc62f.png", name="Edge of Oblivion - NUAR TexturePack Color 9056892199"},
    {ids={9056911141}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9056911141_slot0_color_9056446586_3c3a514c24.png", name="Edge of Oblivion - NUAR TexturePack Color 9056911141"},
    {ids={9058964782}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9058964782_slot0_color_8985351406_63a454bbab.png", name="Edge of Oblivion - NUAR TexturePack Color 9058964782"},
    {ids={9061352926}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9061352926_slot0_color_9061352760_3ba24e8002.png", name="Edge of Oblivion - NUAR TexturePack Color 9061352926"},
    {ids={9061356974}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9061356974_slot0_color_9061356761_906293ba1e.png", name="Edge of Oblivion - NUAR TexturePack Color 9061356974"},
    {ids={9070548579}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9070548579_slot0_color_9070548031_80d4e3f492.png", name="Edge of Oblivion - NUAR TexturePack Color 9070548579"},
    {ids={90970129732280}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_90970129732280_slot0_color_121501916481817_6bcc7c4c5d.png", name="Edge of Oblivion - NUAR TexturePack Color 90970129732280"},
    {ids={9101275170}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9101275170_slot0_color_9101195490_fc7ff4451b.png", name="Edge of Oblivion - NUAR TexturePack Color 9101275170"},
    {ids={9110350885}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9110350885_slot0_color_9110344936_a7e7d38560.png", name="Edge of Oblivion - NUAR TexturePack Color 9110350885"},
    {ids={9110423967}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9110423967_slot0_color_9110418430_362ca73d32.png", name="Edge of Oblivion - NUAR TexturePack Color 9110423967"},
    {ids={91266217597471}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_91266217597471_slot0_color_89430326922513_5058990dca.png", name="Edge of Oblivion - NUAR TexturePack Color 91266217597471"},
    {ids={9135451072}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9135451072_slot0_color_9135427898_1a843aca0b.png", name="Edge of Oblivion - NUAR TexturePack Color 9135451072"},
    {ids={9158866886}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9158866886_slot0_color_9158866472_e8252f0088.png", name="Edge of Oblivion - NUAR TexturePack Color 9158866886"},
    {ids={9178069653}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9178069653_slot0_color_9178068879_c111875f9d.png", name="Edge of Oblivion - NUAR TexturePack Color 9178069653"},
    {ids={9179703291}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9179703291_slot0_color_9179698173_c8316e8586.png", name="Edge of Oblivion - NUAR TexturePack Color 9179703291"},
    {ids={9192836845}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9192836845_slot0_color_9098844449_242ad3fe1f.png", name="Edge of Oblivion - NUAR TexturePack Color 9192836845"},
    {ids={9211226328}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9211226328_slot0_color_9052535479_2315c1f7bd.png", name="Edge of Oblivion - NUAR TexturePack Color 9211226328"},
    {ids={9240720630}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9240720630_slot0_color_9240652638_f893436cb7.png", name="Edge of Oblivion - NUAR TexturePack Color 9240720630"},
    {ids={9242149260}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9242149260_slot0_color_9242140243_e98e976809.png", name="Edge of Oblivion - NUAR TexturePack Color 9242149260"},
    {ids={9242153543}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9242153543_slot0_color_9242151845_edf9b33640.png", name="Edge of Oblivion - NUAR TexturePack Color 9242153543"},
    {ids={9244512201}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9244512201_slot0_color_9244475791_18eee5e1d6.png", name="Edge of Oblivion - NUAR TexturePack Color 9244512201"},
    {ids={92641270726850}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_92641270726850_slot0_color_120989415298893_57a01baf72.png", name="Edge of Oblivion - NUAR TexturePack Color 92641270726850"},
    {ids={9277974612}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9277974612_slot0_color_9276488064_89476c4152.png", name="Edge of Oblivion - NUAR TexturePack Color 9277974612"},
    {ids={9278050192}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9278050192_slot0_color_9278047764_3d54513651.png", name="Edge of Oblivion - NUAR TexturePack Color 9278050192"},
    {ids={9291265180}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9291265180_slot0_color_9291265095_ea46dabac9.png", name="Edge of Oblivion - NUAR TexturePack Color 9291265180"},
    {ids={9291283525}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9291283525_slot0_color_9291281747_65146ff2dd.png", name="Edge of Oblivion - NUAR TexturePack Color 9291283525"},
    {ids={9327893356}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_14961451995_slot0_color_14961234760_519ffa7ef6.png", name="Edge of Oblivion - NUAR TexturePack Color 9327893356"},
    {ids={9338062799}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9338062799_slot0_color_9337966588_b88a2f6d8d.png", name="Edge of Oblivion - NUAR TexturePack Color 9338062799"},
    {ids={9338092498}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9338092498_slot0_color_9279614272_b103793919.png", name="Edge of Oblivion - NUAR TexturePack Color 9338092498"},
    {ids={9341763393}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9341763393_slot0_color_9341761339_fe597dc796.png", name="Edge of Oblivion - NUAR TexturePack Color 9341763393"},
    {ids={9342322222}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9342322222_slot0_color_9192615057_c176cae580.png", name="Edge of Oblivion - NUAR TexturePack Color 9342322222"},
    {ids={93514117228809}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_91266217597471_slot0_color_89430326922513_5058990dca.png", name="Edge of Oblivion - NUAR TexturePack Color 93514117228809"},
    {ids={9398266224}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9398266224_slot0_color_9398214911_17e7a53a67.png", name="Edge of Oblivion - NUAR TexturePack Color 9398266224"},
    {ids={9415779631}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_16739398313_slot0_color_16739397269_44d3dbf7c7.png", name="Edge of Oblivion - NUAR TexturePack Color 9415779631"},
    {ids={9435978086}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9435978086_slot0_color_9435972233_3a67ca7405.png", name="Edge of Oblivion - NUAR TexturePack Color 9435978086"},
    {ids={9439044431}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9439044431_slot0_color_9439043136_3e2dd3c38e.png", name="Edge of Oblivion - NUAR TexturePack Color 9439044431"},
    {ids={9447917626}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9447917626_slot0_color_9447517234_a352b60fc0.png", name="Edge of Oblivion - NUAR TexturePack Color 9447917626"},
    {ids={9483969688}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9483969688_slot0_color_9483949945_ead3db5add.png", name="Edge of Oblivion - NUAR TexturePack Color 9483969688"},
    {ids={9502093928}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9502093928_slot0_color_9502082433_16f09ed9b1.png", name="Edge of Oblivion - NUAR TexturePack Color 9502093928"},
    {ids={9503574873}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9503574873_slot0_color_9503568551_ce33dafd8e.png", name="Edge of Oblivion - NUAR TexturePack Color 9503574873"},
    {ids={9560557019}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9560557019_slot0_color_9560518749_4e62899d7b.png", name="Edge of Oblivion - NUAR TexturePack Color 9560557019"},
    {ids={9569346163}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9569346163_slot0_color_9569343551_cab8a8ed19.png", name="Edge of Oblivion - NUAR TexturePack Color 9569346163"},
    {ids={97093313149367}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_97093313149367_slot0_color_84180814726433_7e336c9f49.png", name="Edge of Oblivion - NUAR TexturePack Color 97093313149367"},
    {ids={9752939010}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9752939010_slot0_color_9706902907_cad1e528b1.png", name="Edge of Oblivion - NUAR TexturePack Color 9752939010"},
    {ids={97867835544165}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17499992731_slot0_color_17499982714_8f03d2d363.png", name="Edge of Oblivion - NUAR TexturePack Color 97867835544165"},
    {ids={9873288083}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9873288083_slot0_color_9873287985_6a5446efd6.png", name="Edge of Oblivion - NUAR TexturePack Color 9873288083"},
    {ids={9873319819}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9873319819_slot0_color_9873319638_0fd1ee9818.png", name="Edge of Oblivion - NUAR TexturePack Color 9873319819"},
    {ids={9873322398}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9873322398_slot0_color_9873322261_89ee1b1908.png", name="Edge of Oblivion - NUAR TexturePack Color 9873322398"},
    {ids={9923109244}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_17500005858_slot0_color_17500000141_a47d9868d8.png", name="Edge of Oblivion - NUAR TexturePack Color 9923109244"},
    {ids={9969868550}, mode="cdn", url="https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/texturepack_images/TexturePack_9969868550_slot0_color_9969865888_0d313c43b6.png", name="Edge of Oblivion - NUAR TexturePack Color 9969868550"},

Packs["Mirc 5K"] = {  
    {ids={17138490999}, mode="", with_id=1721952882, name="heal sfx"},  
    {ids={103035811146294}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/allclear.base.ogg", name="change map select to tetrio"},  
    {ids={16810041280}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/allclear.base.ogg", name="change win to tetrio"},  
    {ids={16810321565}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/allclear.base.ogg", name="change lose to tetrio"},  
    {ids={16770456156, 16492958314}, mode="", with_id=2428506580, name="replace d jump with old roblox sfx"},  
    {ids={12187323909, 12187320363, 12187354260, 12187342816, 12187280273, 12187303601, 12187262242, 12187288714, 12187341500, 12187271237, 12187341020}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/Garet-Book.ttf", name="dafont???"},  
    {ids={16537337310, 16537449730}, mode="id", with_id=70643163489676, name="all heads with ding"},  
    {ids={17826470563}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/theeyellow.ogg", name="replace countdown with kewl music"},  
    {ids={15109829804}, mode="id", with_id=109303978243933, name="headshot spark removal"},  
    {ids={7658055825}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/grods.png", name="arena dark mode"},  
    {ids={18221725850, 18239670056, 18221725850, 18221726246}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/winnerwinner.ogg", name="changes the win theme to a better theme"},  
    {ids={17803962335}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/attachment.png", name="replace logo with stupid old me"},  
    {ids={81461991645938}, mode="id", with_id=16834713626, name="lvl icon is now a shard"},  
    {ids={99135525400251}, mode="id", with_id=7712639823, name="change gamemode end to looneytunes"},  
    {ids={17026600996}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/showscore.base.ogg", name="change match point to tetrio score"},  
    {ids={16530229616}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/kill1.ogg", name="kill1 with tetrio combo1"},  
    {ids={16530229541}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/kill2.ogg", name="kill2 with combo2"},  
    {ids={16530229695}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/kill3.ogg", name="kill3 with combopower3"},  
    {ids={133917828562858}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/mine.webp", name="chickn"},  
    {ids={127338559130032, 16294586406, 75156669118637, 93477262732302}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/SyneMono-Regular.ttf", name="onyx removal"},  
    {ids={133793956251748}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/top200xrank.png", name="arch to x+"},  
    {ids={116941545385923}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/nemx.png", name="nem to x standard"},  
    {ids={106623367501544, 131795064007344, 73543520622815}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/f.png", name="bronze to f rank"},  
    {ids={80716950169934}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/d-.png", name="silver 1 to d-"},  
    {ids={136100661820261}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/d.png", name="silver 2 to d"},  
    {ids={107898816876115}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/d+.png", name="silver 3 to d+"},  
    {ids={134520747948636}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/c-.png", name="gold 1 to c-"},  
    {ids={114166096331502}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/c.png", name="gold 2 to c"},  
    {ids={90039594400813}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/c+.png", name="gold 3 to c+"},  
    {ids={133903971285645}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/b-.png", name="plat 1 to b-"},  
    {ids={82834564754747}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/b.png", name="plat 2 to b"},  
    {ids={73345783863790}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/b+.png", name="plat 3 to b+"},  
    {ids={113997689031026}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/a-.png", name="diam 1 to a-"},  
    {ids={88059506918419}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/a.png", name="diam2 to A rank"},  
    {ids={112183171942172}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/a+.png", name="diam 3 to a+"},  
    {ids={104871954739030}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/s.png", name="o1 to s"},  
    {ids={109012386782238}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/ss.png", name="o2 to ss"},  
    {ids={127982903682334}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/u.png", name="o3 to u"},  
    {ids={17175092502, 17094014569}, mode="id", with_id=72106446453934, name="streak icon replacement"},  
    {ids={99115398611290}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/icbtw.png", name="self snitching"},  
    {ids={101218118381254}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/upddata.json", name="upd data"},  
    {ids={8483887957}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/clearspin.base.ogg", name="ding to the bird"},  
    {ids={6384899588}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/lego-build.mp3", name="intro theme to lego brick"},  
    {ids={121503061771505}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/incubatron.webp", name="incubatron"},  
    {ids={16737738420}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/Sliding.mp3", name="replace slide sfx with uk slide"},  
    {ids={70643163489676}, mode="id", with_id=17405655409, name="change rank change sfx to uk shatter"},  
    {ids={91547731028928}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/studio-audience-awwww-sound-fx.mp3", name="replace demote rank with awwww"},  
    {ids={138975587469438}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/final-fantasy-vii-victory-fanfare-1.mp3", name="replace promote with final fantasy fanfare"},  
    {ids={13854780213}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/logo.png", name="replace the nosniy logo g with an emoticon :)"},  
    {ids={17697682466, 17733314783}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/kuchu-toshi.mp3", name="replace lobby music with tetrio"},  
    {ids={177266782}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/menuclick.base.ogg", name="replace click with tetrio click"},  
    {ids={18525513345}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/achievement_3.base.ogg", name="change matchmaking to tetrio"},  
    {ids={16802957270}, mode="id", with_id=130413597135596, name="elim icon"},  
    {ids={13110130082}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/target.base.ogg", name="hitmarker with target.base.ogg"},  
    {ids={17467242617}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/bluer.ogg", name="change sudden death to epic suspense music"},  
    {ids={17016581922}, mode="cdn", url="https://raw.githubusercontent.com/prism658/Resources-fleasion/main/elimin.mp3", name="elim to warzone"},  
}  
  
local function disconnectAll(list)  
    for _, c in ipairs(list or {}) do  
        pcall(function() c:Disconnect() end)  
    end  
end  
  
local function startPack(packName)  
    local Rules = Packs[packName]  
    if not Rules then return end  
  
    -- Stop the previously selected pack from this combined loader.  
    if master.active then  
        disconnectAll(master.active.connections)  
        master.active.running = false  
    end  
  
    local state = {  
        connections = {},  
        queued = setmetatable({}, {__mode = "k"}),  
        textureTargets = setmetatable({}, {__mode = "k"}),  
        running = true  
    }  
    master.active = state  
  
    local write = writefile  
    local custom = getcustomasset or getsynasset  
  
    local function getAsset(url, index)  
        if not write or not custom then return url end  
  
        local ok, result = pcall(function()  
            local clean = url:match("^[^?]+") or url  
            local ext = clean:match("%.([%w]+)$") or "asset"  
            local safePack = packName:gsub("[^%w]+", "_"):lower()  
            local file = "adaptive_combo_" .. safePack .. "_" .. tostring(index) .. "." .. ext  
  
            local body = game:HttpGet(url)  
            if type(body) ~= "string" or #body <= 80 then  
                error("download failed: " .. tostring(index))  
            end  
  
            write(file, body)  
            local asset = custom(file)  
            if type(asset) ~= "string" or asset == "" then  
                error("custom asset failed: " .. tostring(index))  
            end  
            return asset  
        end)  
  
        if ok then return result end  
        warn("[Adaptive Combo] " .. tostring(result))  
        return url  
    end  
  
    local IdMap = {}  
  
    -- Pace downloads too; don't hammer iOS/Delta with all custom assets simultaneously.  
    for i, rule in ipairs(Rules) do  
        if not state.running then return end  
  
        local replacement  
        if rule.url then  
            replacement = getAsset(rule.url, i)  
        elseif rule.with_id then  
            replacement = "rbxassetid://" .. tostring(rule.with_id)  
        end  
  
        if replacement then  
            for _, id in ipairs(rule.ids or {}) do  
                IdMap[tostring(id)] = replacement  
            end  
        end  
  
        if i % 4 == 0 then task.wait(0.05) end  
    end  
  
    local function idOf(v)  
        if type(v) ~= "string" then return nil end  
        return v:match("rbxassetid://(%d+)")  
            or v:match("[?&]id=(%d+)")  
            or v:match("(%d+)")  
    end  
  
    local queue, head = {}, 1  
  
    local function enqueue(obj, prop)  
        if not obj or not obj.Parent or state.queued[obj] then return end  
  
        local ok, value = pcall(function() return obj[prop] end)  
        local id = ok and idOf(value) or nil  
  
        if id and IdMap[id] then  
            state.queued[obj] = true  
            state.textureTargets[obj] = {prop = prop, replacement = IdMap[id]}  
            queue[#queue + 1] = {obj, prop, IdMap[id]}  
        end  
    end  
  
    local function inspect(obj)  
        if not state.running or not obj or not obj.Parent then return end  
  
        if obj:IsA("Sound") then  
            local ok, value = pcall(function() return obj.SoundId end)  
            local id = ok and idOf(value) or nil  
            if id and IdMap[id] then  
                pcall(function() obj.SoundId = IdMap[id] end)  
            end  
        elseif obj:IsA("Texture") or obj:IsA("Decal") then  
            enqueue(obj, "Texture")  
        elseif obj:IsA("MeshPart") then  
            enqueue(obj, "TextureID")  
        elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then  
            enqueue(obj, "Image")  
        end  
    end  
  
    -- Initial scan, paced.  
    task.spawn(function()  
        local all = game:GetDescendants()  
        for i, obj in ipairs(all) do  
            if not state.running then return end  
            inspect(obj)  
            if i % 250 == 0 then task.wait() end  
        end  
    end)  
  
    local added = game.DescendantAdded:Connect(function(obj)  
        task.defer(function()  
            if state.running and obj.Parent then inspect(obj) end  
        end)  
    end)  
    table.insert(state.connections, added)  
  
    -- The important iPad/Arena behavior: only 8 visual assignments per batch.  
    task.spawn(function()  
        while state.running do  
            local n = 0  
  
            while head <= #queue and n < 8 do  
                local item = queue[head]  
                head += 1  
                n += 1  
  
                local obj, prop, replacement = item[1], item[2], item[3]  
                if obj and obj.Parent then  
                    pcall(function()  
                        obj[prop] = replacement  
                    end)  
                end  
            end  
  
            if head > 1000 then  
                local q = {}  
                for i = head, #queue do  
                    q[#q + 1] = queue[i]  
                end  
                queue, head = q, 1  
            end  
  
            task.wait(0.10)  
        end  
    end)  
  
    -- Texture reapplication only. No sky reapplication.
    task.spawn(function()
        while state.running do
            for obj, target in pairs(state.textureTargets) do
                if obj and obj.Parent and target then
                    pcall(function()
                        obj[target.prop] = target.replacement
                    end)
                end
            end
            task.wait(1.5)
        end
    end)
  
    pcall(function()  
        game:GetService("StarterGui"):SetCore("SendNotification", {  
            Title = "Adaptive Pack",  
            Text = packName .. " selected",  
            Duration = 5  
        })  
    end)  
  
    print("[Adaptive Combo] " .. packName .. " loaded")  
end  
  
-- Simple touch-friendly selector.  
local Players = game:GetService("Players")  
local player = Players.LocalPlayer  
local gui = Instance.new("ScreenGui")  
gui.Name = "AdaptivePackSelector"  
gui.ResetOnSpawn = false  
gui.IgnoreGuiInset = false  
gui.Parent = player:WaitForChild("PlayerGui")  
  
local frame = Instance.new("Frame")  
frame.Name = "Panel"  
frame.Size = UDim2.fromOffset(330, 190)  
frame.Position = UDim2.new(0.5, -165, 0.5, -95)  
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)  
frame.BorderSizePixel = 0  
frame.Parent = gui  
  
local corner = Instance.new("UICorner")  
corner.CornerRadius = UDim.new(0, 14)  
corner.Parent = frame  
  
local title = Instance.new("TextLabel")  
title.Size = UDim2.new(1, -20, 0, 50)  
title.Position = UDim2.fromOffset(10, 8)  
title.BackgroundTransparency = 1  
title.Text = "Choose texture pack"  
title.TextColor3 = Color3.new(1, 1, 1)  
title.TextScaled = true  
title.Font = Enum.Font.GothamBold  
title.Parent = frame  
  
local function button(text, y)  
    local b = Instance.new("TextButton")  
    b.Size = UDim2.new(1, -30, 0, 48)  
    b.Position = UDim2.fromOffset(15, y)  
    b.BackgroundColor3 = Color3.fromRGB(55, 55, 65)  
    b.TextColor3 = Color3.new(1, 1, 1)  
    b.Text = text  
    b.TextScaled = true  
    b.Font = Enum.Font.GothamBold  
    b.Parent = frame  
  
    local c = Instance.new("UICorner")  
    c.CornerRadius = UDim.new(0, 10)  
    c.Parent = b  
    return b  
end  
  
local detButton = button("DETERMINATION", 65)  
local mircButton = button("Mirc 5K", 122)  
  
local chosen = false  
local function choose(name)  
    if chosen then return end  
    chosen = true  
    gui:Destroy()  
    task.spawn(startPack, name)  
end  
  
detButton.Activated:Connect(function() choose("DETERMINATION") end)  
mircButton.Activated:Connect(function() choose("Mirc 5K") end)  
  
master.cleanup = function()  
    if master.active then  
        master.active.running = false  
        disconnectAll(master.active.connections)  
    end  
    pcall(function() gui:Destroy() end)  
end  
  
print("[Adaptive Combo] selector ready")  
