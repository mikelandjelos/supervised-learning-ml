# Project 1 - Supervised learning

Professors project description:

> I projekat
>
> General Prvi projekat obuhvata rešavanje jednog problema klasifikacije ili regresije na skupu podataka iz oblastigradovi i urbane oblasti. Cilj projekta je da studenti pripreme podatke, uporede pojedinačne modele sa ansamblima, ispitaju efekat redukcije dimenzionalnosti i procene statističku i praktičnu značajnost dobijenih razlika.
>
> Za izradu projekta bira se skup podataka sa platforme Kaggle, sa oznakom tags=3004-Cities+and+Urban+Areas, dostupan u CSV formatu. Pri izboru je potrebno proveriti da li skup omogućava da se jasno definiše ciljna promenljiva i da li sadrži dovoljno ulaznih atributa za ispitivanje efekta redukcije dimenzionalnosti.
>
> Projektni zadaci:
> Definisanje problema. Potrebno je navesti izvor podataka i objasniti šta predstavlja jedan primer, šta se predviđa i zašto je to predviđanje korisno. Navode se ciljna promenljiva, tip problema i ulazni atributi koji bi bili dostupni u trenutku predviđanja. Ako je ciljna promenljiva izvedena iz postojećih kolona, opisuje se postupak njenog formiranja i proverava se da li neka od tih kolona neposredno otkriva ishod.
> Podela podataka. Na početku se izdvaja test skup za završnu evaluaciju. Način podele treba da odgovara načinu na koji bi se model koristio.
> Eksplorativna analiza i priprema podataka. Na trening skupu analiziraju se raspodela ciljne promenljive, odnosi između atributa i kvalitet podataka. Primenjeni postupci pripreme obrazlažu se konkretnim nalazima analize. U zavisnosti od skupa, oni mogu obuhvatiti obradu nedostajućih i netipičnih vrednosti, kodiranje kategoričkih atributa i skaliranje. Posebno se proveravaju mogući izvori curenja podataka (data leakage).
> Izbor modela i glavne metrike. Pre poređenja bira se glavna metrika i objašnjava njeno značenje u kontekstu problema. Na primer, kod prepoznavanja retke klase može biti posebno važan odziv (recall), dok se kod regresije srednja apsolutna greška (MAE) može izraziti u jedinicama ciljne promenljive. Obavezno se porede:
> Referentni model (baseline), na primer model koji predviđa najčešću klasu ili medijanu ciljne promenljive iz trening skupa.
> Treba proveriti raziličite algoritme mašinskog učenja i odabrati za dalkju analizu najmanje dva pojedinačna modela zasnovana na različitim algoritmima koji daju najbolje rezultate, uz kratko obrazloženje izbora.
> Najmanje jedan boosting model, na primer AdaBoost ili Gradient Boosting.
> Jedan stacking ansambl, u kome se predikcije najmanje dva različita osnovna modela koriste kao ulazni atributi za obučavanje metamodela (meta-learner). Potrebno je obrazložiti izbor osnovnih modela i metamodela.
> Obučavanje, validacija i podešavanje hiperparametara. Modeli se porede na istim validacionim podelama trening skupa, uz primenu iste glavne metrike. Za izabrane modele ispituje se nekoliko kombinacija hiperparametara i prikazuje rezultat pre i posle podešavanja. Postupci koji uče iz podataka, poput imputacije i skaliranja, uključuju se u Pipeline. Kod stackinga, unutar trening dela svake validacione podele, metamodel se obučava na out-of-fold predikcijama. To znači da za svaki primer predikciju daje osnovni model koji taj primer nije koristio pri obučavanju.
> Redukcija dimenzionalnosti. Obavezno se primenjuje najmanje jedan postupak redukcije, na primer selekcija atributa ili analiza glavnih komponenti (PCA). Za najmanje jedan algoritam porede se varijante sa redukcijom i bez nje, uz iste validacione podele i istu metriku. Postupak redukcije uključuje se u Pipeline. Navode se početni i konačni broj atributa ili komponenti, način njihovog izbora i efekat redukcije na uspešnost i interpretabilnost modela. Na osnovu rezultata obrazlaže se da li je redukcija opravdana za izabrani problem.
> Završna evaluacija i statistička značajnost. Na osnovu validacionih rezultata, pre korišćenja test skupa, biraju se dva modela za završno poređenje. Na primer, mogu se izabrati najuspešniji pojedinačni model i najuspešniji ansambl. Oba modela zatim se obučavaju na celom trening skupu i ocenjuju na istim test primerima. Prikazuju se rezultat oba modela, razlika u glavnoj metrici i 95% interval poverenja za tu razliku.
> Interpretacija, analiza grešaka i diskusija. Za izabrane modele primenjuje se najmanje jedna odgovarajuća metoda interpretacije, na primer analiza koeficijenata, prikaz stabla odlučivanja, permutaciona važnost atributa, LIME ili SHAP. Kod klasifikacije se prikazuje matrica konfuzije i ispituje kojih klasa model najčešće greši. Kod regresije se analiziraju reziduali i izdvajaju primeri kod kojih model znatno precenjuje ili potcenjuje ciljnu vrednost. U završnoj diskusiji rezultati se povezuju sa početnim pitanjem. Posebno se razmatra koliko je poboljšanje praktično važno, da li opravdava složenost ansambla i koja ograničenja podataka utiču na zaključke.
>
> Za izradu projekta koriste se Python i biblioteka scikit-learn. Prema potrebi mogu se koristiti pandas, NumPy, SciPy, Matplotlib, Seaborn i druge biblioteke za obradu podataka, statističku analizu i interpretaciju modela.
> Rezultati se predstavljaju u obliku Jupyter notebook-a postavljenog na GitHub repozitorijum. Notebook treba da sadrži izvor podataka, opis postupka, izvršiv kod, preglednu tabelu rezultata i diskusiju. Uz notebook se navode kratko uputstvo za pokretanje i podešavanja potrebna za ponavljanje eksperimenta. Potrebno je proveriti da li se sve ćelije mogu izvršiti redom.
>
> Projekat se može raditi individualno ili timski. Prilikom prijave u document upisuju se imena članova tima, link do skupa podataka, ciljna promenljiva i kratak opis problema. Podaci se unose u odgovarajuće kolone, uz očuvanje postojeće strukture dokumenta. Jedan skup podataka može prijaviti samo jedan tim.
> Rok za izradu je pet nedelja od početka projekta. Projekat se predaje postavljanjem linka do GitHub repozitorijuma na forumu predmeta.
> Find Open Datasets for AI and Research | Kaggle
> Browse and download hundreds of thousands of open datasets for AI research, model training, and analysis. Join a community of millions of researchers, developers, and builders to share and collabor...
