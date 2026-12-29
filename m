Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF35060A381E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AyASlwGQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybSa2nyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=; b=AyASlwGQloGAoz
	y2l2NNw1BcQpNDAwAHfOJNSiIseIJVDrISQcMQ3Tgs2dMLxri2edHAy0lOXyjtbpIEYan1mYEKhN4
	TKUX/nfBAt8pnPoMEh8KaKhKjhPGH/36n7sPejLyB8j3vItVHSfoNXBBMFQfWjL1fQP+xoO1l0L9U
	/54mHs00Mfwa+PVzXEzq6V3R1w/fd+rZ5bklzriN4aVxHCzu6NG3KMVGuWZYHXZXzIRl505BxA1j+
	tcdod64R1fWptUA7xv9lmobdEm5i0kDVeYtvW1pgnR0oguvom68s9RXDlPZK9V1Bt1WxvVuvFWap6
	zsQfmO1jm4J6cvw6sgQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb4-00000003DpC-0Kj3;
	Tue, 29 Dec 2026 01:01:50 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLaw-00000003Djf-18zN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:43 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-7324cbf47c8so2834319eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506101; x=1799110901; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=ybSa2nylaKR2NiIa67QsRnOhSOjTwW5WzG3sOuklTF7VEqvqfblHUKCE3c11K4cY3z
         VaPeYZi0SjS/fpzQTwcJeOO4MKWUxDB7hpK0T5nt1MYrSBFTJxywgzgTaXoohq20wwet
         BaOcspdruKNT4IJy0oB5eUVyrNfWuuCivj6M/1yZ36q7du527H2cU2FaeH/OM1ljyc8Y
         EdSQIYnAqD4es5oR+cPEH2+9I19lzhVF8tMljo7HtXiXBwrpSBzXIAzITizO5imRb0Bh
         PFsm5DOqUqo9ILW0scWtc/MXnWmyXe+re6ShCafI5AhspcrBkME600ezCG7AVQ8vVptM
         VKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506101; x=1799110901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=FRaJZ6EC7OceRHKg6eDmeGfaSKD12ChRXCm/S8bK0Z/7B8zpmvItItt7gAWIINtUDL
         M9leQE7C5nAB63HSwA3QjeRpsTiUxOBExeF4MFvSn3GVZwUz1x31YxAKmjVii8NK4JCs
         ylu9/DdqZboFnbzbq0DZRD8mYUEgALaRL27crFLzMGCbU+AcqdtFRmLIuNAhzuD3QxV6
         ZXVgzToqb3y157ec4hNm0X2S/4U0/rSfnjql0mRuAtHdPzAVaPxjm0W/WoYpDdQ5vCjZ
         gCm0bin2Ny6KQHLOORj/Zg12mduT4wCUSFXYhCicBNSUgfiaYFN7b8FRpxPsXbx/6E6E
         vzGQ==
X-Forwarded-Encrypted: i=1; AL+hErHbubm8Y3gkc1vfeSrAqhmeg/MNnA7WiwOZLENPID3bX4B0l2rePIcifOXpsYKWXSO1y8n4VPLNkFIlVmjYHtN7@lists.infradead.org
X-Gm-Message-State: AB4q+uFINSDxVcrZTlejm2585CVxHbr3qUO3ju6vaQBazp1AZ444i+b6
	HbQvpjalGpTetk89/c0N99BjxcmYWn10kx2t3ghsbdQ/S/LvQ+K+XPpj
X-Gm-Gg: AZFdTZewDrPLJlIcRYO6hTIiyz7Gd1zom2WXrfxSewispAk0TEbnDkhnp5WA1h+p9nb
	z9ZLYEfEzihClsCFJMkTrQlDubg6AotT4GbCimPNzbe5pzcRLOWIUHg3fOIhnQrI8T4xPC+zWsO
	ArH0hgzCzYeg9VW/2Uzu3aL75KtkWE9yc/VLqWOUjfSf4Z2tRNlpd1/kyP31JYSQB7rq1t77MCP
	Qsytk2gu+wXvyEfzP/0Lf2X6vQ2kBQd5AmUnhx/bb9QBknRf0XKOhwv8vW5aQWWLYNHWXdQ2imH
	Nm3fDOzw60wpdnTMRZsb5+zi86Mm2MqsdRbbSOXmEFLrP0UlrQOKFDa6EIB04bk8MJVOQ6zND4/
	wl9efKgsEsDPhR55qbCNBnQ2l8xajBSZ35KqUnPERlUkbRNpPg73PK4Lx0Mk/fkmZI+i3BspsOe
	ZDOKlHAnmMIW2rbOfJ43LXQiIPROHyOnZWFqHZeVoOmIV0FWcDNM/CDUAn/Ca7HVG/kjxEePobM
	f3Fhnno8OBoAiyZMtqWF/j1k9+EcUNu18Khr8K1AUoS3qdCtnNMC7X8wx11JLV1k/3aXAiQfBXv
	0aoCaqZqZQdKpsnBUqvBUx9rAhV0BrRxG5DghyoM0MNmanZavm6dFWux5MsKpzuwhfZf+wDIJRX
	P4qGY55YWjHH3IebJMrGpcUkXUmAQ8H5D1w+e+Spfk6CU3HHEt7SrjwZ4o22f8IirDUpezGcqUN
	3rRzF2u1UyhFVVaVLEWshdaR0GhWz64vq/fRo7qHr1kaRVRLIzwpqT3EoPNUumKZ8BRWKi8Z4Qi
	pCD
X-Received: by 2002:a05:6820:55da:10b0:725:fffe:8cee with SMTP id 006d021491bc7-73ac863dc7dmr12543721eaf.76.1798506101117;
        Mon, 28 Dec 2026 17:01:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:12 -0700
Subject: [PATCH v6 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-5-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170142_353271_DFC2B7AC 
X-CRM114-Status: GOOD (  21.92  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a proposed rate is rejected before the timer saves its divider,
ABORT can write a value left over from an earlier change. That changes
the frequency of the running clocksource although the clock stayed at
its old rate.

Reserve the notifier state after validating the divider. Write it
before a rate increase. On ABORT, undo the write only if this notifier
made it for the same change.

Another notifier can adjust an upstream divider in PRE, leaving the
timer input unchanged despite a faster parent. Remember the rate the
prescaler covers. If POST reports a different rate, restore the saved
prescaler for the original rate or calculate one for the actual rate.

Hardware reparenting can send POST without PRE. Calculate its prescaler
from the reported rate without using saved preparation state. Ignore
a nested POST while an enclosing change still owns the preparation.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
---
 drivers/clocksource/arm_global_timer.c | 93 +++++++++++++++++++---------------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..237660661116 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,7 +50,9 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
-static u32 gt_psv_new, gt_psv_bck;
+static struct clk_notifier_guard gt_clk_guard;
+static unsigned long gt_old_rate, gt_prescaler_rate;
+static u32 gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
 static struct clock_event_device __percpu *gt_evt;
@@ -278,60 +280,71 @@ static int __init gt_clocksource_init(unsigned int psv)
 	return clocksource_register_hz(&gt_clocksource, gt_target_rate);
 }
 
+static int gt_calc_presc(unsigned long rate)
+{
+	unsigned long div;
+
+	if (!gt_target_rate)
+		return -EINVAL;
+
+	div = DIV_ROUND_CLOSEST(rate, gt_target_rate);
+	if (!div || div - 1 > FIELD_MAX(GT_CONTROL_PRESCALER_MASK) ||
+	    abs_diff(gt_target_rate, rate / div) > MAX_F_ERR)
+		return -EINVAL;
+
+	return div - 1;
+}
+
 static int gt_clk_rate_change_cb(struct notifier_block *nb,
 				 unsigned long event, void *data)
 {
 	struct clk_notifier_data *ndata = data;
+	unsigned long rate;
+	int psv;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		unsigned long psv;
-
-		psv = DIV_ROUND_CLOSEST(ndata->new_rate, gt_target_rate);
-		if (!psv ||
-		    abs(gt_target_rate - (ndata->new_rate / psv)) > MAX_F_ERR)
+		psv = gt_calc_presc(ndata->new_rate);
+		if (psv < 0 || !clk_notifier_prepare(&gt_clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		psv--;
-
-		/* prescaler within legal range? */
-		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
-			return NOTIFY_BAD;
+		/* Increase the divisor before the clock speeds up. */
+		gt_old_rate = ndata->old_rate;
+		gt_prescaler_rate = max(gt_old_rate, ndata->new_rate);
+		if (gt_prescaler_rate != gt_old_rate) {
+			gt_psv_bck = gt_read_presc();
+			gt_write_presc(psv);
+		}
+		break;
 
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		gt_psv_bck = gt_read_presc();
-		gt_psv_new = psv;
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+	case POST_RATE_CHANGE:
+		if (clk_notifier_complete(&gt_clk_guard, ndata)) {
+			/* POST reports the actual rate, which can differ from PRE. */
+			if (ndata->new_rate == gt_prescaler_rate)
+				break;
+			if (ndata->new_rate == gt_old_rate) {
+				gt_write_presc(gt_psv_bck);
+				break;
+			}
+		} else if (clk_notifier_is_prepared(&gt_clk_guard, ndata)) {
+			/* A nested POST must not consume the enclosing preparation. */
 			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
+		}
+
+		/* Hardware reparenting can also send POST without PRE. */
+		rate = ndata->new_rate;
+		psv = gt_calc_presc(rate);
+		if (psv < 0) {
+			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
 		gt_write_presc(psv);
 		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		gt_write_presc(gt_psv_new);
-		break;
-
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* restore original register value */
-		gt_write_presc(gt_psv_bck);
+		if (clk_notifier_complete(&gt_clk_guard, ndata) &&
+		    gt_prescaler_rate != gt_old_rate)
+			gt_write_presc(gt_psv_bck);
 		break;
-	default:
-		return NOTIFY_DONE;
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0


