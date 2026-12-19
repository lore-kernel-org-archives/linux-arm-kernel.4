Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BAB606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eENEh+DK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohWqohGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=; b=eENEh+DKeCHAsT
	Y2GDt/flplI/eQpu/4mEqbLAfUFDyssoYnT49HdcTwtLKrJedlueHguyZm+eYNp/cyuXAOmwOkZNf
	41ADMCuIyHQGClqLnPHUfPEKhoJ9C3jh2TtR9LD4EXeYWQeD4Cw0A9W8by79i3sXnzvsPqKD90z86
	0gQBO1o2mkbn0eLI/KY6TB3TBWfy0CoRrqRy1hhk8RHhY+4fBdt5cenMQ0PSzGvhHRa85+IQE6ugT
	wU9L+jlMJKVN6XfKmFvUNwEC7Cb6lQHOYJerLh+WzFSidLy4HU/BvYoEwBdYF+fHYmHB1fBWDHNNa
	F4ISl95MrBPFP/XRUqMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37o-00000005ODn-27DM;
	Sat, 19 Dec 2026 22:42:00 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37h-00000005O8L-1gid
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:41:54 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1896050eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720112; x=1798324912; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=;
        b=ohWqohGrWatw20g2/xnF/9TsWsJUK+Awbw4TZMD3rCdb/NixjrwuPgRZN4nNKLD0VG
         p4uz744UeICW4Te+PsZ5bc7ixgBBoPBhJhnlPFQ0RTbTa8ZDYW8DCiKli7XDMjtSBidE
         ar6iyeLja44SSRwD9LGwp6MMuo6f2A3y8T3LluqJ3n6Sel6fgEE/0+cFzL8Cs6+48uKS
         Y8Vu6mcXM50OOiSnrouc3Ujq9LkruQJWRGj/iIYb0QB/mZMWsHvJG38M6WYYjvEdPnMH
         Q7HyZSBe2hn3nmJl/le/ccD8gSWZlz8XALlKt/1yXMdvavpCCkem7CMtNoXkq4aNhwBt
         dCJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720112; x=1798324912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KwltrpDSc2lz2SaAQUgBFGn+E/a15BxXf2Fd77n9U0=;
        b=2XVfoUdVnFZo2giUG7aWTcGpWk4c+/3Hal6mJQH9cWy/QJUJpnAFfGJtZVmZKrEl9c
         6uWEEkcVZl4rQo7eRZnhXrqiZWx8ScWKwe1quQgnkgb/g/oeGHQ4N3Eo57Eo71tN7wiV
         tNj+t73aO89ygr2mz7YkaY4fPwYU57qNvLX08Tg9hFYdZhdhARz3WtM6fKYlce8waKrX
         OzAU6xh6Be7M0wDp7SFrST1KXT4qSZrM0Hgbh960FoHM/Naid1Teq1JeOXR4IS4nGhqG
         7KD05W5Qr45euyffhvVOYZT87UXXY1dkMt2x+nJGq6MGiNLr4NW3KJZc/gTiPzqn9TyX
         Uu/w==
X-Forwarded-Encrypted: i=1; AL+hErGSa1pC67nrZuhO8Qo5qzfKh32a0HIeIdlVYJu3fthxbG5RROnkioEYJkT4UDjOyd9AJvDnbqzjeAUxI7dEGitU@lists.infradead.org
X-Gm-Message-State: AB4q+uEw3YcjXZwCLHBvgqBBbqIhNzo+FGuP9jD3Vr+jTZcE6yWq0SDm
	lAqq37YvNhVOSihNP6YY/Ou5FI1C6YpV7arIfU3sH+Z0U0LT0OTkBpsO
X-Gm-Gg: AZFdTZfMnoo7yi0Ey9V3IPBI/jlvl8zN/HPn1URbYJ4+IzTo7mJAlxUPLsOeBTIQ4L1
	FhdhGPITsA8n9myiS7VUfPTDkogOPvUjWFR7YrrQlXmmLm0kJNq1BNChnHIWNbvjg1SAk8Vn3bt
	FTl+mH0Jzfxt7E8TWTZg8gUohhjmaQ+MWQgg5zFXWUxwgpryj4M/mNY1kPFf5Qf2tA3hILN60Ev
	S1nb93n1aLConmcY6RU0L2NATLjUpg5zW/aMJMDSbRTAXFDtob6tJyLIcepa6YWUXE3kJPrulQq
	yFKIHieKd/ZwsruRphZoX99rCPpqmk/KfDao0bBc+fUAqOjmIxheOHVJiE4fAfwLnovFViWeAri
	qv1aYXw1VTb05L/0LFxlmywE8H5WeCaWYAX4Mcwc7BqqQ2+DfIzTcMcYJOanpcDqRW+XKWq62kj
	UMUO+3PiH68j5vwvGgG/+uROngVACQeMkGX1kMFsfdUYNugz6bDsbMH7tbZVxMwwA/ZlcfHxM75
	WI3SCURWa4EjFfg6yjCXo+p+Y3minrENXX3AD+ZG8xyfAsUo2qldcvH93QN6mjggSqQn6qgpx63
	/qdjxavcIofQ3DRyaSACKnmdXf+af65MyXXYlh3d35sLnQBkp0Bs4k53cYGJGJPyBDMB/XNbdb4
	cSeW/Jbi6pYn7g5UPKeZ3wdEUj4SmsczLH369xU87HL7M/JdtqXK458wS7xDrpPqJo7K/vrps1D
	YijkiYLHEgT0wwhV8LNHkAowDLJCGG7NISmtfyAhOsOXRwRS8gZ2nHanbnGGiOtxD/teeMVaJkt
	rDe
X-Received: by 2002:a05:6820:6ad0:b0:71a:fdba:b5c with SMTP id 006d021491bc7-72ec8953c97mr1749878eaf.53.1797720112310;
        Sat, 19 Dec 2026 14:41:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:36 -0700
Subject: [PATCH v5 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-5-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_144153_459864_40AEC077 
X-CRM114-Status: GOOD (  21.00  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 88 ++++++++++++++++++----------------
 1 file changed, 47 insertions(+), 41 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..0b36c43fbdda 100644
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
@@ -278,60 +280,64 @@ static int __init gt_clocksource_init(unsigned int psv)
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
-			return NOTIFY_BAD;
-
-		psv--;
-
-		/* prescaler within legal range? */
-		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
+		psv = gt_calc_presc(ndata->new_rate);
+		if (psv < 0 || !clk_notifier_prepare(&gt_clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		gt_psv_bck = gt_read_presc();
-		gt_psv_new = psv;
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
-		gt_write_presc(psv);
-		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		gt_write_presc(gt_psv_new);
+		/* Increase the divisor before the clock speeds up. */
+		gt_old_rate = ndata->old_rate;
+		gt_prescaler_rate = max(gt_old_rate, ndata->new_rate);
+		if (gt_prescaler_rate != gt_old_rate) {
+			gt_psv_bck = gt_read_presc();
+			gt_write_presc(psv);
+		}
 		break;
 
+	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
+		if (!clk_notifier_complete(&gt_clk_guard, ndata))
+			return NOTIFY_DONE;
 
-		/* restore original register value */
-		gt_write_presc(gt_psv_bck);
+		/* POST reports the actual rate, which can differ from PRE. */
+		rate = event == POST_RATE_CHANGE ? ndata->new_rate : gt_old_rate;
+		if (rate == gt_prescaler_rate)
+			break;
+		if (rate == gt_old_rate) {
+			gt_write_presc(gt_psv_bck);
+			break;
+		}
+
+		psv = gt_calc_presc(rate);
+		if (psv < 0) {
+			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
+		gt_write_presc(psv);
 		break;
-	default:
-		return NOTIFY_DONE;
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0


