Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F4260A382A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pR5z2KBs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFrLnpIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=; b=pR5z2KBs+ne2I3
	cBv6GElCIhOBqUIOtSLdvbDpuBrNCPCDggZotyTpF17jTda+ULlRDoTiCtCAHLWjPNoyOcDQ0ffln
	myMGPcU3g2SU3qE3hdBCBdULogyB2Do/yb79zoWTvcOkHSghbXVC3LD2bcbGEQnywVlAGQngw/wvN
	7zaF981XgEUvnoW67BWstWNTsJtimPtuGi+/RAKZZzgvtQglqA/q4Xb28Yj8MKWzpWiVBhYHbSfT0
	tKpSiHjSZHQJBLBXLdvw1uZg5n6092GL1w7yqdOkfkjvE4slBOR5NSLaFzczhLxp6lGbOSR0yTfoB
	BknnJU7Bpk2TpQ2zQ7KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qv-00000006iAZ-2HY2;
	Thu, 31 Dec 2026 00:54:21 +0000
Received: from mail-oi1-x22f.google.com ([2607:f8b0:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qk-00000006i1n-3rke
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:12 +0000
Received: by mail-oi1-x22f.google.com with SMTP id 5614622812f47-586294eefacso3054954b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678450; x=1799283250; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=YFrLnpIm2DZgM17+rXaEh60w9pRs4W1puqr1spBAIRn9KySb7jebGkQdR2ZNZmFT9P
         sB1De24aruUfF+QQqyEB6xHUouZNsHhh/fSjDFQuHxs92c76YPLv7SCmurt11B2Bz3ra
         8kL2CvaW3kMBxmbODiSQAjYwcUVT+Fd9fFh3yiFCsfR7ge5DeT0zhfHBlxgkuhJgCBdW
         +8TKatnwWxoWS+L0FdbZ9dmyC5yV37SuqgSvO4CXZeNWpj+ew6664sj/6946nEbjW41h
         Xmzr6RQ1JsDXkerE6V4AVjXv96+xi49ebWVf3GYIWz9drN7IQaM0RCcH9lCjaGozJt9D
         XJ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678450; x=1799283250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=2xcXnje8lON3FxwMsSO2dNb9V4R6+gol6gkU7X4XfPCRAzkDDFQBHFVM8b7LhOpnTi
         KV8sJUX49uIAsP68YjCfkPiYtKNjZDwQYrPflOwOO3ptqaSA1YwZVMObLfc8XhjYnRpw
         5hww9qRwP3c1XSjEJ6hV4anGzdSEcWFYUo7GzSj3p6FSOkoVv5BuxV+atQfwJ2xKkBVL
         zxDi3QaL/Pf/oDjrs08vp0w0Ez60rjQMiJ26/4EDOLJTlc59TTuCcsHcxhyYLxM7JIkA
         SWqowPj5YykQ35yHX4FNrsnJk9eWA2WR9ujlfhPlddFK6swFrJ0B9fi8wLrk55UoUUgC
         Sx0Q==
X-Forwarded-Encrypted: i=1; AL+hErHiz+V3QTVD1YhEWONx9MJ1uex9vxer3GtxpoX4c7keHN/V90YEyNCTXGxwVq8zNFXf1GQZGRcLZ0huwZU0R5Tf@lists.infradead.org
X-Gm-Message-State: AB4q+uHHeHB2uWDcUXfwkg8XtjVdj3xMIFyq4PFIeYyhVmaMjjHVm/8N
	tH/iOGITYlPXL8ApLB+kDWzdiJ/C/msK22qqkm75rWrLTK/Z+2eVQJN5
X-Gm-Gg: AZFdTZc7JBCcBAuL7J321G2UmUf8gKEgeQ4GIygQWc/HCgP5UB5j5g3cn9SAGeamYNI
	R4c1HQrWWdDJe5tvhmoa8YieAwaU07iSckgoKQvHyi7xRH0e9HuoVorBBadVLMz6sbdOVSIL8g4
	+XsSKHf3hR9Eqfw4vMgW73WfrhkMaLl/hggtsLZRegwJIriZyteL+ohLut4EclwRBu2a81YIcI2
	x7ZBDSRiokeN0aDCMPV1UhI/22r890ZaD6pgwkPzPhpG0NiITJlSxrF4eF9inZuXGdvV/Q/lVEr
	50iLaF9sB0jE4doKX1ymiUAMnVnXal+LL/YyKrJKc+fhb30W+ohDyrzF/z2vXcCgY3qGMQ755ds
	WGQX/zYeXvx0uwhlIGD0UAfOPNFBAFhWitdsvNjIc3B/vh33ID5hpRHKDcP9cfPborK9bwgbJ+w
	nse5M2OIcUFFhtr4hTcXqlXwi4QHPzCJ/n2jrVCAxnszCUL6mL0JMQwcQzjiZg4BJA7eJPsRhFt
	39wILEjP1BfAAWNWA9Qyh/ytiIbNylVcMUEnuym8vLm+HeTPi8KDcEU8Rz6eaNHS9/EmrFfc6xY
	I5adjFeUqvMmZe54BDawK8Tutn5uLD1Fdmuo/4UKA33EQw+LvzU1SXaWpEs/zNADaV6QDiTEqmQ
	sKY8leUbIIzQNkP1PvaJTPKBuvJV9MbCfmz56Ykz0xqtDxafP6d3lgFFQHalJD8dRj/aURUOl0M
	melhTGScXYCbZFBM1Y35np0rJvtlLiEd1KStQbKSuLFYLhamYHDZiOFK2cIXYsZUsgLcS3RyHV/
	yIL
X-Received: by 2002:a05:6808:23ca:b0:594:56d0:7b32 with SMTP id 5614622812f47-59456d08042mr9258311b6e.26.1798678449837;
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:32 -0700
Subject: [PATCH v7 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-5-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165410_976292_DB927163 
X-CRM114-Status: GOOD (  21.41  )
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


