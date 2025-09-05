sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"browsebook/test/integration/pages/BooksList",
	"browsebook/test/integration/pages/BooksObjectPage"
], function (JourneyRunner, BooksList, BooksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('browsebook') + '/index.html',
        pages: {
			onTheBooksList: BooksList,
			onTheBooksObjectPage: BooksObjectPage
        },
        async: true
    });

    return runner;
});

