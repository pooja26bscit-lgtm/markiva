package com.markiva.heritageexplorer;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.util.Base64;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import androidx.activity.EdgeToEdge;
import com.getcapacitor.BridgeActivity;
import com.google.mlkit.vision.common.InputImage;
import com.google.mlkit.vision.text.TextRecognition;
import com.google.mlkit.vision.text.TextRecognizer;
import com.google.mlkit.vision.text.latin.TextRecognizerOptions;
import org.json.JSONObject;

public class MainActivity extends BridgeActivity {

    private TextRecognizer textRecognizer;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);

        // Bundled 100% offline ML Kit OCR recognizer (no internet required)
        textRecognizer = TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS);

        WebView webView = getBridge() != null ? getBridge().getWebView() : null;
        if (webView != null) {
            webView.addJavascriptInterface(new OfflineOcrBridge(webView), "MarkivaAndroidOcr");
        }
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        if (textRecognizer != null) {
            textRecognizer.close();
        }
    }

    private final class OfflineOcrBridge {
        private final WebView webView;

        OfflineOcrBridge(WebView webView) {
            this.webView = webView;
        }

        @JavascriptInterface
        public void recognizeBase64(final String requestId, final String base64Image) {
            if (base64Image == null || base64Image.isEmpty()) {
                deliverResult(requestId, "");
                return;
            }
            try {
                byte[] bytes = Base64.decode(base64Image, Base64.DEFAULT);
                Bitmap bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
                if (bitmap == null) {
                    deliverResult(requestId, "");
                    return;
                }
                InputImage image = InputImage.fromBitmap(bitmap, 0);
                textRecognizer.process(image)
                        .addOnSuccessListener(visionText ->
                                deliverResult(requestId, visionText.getText()))
                        .addOnFailureListener(e ->
                                deliverResult(requestId, ""));
            } catch (Exception ex) {
                deliverResult(requestId, "");
            }
        }

        private void deliverResult(final String requestId, final String text) {
            final String safeText = JSONObject.quote(text == null ? "" : text);
            final String safeId = JSONObject.quote(requestId == null ? "" : requestId);
            runOnUiThread(() ->
                    webView.evaluateJavascript(
                            "window.__markivaOcrResult && window.__markivaOcrResult("
                                    + safeId + ", " + safeText + ");",
                            null
                    )
            );
        }
    }
}
