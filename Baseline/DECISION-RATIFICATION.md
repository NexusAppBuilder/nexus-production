# **ဆုံးဖြတ်ချက် အတည်ပြုချက်**

**ဆုံးဖြတ်ချက် အတည်ပြုချက်**

ပုံ ၁ ပုံပါသော post ကို full-width card ဖြင့် ပြပြီး ပုံ ၂ ပုံနှင့်အထက်ပါ post အတွက်သာ swipe carousel ကို သုံးခြင်းသည် ဤစီမံချက်အတွက် အကောင်းဆုံးဖြစ်ပါသည်။ Feed သည် အပေါ်အောက် scroll ဖြင့် ရှင်းလင်းနေဆဲဖြစ်ပြီး ပုံပြသမှုကိုလည်း ထိန်းသိမ်းနိုင်ပါသည်။ Peek layout ကို feed ထဲတွင် မသုံးဘဲ Post composer ရှိ template ရွေးချယ်ရာနေရာနှင့် preview တွင်သာ သုံးခြင်းဖြင့် အသုံးပြုသူက ပုံ layout ကို ကြိုတင်မြင်ပြီး ရွေးချယ်နိုင်ပါသည်။ Crossfade ကိုလည်း carousel အတွင်းရှိ optional transition အဖြစ်သာ သုံးခြင်းဖြင့် swipe နှင့် ရောထွေးမှု မရှိစေပါ။

**Post အမျိုးအစားအလိုက် ပြသပုံ**

Post တစ်ခုချင်းစီကို ပုံအရေအတွက်အလိုက် အောက်ပါအတိုင်း ပြသပါမည်။ ပုံ ၀ ပုံ (text-only) ဖြစ်ပါက စာသားကို အဓိကထားပြီး background color သို့မဟုတ် gradient ဖြင့် text overlay ပြသနိုင်ပါသည်။ ပုံ ၁ ပုံဖြစ်ပါက full-width card ဖြင့် ပြသပြီး ပုံအရွယ်အစားကို feed width အတိုင်း ထားကာ aspect ratio ကို အကန့်အသတ်ဖြင့် (ဥပမာ 4:5 မှ 1.91:1 အတွင်း) ကန့်သတ်ပါ။ ပုံ ၂ ပုံနှင့်အထက်ဖြစ်ပါက swipe carousel ကို သုံးပါ။ ပုံအရေအတွက် ၁၀ ပုံအထိ dot indicator ကို ပြပြီး ၁၀ ပုံကျော်ပါက dot အစား "၁/၁၂" ပုံစံ counter ကို ပြပါ။ Dot များကြောင့် မျက်နှာပြင် ကျဉ်သွားခြင်းကို ကာကွယ်ရန် ဤနည်းကို သုံးပါ။

**Carousel အပြုအမူ**

Carousel ၏ အဓိက gesture မှာ ဘေးသို့ swipe ဖြစ်ပါသည်။ အပေါ်အောက် scroll နှင့် ရောမနေစေရန် horizontal gesture ကို သီးသန့် ခွဲခြားပေးရပါမည်။ Flutter တွင် `PageView` ကို ListView အတွင်း ထည့်သောအခါ gesture arena က ဦးဆောင်မှုကို အလိုအလျောက် ခွဲပေးနိုင်သော်လည်း ပုံ zoom ပါသော post အတွက် စမ်းသပ်ရပါမည်။ Tap လုပ်ခြင်းသည် post detail ကို ဖွင့်ပေးရမည်ဖြစ်ပြီး carousel ကို နောက်ပုံသို့ ပြောင်းပေးခြင်း မဟုတ်ပါ။ ဤသို့ ခွဲခြားခြင်းဖြင့် tap နှင့် swipe ၏ ရည်ရွယ်ချက် ရှင်းလင်းပါသည်။ Auto-play slideshow ကို feed ထဲတွင် ပိတ်ထားပြီး preview သို့မဟုတ် post detail တွင်သာ ဖွင့်ပေးပါ။ Auto-play သည် post မမြင်ရတော့သည့်အခါ ရပ်သွားရမည်ဖြစ်ပါသည်။

**Crossfade Transition အသေးစိတ်**

Crossfade ကို ပုံနှစ်ပုံကြား မှိန်ပြီး ပြောင်းသော transition အဖြစ် ၂၀၀ မှ ၃၀၀ millisecond အကြား သတ်မှတ်ပါ။ ဤကြာချိန်သည် အသုံးပြုသူ၏ လှုပ်ရှားမှုကို ပိုလွန်ကဲစေခြင်းမရှိဘဲ ပုံပြောင်းလဲမှုကို ထင်ရှားစေပါသည်။ စက်ပေါ်ရှိ reduced motion setting ကို ဖွင့်ထားပါက crossfade ကို ပိတ်ပြီး ချက်ချင်းပြောင်းပေးပါ။ Carousel တစ်ခုလုံးအတွက် swipe ဖြင့် ပုံကို ပြောင်းသည့်အခါ slide animation ကိုသာ သုံးပြီး crossfade ကို auto-play အတွင်းတွင်သာ သုံးခြင်းက ပိုရှင်းလင်းပါသည်။

**Accessibility နှင့် စာသား**

Dot indicator တွင် screen reader အတွက် "ပုံ ၂ ပုံအနက် ၁ ပုံ" စသည့် semantic label ထည့်ပါ။ Text overlay ရှိသော ပုံအတွက် contrast အနည်းဆုံး 4.5:1 ကို စစ်ဆေးရမည်ဖြစ်ပြီး ပုံပေါ်တွင် စာသားကို gradient scrim ဖြင့် ကာကွယ်ပေးပါ။ Alt text ကို post composer တွင် ရွေးချယ်ခွင့်ပေးပါ။

**Performance**

Carousel တွင် လက်ရှိပုံနှင့် ဘေးနှစ်ပုံကိုသာ preload လုပ်ပြီး ကျန်ပုံများကို swipe လုပ်သည့်အခါမှ load လုပ်ပါ။ Feed တွင် မမြင်ရသော post ၏ ပုံများကို memory မှ ဖြုတ်ပေးပါ။ ပုံအရွယ်အစားကို thumbnail (feed) နှင့် full resolution (detail) ဟု နှစ်မျိုး ထုတ်ပြီး CDN မှ ယူပါ။

**အခြား Function များ Facebook စနစ်ဖြင့် ဆောင်ရွက်ခြင်း**

Feed ၏ ကျန်အပိုင်းများ (Reaction၊ Comment၊ Friend request၊ Group၊ Page၊ Notification စသည်) ကို Facebook ၏ interaction pattern ကို အခြေခံ၍ ဆောင်ရွက်ပါမည်။ ဥပမာ reaction ကို long-press ဖြင့် ပြသခြင်း၊ comment ကို nested ၂ ဆင့်အထိ ပြသခြင်းနှင့် friend request ကို Accept/Decline ဖြင့် စီမံခြင်းတို့ ဖြစ်ပါသည်။ သို့သော် Facebook ၏ visual design၊ logo၊ ရောင်စုနှင့် ရွေးချယ်ထားသော အသေးစိတ် UI ကို တိုက်ရိုက်ကူးယူခြင်းမှ ရှောင်ပါ။ ၎င်းတို့သည် Facebook ၏ ကိုယ်ပိုင် brand ဖြစ်ပြီး Nexus ၏ brand identity နှင့် ကိုက်ညီရန်လည်း လိုအပ်ပါသည်။ Interaction pattern ကို အသုံးပြုသူ အလေ့အကျင့်အဖြစ် မှီးပြီး visual layer ကို Nexus Design System ဖြင့် ကိုယ်ပိုင်ဖန်တီးပါ။

**အကောင်အထည်ဖော်ရန် အဆင့်**

Sprint 2 (Post နှင့် Feed) တွင် ပုံ ၁ ပုံနှင့် text-only post ကို ပထမဦးစား လုပ်ပါ။ Sprint 3 တွင် carousel၊ dot indicator နှင့် tap behavior ကို ထည့်ပါ။ Crossfade နှင့် composer preview ရှိ peek layout ကို Sprint 3 နောက်ပိုင်းတွင် ထည့်ပြီး Figma prototype ဖြင့် ၅ ယောက်ခန့် စမ်းသပ်ကာ swipe ခက်ခဲမှုနှင့် task completion rate ကို တိုင်းတာပါ။