Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5A460A2621
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RtDVZCv7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFjPf8Qy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=; b=RtDVZCv7l67fb7
	BkWKJekaNRIWC7yKEEEe6b4iW6ZbFk+2KKzDlN3/EpjxKo7HaJevvVA6Qpd3QSPcRbAjdnHOUd6kC
	UbAVWnh25T87KpmuGanaQQ9KW38iau7/xF2FbypLvuWwhhjloGbqJaQS8yx91sbhnTWGQNGasimSy
	sXS2ZALKbe7XPNCXY1JzWvETWpmyRyG0JfaOk3GnldDSmsBESE7uLD5tT/BXHftMCUjf/Qz7FF1mw
	AOYQdV6b8wWN0/QTDLJ6v+oMXRBLSRRZx2/o9NTb6tuuK46DjHhwp10dckHjh7bPACgi8q7y0UL9K
	qKWAesX1WOTQORLJxUCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37o-00000005OE0-2hcm;
	Sat, 19 Dec 2026 22:42:00 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37i-00000005O94-2D0z
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:41:57 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-46556b9e02cso1490152fac.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720113; x=1798324913; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=VFjPf8Qy4wckkV2c3WGkMCn63ppscidSjDWeMV/WQnj44NOwIYoaPAaYobEUTj3BIF
         MmX8Xg23Hf0r/Omn4C/XCsLK3kdocO3XoYS9jkmGc/40LDveaSiwZoVCRECEo/lsKnei
         NVYZsnTC8YhU1J466Hay5/PwwCPYLrIbjsJEtKe7ZNDSsnYmKbtvTMvf2sdQrh+OlAQd
         GYQe/VVl8cmHkHaDckbpAV7JyRCLvXg6f8rgDwefkWgRHhhnFESgDWcy4De2ctBfS75E
         pczMRPTrHb0lSiRSw5uBICdYE0Ev1+P/eEv+DNihewxO5dFW7sLXl50NLZZVyFM2dFoN
         VibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720113; x=1798324913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=e6tOuuyPVTynWRR3de6D3RqKoRxpDPTJTS1j/qjMNvzy63JpUu9Af1JRJ+lAy0aWkC
         7zizsP2zyCunHXhVnzh6cbkBq29u+UkD3TjjfXDyG+qIrY1/0y98DWbGPbCxbdUroPK9
         8eRuDgupRpPMlDJqOtEQeYMaQ7FtcujxIkxKVekAIV6QQMEEOUIG3xGO6X9hKCuPTAc0
         8K9tYSNXTSHWeJE8b2q0xiyJ3gCaGShxUqcnN7GLhh7TEnrmHcOLuSVr7a4f+vGu7MZY
         5MHa+XZCHqcg3Fu4MMblf/ijoeayt69hRkjpKyWSfefls+ZZWVtZni4rvpXaIcy9Iv5F
         kS8Q==
X-Forwarded-Encrypted: i=1; AL+hErHwMsJPGPhC+vmy1ch1ZudDgv7T61xUL9RUwWr6K5qT3k1yk5f4+ik4iXI4lcrO8AcJtnf8iCzEsmWKT5k4J27N@lists.infradead.org
X-Gm-Message-State: AB4q+uHxWPXrwQsLjw+LF5EF6/MgpqxaFfTNvpXGR0rvItFNY/j+Vv9t
	/JtraDjLEfgvGk2MZ7/e6yKcbiAMJdAEX1ZIRobS60t69h0N/0oozkaQ
X-Gm-Gg: AZFdTZe/gli3N6YwQDnjqlNZiUSzNQTcqSQd46gDMY1nkOd19CuweZm+442Lq8XEeSg
	7RS/UFrvbrfHsK/0q7DP0ME2MYlNmcYMh+HgSMP28mm7zBVPq/kTzjg5D6v6Dg9y9Qoztli1pZU
	4EdB5NGPJ3SquCJU07HYSHNKkrcxQFxExh4KZcfBE9Fkj8nDBUVmP0WqjRTlv/ZaH/h1bDpEcFx
	GbNChkxCECrxPbMkqKvuc6BygE07k9Psn11SZ4fZaq21LINdxqEUl8J8O1CjPjR4N1/pAknfw0U
	TUSJlQq0Nu7Jpq9YvmIpz6lO5fAMPuKvQ5X4x9HVmE2edhAVoUpjGorqnFSqv5g+ypUiX5Z1rI8
	DJxk8gkNR58yV22QISEGtrLs0PtGYMQyMDWu7fTKIyGPQBmhGK6NBYpiq87sSydvO0Nw6ow5vUh
	XDYpkj0l3oWpGAaMsKbBJ6tR9UEdWWeUPkJRtVmdAaz89JzFrsZ11RZ03QfOq6F4YJc/LM2XqpD
	VQIXLHnkuJ8LPk9vlbyBeySl5DIochGEJVoRaG0mOJ8Eb9uRQGrd1amhGFOn0470Sv4M3u2AREV
	ve9NiWDn8lO0unv8ZiPDDTlrO44EeNcvwUR1zpXkWzoM5pWDjTMlXY9qHWHMTlK6Ia5gwkUWe/L
	cmToB5T3hcvztmDhi3YJKM1cBO4+E6covZATdl2Et0MFEmgcDvewoxf6TGzCkLWkAaQIP7rTmi3
	lXTAYvdRTwXHLqsKwxne33H50J9JHMaV/jWCs5MCF0ru1ULgIVpJLcKfl2UWaujCdnFUp9nvXcN
	pl8
X-Received: by 2002:a05:6870:b3e4:b0:467:e082:b93c with SMTP id 586e51a60fabf-5110f91989cmr2698473fac.2.1797720113429;
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:37 -0700
Subject: [PATCH v5 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-6-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_144154_704844_16B45259 
X-CRM114-Status: GOOD (  22.39  )
X-Spam-Score: -1.8 (-)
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

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the original control register
and input rate once this notifier has reserved the change. Restore the
register on ABORT only if that PRE wrote the prescaler.

If another notifier compensates for a faster parent, the resulting
input rate can differ from the proposal. On a matching POST, use the
original rate and prescaler to scale to the actual input rate. Restore
the saved register directly if the input stayed at its old rate.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 135 ++++++++++++++------------------
 1 file changed, 60 insertions(+), 75 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..0e154ca1f998 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,8 +82,10 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	unsigned long		old_rate;
+	unsigned long		prescaler_rate;
 	u32			scale_clk_ctrl_reg_old;
-	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
 	struct clocksource	cs;
 };
@@ -234,6 +236,34 @@ static int ttc_resume(struct clock_event_device *evt)
 	return 0;
 }
 
+static int ttc_calc_clk_ctrl(unsigned long old_rate, unsigned long new_rate,
+			     u32 ctrl, u32 *new_ctrl)
+{
+	unsigned long low = min(old_rate, new_rate);
+	unsigned long high = max(old_rate, new_rate);
+	unsigned long factor;
+	u32 psv;
+
+	if (!low)
+		return -EINVAL;
+
+	factor = DIV_ROUND_CLOSEST(high, low);
+	if (!is_power_of_2(factor) || abs_diff(high, factor * low) > MAX_F_ERR)
+		return -EINVAL;
+
+	psv = (ctrl & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
+	if (new_rate < old_rate)
+		psv -= ilog2(factor);
+	else
+		psv += ilog2(factor);
+
+	if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		return -EINVAL;
+
+	*new_ctrl = (ctrl & ~TTC_CLK_CNTRL_PSV_MASK) | (psv << TTC_CLK_CNTRL_PSV_SHIFT);
+	return 0;
+}
+
 static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		unsigned long event, void *data)
 {
@@ -241,88 +271,43 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	struct ttc_timer *ttc = to_ttc_timer(nb);
 	struct ttc_timer_clocksource *ttccs = container_of(ttc,
 			struct ttc_timer_clocksource, ttc);
+	unsigned long rate;
+	u32 ctrl, new_ctrl;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		u32 psv;
-		unsigned long factor, rate_low, rate_high;
-
-		if (ndata->new_rate > ndata->old_rate) {
-			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
-					ndata->old_rate);
-			rate_low = ndata->old_rate;
-			rate_high = ndata->new_rate;
-		} else {
-			factor = DIV_ROUND_CLOSEST(ndata->old_rate,
-					ndata->new_rate);
-			rate_low = ndata->new_rate;
-			rate_high = ndata->old_rate;
-		}
-
-		if (!is_power_of_2(factor))
-				return NOTIFY_BAD;
-
-		if (abs(rate_high - (factor * rate_low)) > MAX_F_ERR)
-			return NOTIFY_BAD;
-
-		factor = __ilog2_u32(factor);
-
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		ttccs->scale_clk_ctrl_reg_old =
-			readl_relaxed(ttccs->ttc.base_addr +
-			TTC_CLK_CNTRL_OFFSET);
-
-		psv = (ttccs->scale_clk_ctrl_reg_old &
-				TTC_CLK_CNTRL_PSV_MASK) >>
-				TTC_CLK_CNTRL_PSV_SHIFT;
-		if (ndata->new_rate < ndata->old_rate)
-			psv -= factor;
-		else
-			psv += factor;
-
-		/* prescaler within legal range? */
-		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		ctrl = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		if (ttc_calc_clk_ctrl(ndata->old_rate, ndata->new_rate, ctrl, &new_ctrl) ||
+		    !clk_notifier_prepare(&ttccs->clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
-
-
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
+		ttccs->old_rate = ndata->old_rate;
+		ttccs->scale_clk_ctrl_reg_old = ctrl;
+		ttccs->prescaler_rate = max(ndata->old_rate, ndata->new_rate);
+		/* Increase the divisor before the clock speeds up. */
+		if (ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
 		break;
 
+	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata))
+			return NOTIFY_DONE;
 
-		/* restore original register value */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		fallthrough;
-	default:
-		return NOTIFY_DONE;
+		rate = event == POST_RATE_CHANGE ? ndata->new_rate : ttccs->old_rate;
+		if (rate == ttccs->prescaler_rate)
+			break;
+
+		/* Scale from the original prescaler, not the one installed by PRE. */
+		ctrl = ttccs->scale_clk_ctrl_reg_old;
+		if (rate == ttccs->old_rate) {
+			new_ctrl = ctrl;
+		} else if (ttc_calc_clk_ctrl(ttccs->old_rate, rate, ctrl, &new_ctrl)) {
+			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
+		writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	}
 
 	return NOTIFY_DONE;
@@ -339,6 +324,7 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 		return -ENOMEM;
 
 	ttccs->ttc.clk = clk;
+	ttccs->ttc.base_addr = base;
 
 	err = clk_prepare_enable(ttccs->ttc.clk);
 	if (err) {
@@ -357,7 +343,6 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 	if (err)
 		pr_warn("Unable to register clock notifier.\n");
 
-	ttccs->ttc.base_addr = base;
 	ttccs->cs.name = "ttc_clocksource";
 	ttccs->cs.rating = 200;
 	ttccs->cs.read = __ttc_clocksource_read;

-- 
2.53.0


