public with sharing class callLLM {
    // Uses the Named Credential above
    private static final String ENDPOINT = 'callout:OpenAI/v1/chat/completions';

    // Minimal POJOs to parse the response
    public class ChatMessage {
        public String role;
        public String content;
    }
    public class Choice {
        public ChatMessage message;
    }
    public class ChatResponse {
        public List<Choice> choices;
    }

    /**
     * Sends a simple chat prompt and returns the assistant's reply text.
     * @param systemPrompt Optional system instruction to steer behavior.
     * @param userPrompt   The user question/content.
     * @param model        e.g., "gpt-4o-mini" or "gpt-4o"
     */
    public static String chat(String systemPrompt, String userPrompt, String model) {
        HttpRequest req = new HttpRequest();
        req.setEndpoint(ENDPOINT);
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');

        // Build request body
        List<Object> messages = new List<Object>();
        if (String.isNotBlank(systemPrompt)) {
            messages.add(new Map<String, Object>{ 'role' => 'system', 'content' => systemPrompt });
        }
        messages.add(new Map<String, Object>{ 'role' => 'user', 'content' => userPrompt });

        Map<String, Object> body = new Map<String, Object>{
            'model'    => String.isBlank(model) ? 'gpt-4o-mini' : model,
            'messages' => messages,
            // Optional, but useful in SF callouts
            'temperature' => 0.2
        };

        req.setBody(JSON.serialize(body));

        Http http = new Http();
        HTTPResponse res = http.send(req);

        if (res.getStatusCode() >= 200 && res.getStatusCode() < 300) {
            ChatResponse parsed = (ChatResponse) JSON.deserialize(res.getBody(), ChatResponse.class);
            if (parsed != null && parsed.choices != null && !parsed.choices.isEmpty()
                && parsed.choices[0].message != null) {
                return parsed.choices[0].message.content;
            }
            // Fallback: return raw
            return res.getBody();
        } else {
            // Surface API error body for easier debugging in logs
            throw new CalloutException('OpenAI error ' + res.getStatus() + ': ' + res.getBody());
        }
    }
}