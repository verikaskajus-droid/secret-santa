SECRET SANTA – DIEGIMO INSTRUKCIJA

Ko reikės:
- Supabase paskyros (duomenų bazei): https://supabase.com/
- GitHub paskyros (svetainei paskelbti): https://github.com/
- Vercel paskyros (svetainei paskelbti): https://vercel.com/

1. SUKURK DUOMENŲ BAZĘ
1) Prisijunk prie Supabase ir sukurk naują projektą (New project).
2) Sugalvok projekto pavadinimą ir duomenų bazės slaptažodį. Slaptažodį laikyk privačiai.
3) Kai projektas bus sukurtas, atsidaryk SQL Editor > New query.
4) Atidaryk failą setup.sql, nukopijuok visą jo turinį į SQL Editor ir paspausk Run.
5) Supabase eik į Project Settings > API. Nukopijuok Project URL ir anon/public key (NE service_role key).

2. PRIJUNK SVETAINĘ
1) Atidaryk index.html teksto redaktoriumi.
2) Rask šias dvi eilutes:
   const SUPABASE_URL = "ĮRAŠYK_SAVO_SUPABASE_PROJECT_URL";
   const SUPABASE_ANON_KEY = "ĮRAŠYK_SAVO_SUPABASE_ANON_KEY";
3) Į pirmąją įklijuok Project URL, į antrąją – anon/public key.
   Palik kabutes. Niekada nedėk service_role rakto į HTML.

3. PASKELBK INTERNETE
1) GitHub sukurk naują viešą (Public) repository, pvz. secret-santa.
2) Įkelį į jį index.html (ir gali įkelti README).
3) Prisijunk prie Vercel su GitHub.
4) Vercel pasirink Add New > Project, importuok secret-santa repository ir spausk Deploy.
5) Vercel duos svetainės adresą, pvz. https://tavo-projektas.vercel.app.

4. NAUDOJIMAS
1) Atidaryk Vercel adresą.
2) Įrašyk vardus, po vieną eilutėje, ir spausk „Sukurti žaidimą“.
3) Kiekvienam dalyviui nukopijuok jo asmeninę nuorodą ir išsiųsk privačiai.
4) Dalyvis atsidaręs savo nuorodą pamatys tik jam skirtą gavėją.
5) Bendroje grupėje nesidalink visų privačių nuorodų sąrašu.

SVARBU
- Nuoroda yra slapta prieiga prie rezultato. Kas turi konkrečią nuorodą, tas gali pamatyti to dalyvio gavėją.
- Jei kas nors pasidalins savo nuoroda, su ja galės susipažinti ir kitas žmogus.
- Tai paprastas draugų žaidimas, ne jautrių duomenų sistema.
- Kiekvienas naujas žaidimas sukuria naują traukimą. Ankstesnės nuorodos lieka galioti, kol įrašai nepašalinami iš Supabase.