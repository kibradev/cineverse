using System;
using System.Net;
using System.Net.Mail;
using System.Text;

namespace CineVerse.Helpers // <-- Burası önemli, klasör adınla uyumlu olsun
{
    public class MailHelper
    {
        public static bool SendTicketEmail(string toEmail, string userName, string movieTitle, string salon, string date, string time, string seat, string posterUrl)
        {
            // ... (Az önceki kodların aynısı buraya gelecek) ...
            try
            {
                // GÖNDERİCİ AYARLARI (Burayı doldurmayı unutma)
                string senderEmail = "kibaremir55@gmail.com";
                string senderPass = "gxqzcpyuncsftwvg";

                SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
                client.EnableSsl = true;
                client.DeliveryMethod = SmtpDeliveryMethod.Network;
                client.UseDefaultCredentials = false;
                client.Credentials = new NetworkCredential(senderEmail, senderPass);

                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(senderEmail, "CineVerse Bilet");
                mail.To.Add(toEmail);
                mail.Subject = "🎬 İyi Seyirler! - " + movieTitle + " Biletin Hazır";
                mail.IsBodyHtml = true;

                // --- MAİL TASARIMI ---
                StringBuilder body = new StringBuilder();
                body.Append("<div style='background-color:#0f1014; color:#fff; padding:20px; font-family:Segoe UI, sans-serif;'>");
                body.Append("<div style='text-align:center; margin-bottom:20px;'>");
                body.Append("<h1 style='color:#e50914; margin:0;'>CINEVERSE</h1>");
                body.Append("<p style='color:#ccc;'>Sinema maceran başlıyor!</p></div>");

                body.Append("<div style='background-color:#18181b; border:1px solid #333; border-radius:10px; padding:20px; max-width:500px; margin:0 auto;'>");
                body.Append("<div style='display:flex; gap:15px; margin-bottom:20px;'>");
                // Poster varsa göster, yoksa boş geç
                if (!string.IsNullOrEmpty(posterUrl))
                    body.Append($"<img src='{posterUrl}' style='width:100px; border-radius:5px;' />");

                body.Append("<div>");
                body.Append($"<h2 style='margin-top:0; color:#fff;'>{movieTitle}</h2>");
                body.Append($"<p style='color:#999;'>Sayın {userName}, biletin hazır.</p></div></div>");

                body.Append("<table style='width:100%; color:#fff;'>");
                body.Append($"<tr><td style='color:#999; padding:5px;'>Tarih:</td><td><b>{date}</b></td></tr>");
                body.Append($"<tr><td style='color:#999; padding:5px;'>Saat:</td><td><b>{time}</b></td></tr>");
                body.Append($"<tr><td style='color:#999; padding:5px;'>Salon:</td><td><b>{salon}</b></td></tr>");
                body.Append($"<tr><td style='color:#999; padding:5px;'>Koltuk:</td><td style='color:#e50914; font-weight:bold;'>{seat}</td></tr>");
                body.Append("</table></div></div>");

                mail.Body = body.ToString();
                client.Send(mail);
                return true;
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}