#!/usr/bin/osascript -l JavaScript
// Minimal OCR helper using macOS Vision framework via JXA. Zero install.
// Usage: osascript -l JavaScript ocr.js <image-path>
// Prints one recognized text line per output line to stdout.
ObjC.import('Foundation');
ObjC.import('CoreImage');
ObjC.import('Vision');

function run(argv) {
    if (argv.length < 1) {
        console.log("usage: ocr.js <image-path>");
        return;
    }
    var path = argv[0];
    var url = $.NSURL.fileURLWithPath(path);
    var image = $.CIImage.imageWithContentsOfURL(url);
    if (!image || image.isNil()) {
        console.log("failed to load image: " + path);
        return;
    }
    var request = $.VNRecognizeTextRequest.alloc.init;
    request.recognitionLevel = 0;          // 0 = accurate, 1 = fast
    request.usesLanguageCorrection = true;

    var handler = $.VNImageRequestHandler.alloc.initWithCIImageOptions(image, $());
    var errRef = Ref();
    handler.performRequestsError($.NSArray.arrayWithObject(request), errRef);

    var results = request.results;
    var n = results.count;
    for (var i = 0; i < n; i++) {
        var obs = results.objectAtIndex(i);
        var top = obs.topCandidates(1).firstObject;
        if (top) {
            console.log(ObjC.unwrap(top.string));
        }
    }
}
