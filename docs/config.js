/* הגדרות האתר – כאן מעדכנים פרטים בלי לגעת בקוד */
window.VORT_CONFIG = {
  eventISO: "2026-12-24T21:00:00+02:00",   // 24.12.2026, 21:00 שעון ישראל

  // קישורי ניווט – להדביק כאן קישור שיתוף (https://...) כשיהיה. כל עוד ריק, הכפתורים מושבתים.
  wazeUrl: "https://waze.com/ul?q=%D7%90%D7%9C%D7%A4%D7%A8%D7%93%20%D7%95%D7%99%D7%AA%D7%A7%D7%95%D7%9F%206%2C%20%D7%A8%D7%9E%D7%95%D7%AA%2C%20%D7%99%D7%A8%D7%95%D7%A9%D7%9C%D7%99%D7%9D&navigate=yes",
  gmapsUrl: "https://www.google.com/maps/search/?api=1&query=%D7%90%D7%9C%D7%A4%D7%A8%D7%93%20%D7%95%D7%99%D7%AA%D7%A7%D7%95%D7%9F%206%2C%20%D7%A8%D7%9E%D7%95%D7%AA%2C%20%D7%99%D7%A8%D7%95%D7%A9%D7%9C%D7%99%D7%9D",

  // קיר הברכות הקוליות (דף המשפחה): כתובת הפרויקט והמפתח הציבורי מ-Supabase
  supabase: { url: "https://zdurvruevozpgkaliygw.supabase.co", key: "sb_publishable_siYDRQhD__muS-vtfxIdoQ_FVhks-jj" },

  // פס הקול שמתנגן בפתיחת המעטפה
  music: "theme.mp3",

  // תמונות: לשים קבצים בתיקייה photos/ ולרשום אותם כאן.
  photos: {
    bentzi: [
      { src: "photos/bentzi-1.jpg", caption: "המועמד: בנצי שמואל" }
    ],
    dasi: [
      { src: "photos/dasi-2.jpg", caption: "המועמדת: דסי בקר" }
    ],
    together: [
      { src: "photos/together-2.jpg", caption: "יום של שמש וחיוכים" },
      { src: "photos/together-3.jpg", caption: "ישיבת הפקה, עם מאפים" },
      { src: "photos/together-4.jpg", caption: "בדרך לפרק הבא" },
      { src: "photos/together-5.jpg", caption: "אישור רשמי מההפקה 👍" },
      { src: "photos/together-6.jpg", caption: "ברחבת הכותל" },
      { src: "photos/together-7.jpg", caption: "שקיעה מול הים" }
    ],
    family: [
      { src: "photos/family-4.jpg", caption: "המשפחה בהרכב מלא" },
      { src: "photos/family-5.jpg", caption: "רגע של נחת" },
      { src: "photos/family-6.jpg", caption: "סלפי משפחתי" },
      { src: "photos/family-7.jpg", caption: "כולם בפריים" },
      { src: "photos/family-1.jpg", caption: "רגע משפחתי של ברכה" },
      { src: "photos/family-2.jpg", caption: "ערב משפחתי" }
    ]
  }
};
