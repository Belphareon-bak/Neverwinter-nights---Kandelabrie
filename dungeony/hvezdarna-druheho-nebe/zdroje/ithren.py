"""Aurora conversation, voice and journal resources for the guardian of the Last Step."""

from pathlib import Path

from aurora import Record, bite, dword, loc, lst, ref, string, word


VOICE_DIR = Path(__file__).with_name("hlasy") / "ithren"


def conversation(*, group=False):
    entries = []
    replies = []

    def address(solo, party):
        return party if group else solo

    def link(index, condition=''):
        return Record(0, Index=dword(index), Active=ref(condition), IsChild=bite(0))

    def entry(key, text):
        index = len(entries)
        sound = f"hvi_{key}" + ("_g" if group else "")
        entries.append(Record(0, Text=loc(text), Delay=dword(0), Comment=string(''),
                              Script=ref(''), Animation=dword(0), Speaker=string(''),
                              Sound=ref(sound), Quest=string(''), RepliesList=lst([])))
        return index

    def reply(parent, text, *, to=None, action=''):
        index = len(replies)
        replies.append(Record(0, Text=loc(text), Delay=dword(0), Comment=string(''),
                              Script=ref(action), Animation=dword(0), Sound=ref(''), Quest=string(''),
                              EntriesList=lst([] if to is None else [link(to)])))
        entries[parent].value('RepliesList').append(link(index))

    greeting = entry('greet',
        'Za tímto prahem začíná nebeské předměstí. ' + address(
            'Bez znamení tě dál nepustím. Pověz, co tě sem přivádí.',
            'Bez znamení vás dál nepustím. Povězte, co vás sem přivádí.'))
    mercy = entry('mercy', address(
        'Vrať se k hoře stejnou cestou. Pokoj s tebou.',
        'Vraťte se k hoře stejnou cestou. Pokoj s vámi.'))
    duel = entry('duel', 'Dobrá. ' + address(
        'Postavím se ti sám a lucernu nechám zhasnutou. Donuť mě sklonit meč a uznám, že jsi obstál.',
        'Postavím se vám sám a lucernu nechám zhasnutou. Donuťte mě sklonit meč a uznám, že jste obstáli.'))
    challenge = entry('challenge',
        address('Jestli tasíš, budu práh bránit všemi prostředky. ',
                'Jestli tasíte, budu práh bránit všemi prostředky. ')
        + 'Přivolám Valkýry. Dokud do lucerny proudí světlo, bude sesílat sluneční paprsky. '
        + address('Ještě můžeš odejít.', 'Ještě můžete odejít.'))
    offer = entry('offer',
        address('Obstál jsi. Teď potřebuji tvou pomoc. ', 'Obstáli jste. Teď potřebuji vaši pomoc. ')
        + 'Sesuv přerušil světlovod. Proto se na stezce dál rodí větrní elementálové. '
        + address('Vezmi můj klíč. ', 'Vezměte můj klíč. ')
        + 'Otevře kamenné dveře ve východní části Chodeb clon. '
        + address(
            'Ve Filtrovně veď světlo kolem závalu a projdi průrvou. V Sále skládání slož purpurový paprsek pro lucernu. '
            'Jakmile se na tabulce rozsvítí purpurový znak, vrať se ke mně.',
            'Ve Filtrovně veďte světlo kolem závalu a projděte průrvou. V Sále skládání složte purpurový paprsek pro lucernu. '
            'Jakmile se na tabulce rozsvítí purpurový znak, vraťte se ke mně.'))
    repair = entry('repair',
        address(
            'Mým klíčem odemkneš dveře ve východní chodbě. Ve Filtrovně sleduj paprsek až do Sálu skládání.',
            'Mým klíčem odemknete dveře ve východní chodbě. Ve Filtrovně sledujte paprsek až do Sálu skládání.')
        + ' Horní znak na tabulce značí zapojené čidlo. Zelený čtverec potvrdí otevřenou clonu. '
        'Purpurový znak znamená, že světlo dorazilo k lucerně.')
    done = entry('done',
        'Purpurové světlo opět chrání stezku. ' + address(
            'Děkuji ti. Vyber si zbraň nebo knihu s epickým kouzlem. K tomu ti náleží iounský kámen podle tvé volby.',
            'Děkuji vám. Každý si může vybrat zbraň nebo knihu s epickým kouzlem. K tomu vám náleží iounský kámen podle vaší volby.'))
    paid = entry('paid', address(
        'Za tvou službu ti náleží odměna. Až budeš připraven, vyber si ji.',
        'Za vaši službu vám náleží odměna. Až budete připraveni, každý si může vybrat.'))

    reply(greeting, address('Respektuji tvou přísahu. Odejdu v pokoji.', 'Respektujeme tvou přísahu. Odejdeme v pokoji.'), to=mercy)
    reply(greeting, address('Žádám čestnou zkoušku pod tvým dohledem.', 'Žádáme čestnou zkoušku pod tvým dohledem.'), to=duel)
    reply(greeting, address('Vynutím si cestu silou.', 'Vynutíme si cestu silou.'), to=challenge)
    reply(duel, address('Přijímám podmínky zkoušky.', 'Přijímáme podmínky zkoušky.'), action='hvd_duel')
    reply(duel, address('Sestoupím zpátky k hoře.', 'Sestoupíme zpátky k hoře.'), to=mercy)
    reply(challenge, address('I tak tasím.', 'I tak tasíme.'), action='hvd_challenge')
    reply(challenge, address('Zbraň zůstane v pochvě. Odejdu.', 'Zbraně zůstanou v pochvách. Odejdeme.'), to=mercy)
    reply(offer, address('Přijímám úkol a beru klíč.', 'Přijímáme úkol a bereme klíč.'), action='hvd_quest_take')
    reply(offer, address('Nechám si čas na rozmyšlenou.', 'Necháme si čas na rozmyšlenou.'))
    reply(done, address('Hlásím dokončení opravy.', 'Hlásíme dokončení opravy.'), action='hvd_quest_claim')
    reply(paid, 'Vyberu si odměnu.', action='hvd_prize_open')
    reply(paid, address('Sestoupím k hoře.', 'Sestoupíme k hoře.'))
    reply(repair, address('Potřebuji klíč k servisním dveřím.', 'Potřebujeme klíč k servisním dveřím.'), action='hvd_quest_take')
    reply(repair, address('Vrátím se, až se lucerna rozsvítí.', 'Vrátíme se, až se lucerna rozsvítí.'))
    starts = [(paid,'hvd_dlg_paid'), (done,'hvd_dlg_done'), (repair,'hvd_dlg_work'),
              (offer,'hvd_dlg_offer'), (greeting,'hvd_dlg_idle')]
    return Record(DelayEntry=dword(0), DelayReply=dword(0), NumWords=dword(0), EndConversation=ref(''),
                  EndConverAbort=ref(''), EntryList=lst(entries), ReplyList=lst(replies),
                  StartingList=lst([Record(0, Index=dword(index), Active=ref(condition))
                                    for index, condition in starts]))


def voices(dialogue):
    """Pack mono MP3 recordings as NWN sound resources."""
    for entry in dialogue.value("EntryList"):
        sound = entry.value("Sound")
        yield f"{sound}.wav", b"BMU V1.0" + (VOICE_DIR / f"{sound}.mp3").read_bytes()


def journal():
    texts = (
        (10, False, 'Ithrenův klíč otevře kamenné dveře ve východní části Chodeb clon. Denní světlo ve Filtrovně '
                    'povedu kolem suti, projdu průrvou a v Sále skládání napojím světlovod ochranné lucerny.'),
        (20, False, 'Purpurové světlo dosáhlo Poslední lucerny. Další větrní elementálové se v této výpravě netvoří. Vrátím se k Ithrenovi '
                    'na Poslední stupeň.'),
        (30, True, 'Ithren přijal zprávu o opravě. U něj si mohu vybrat zbraň nebo knihu epického kouzla a iounský kámen.'),
    )
    entries = [Record(0, ID=dword(stage), End=word(done), Text=loc(text))
               for stage, done, text in texts]
    return Record(Categories=lst([Record(0, Tag=string('hvd_clona_quest'),
                                         Name=loc('Světlo pro ochrannou clonu'),
                                         Priority=dword(0), XP=dword(0), Picture=word(65535),
                                         Comment=string(''), EntryList=lst(entries))]))
