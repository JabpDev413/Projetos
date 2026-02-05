package jabpDev.ServicosPro.api.Services.Firebase;


import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.Message;
import com.google.firebase.messaging.Notification;
import org.springframework.stereotype.Service;

@Service
public class PushNotificationService {

    public void sendNotification(String token, String title, String body){
        Message message = Message.builder()
                .setToken(token)
                .setNotification(
                        Notification.builder()
                                .setTitle(title)
                                .setBody(body)
                                .build()
                )
                .putData("click_action", "FLUTTER_NOTIFICATION_CLICK")
                .build();

        FirebaseMessaging.getInstance().sendAsync(message);
    }
}
