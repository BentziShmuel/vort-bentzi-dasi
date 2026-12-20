/* הגדרות האתר – כאן מעדכנים פרטים בלי לגעת בקוד */
window.VORT_CONFIG = {
  eventISO: "2026-12-23T20:00:00+02:00",   // 23.12.2026, 20:00 שעון ישראל

  // קישורי ניווט – להדביק כאן קישור שיתוף (https://...) כשיהיה. כל עוד ריק, הכפתורים מושבתים.
  wazeUrl: "",
  gmapsUrl: "",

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
      { src: "photos/dasi-1.jpg", caption: "המועמדת: דסי בקר" }
    ],
    together: [
      { src: "photos/together-1.jpg", caption: "בין חומות ירושלים" },
      { src: "photos/together-2.jpg", caption: "יום של שמש וחיוכים" },
      { src: "photos/together-3.jpg", caption: "ישיבת הפקה, עם מאפים" },
      { src: "photos/together-4.jpg", caption: "בדרך לפרק הבא" }
    ],
    family: [
      { src: "photos/family-4.jpg", caption: "המשפחה בהרכב מלא" },
      { src: "photos/family-5.jpg", caption: "רגע של נחת" },
      { src: "photos/family-6.jpg", caption: "סלפי משפחתי" },
      { src: "photos/family-7.jpg", caption: "כולם בפריים" },
      { src: "photos/family-1.jpg", caption: "רגע משפחתי של ברכה" },
      { src: "photos/family-2.jpg", caption: "ערב משפחתי" },
      { src: "photos/family-3.jpg", caption: "הצוות הצעיר של ההפקה" }
    ]
  }
};
