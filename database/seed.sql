USE exam_book_review_db;

-- Questo seed sostituisce tutti i libri e tutte le recensioni di esercitazione.
-- La tabella figlia va svuotata prima della tabella books per rispettare la FK.
DELETE FROM reviews WHERE id > 0;
DELETE FROM books WHERE id > 0;

ALTER TABLE reviews AUTO_INCREMENT = 1;
ALTER TABLE books AUTO_INCREMENT = 1;

INSERT INTO books
    (title, author, publication_year, abstract, image)
VALUES
    (
        '1984',
        'George Orwell',
        1949,
        'In una società governata dalla sorveglianza, Winston Smith prova a difendere memoria, libertà e verità.',
        'test.png'
    ),
    (
        'Il nome della rosa',
        'Umberto Eco',
        1980,
        'Un frate indaga su una serie di morti misteriose in un monastero medievale dominato dai libri e dal potere.',
        NULL
    ),
    (
        'Neuromante',
        'William Gibson',
        1984,
        'Un hacker viene assoldato per una missione nel cyberspazio che coinvolge grandi aziende e intelligenze artificiali.',
        NULL
    ),
    (
        'Le città invisibili',
        'Italo Calvino',
        1972,
        'Marco Polo racconta città immaginarie che diventano riflessioni sulla memoria, sul desiderio e sul linguaggio.',
        NULL
    ),
    (
        'Il processo',
        'Franz Kafka',
        1925,
        'Josef K. viene arrestato senza conoscere la propria colpa e affronta una macchina giudiziaria incomprensibile.',
        NULL
    ),
    (
        'Ubik',
        'Philip K. Dick',
        1969,
        'Dopo una missione fallita, la realtà di un gruppo di persone comincia a regredire in modi sempre più inquietanti.',
        NULL
    ),
    (
        'Il barone rampante',
        'Italo Calvino',
        1957,
        'Cosimo decide di vivere sugli alberi senza rinunciare a partecipare alla vita, alla cultura e alla politica.',
        NULL
    ),
    (
        'Solaris',
        'Stanislaw Lem',
        1961,
        'Uno psicologo raggiunge una stazione orbitale dove un oceano alieno materializza ricordi e sensi di colpa.',
        NULL
    );

INSERT INTO reviews (book_id, name, vote, text)
VALUES
    (1, 'Giulia', 5, 'Un romanzo duro e ancora sorprendentemente attuale.'),
    (1, 'Luca', 4, 'La costruzione del mondo è memorabile, anche se la lettura è molto cupa.'),
    (1, 'Marta', 5, 'Fa riflettere sul rapporto tra linguaggio, verità e potere.'),

    (2, 'Sara', 5, 'Un giallo ricco di atmosfera, storia e discussioni filosofiche.'),
    (2, 'Davide', 4, 'Richiede attenzione, ma ogni dettaglio contribuisce al mistero.'),

    (3, 'Elena', 4, 'Visionario e fondamentale per capire il cyberpunk.'),
    (3, 'Paolo', 3, 'Le idee sono affascinanti, mentre lo stile inizialmente disorienta.'),

    (4, 'Chiara', 5, 'Breve, poetico e pieno di immagini che restano nella memoria.'),
    (4, 'Marco', 4, 'Ogni città sembra raccontare un modo diverso di osservare il mondo.'),

    (5, 'Francesca', 4, 'La sensazione di impotenza cresce pagina dopo pagina.'),
    (5, 'Andrea', 3, 'Molto significativo, ma volutamente frustrante.'),

    (6, 'Valentina', 5, 'Un gioco continuo tra realtà, tempo e identità.'),
    (6, 'Simone', 4, 'Imprevedibile fino alla conclusione.'),

    (7, 'Federica', 5, 'Una storia leggera nella forma e profonda nei temi.'),
    (7, 'Matteo', 4, 'Cosimo è un protagonista originale e coerente fino alla fine.');

-- Solaris, con id 8, rimane senza recensioni per verificare reviews: [].
