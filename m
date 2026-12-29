Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF6B60A3835
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cNDqKYoR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3+sUUhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=; b=cNDqKYoRSbTrX4
	yvfE2d07ZAMwkDdWtpLgzgh3rhNvo6MBm1vy6M0Qdia3zTLaZTcOjNe6gms3Iyvt7Mnbvojxpa76A
	nOko+Sy4zkdPGN/lrl4w05nIXDDjMkbgDruIjeAbQowzZOO1r2xRzsrW1TGi1HRPofQrwtQCAbbzy
	AmBvPXRS+VD/8peMG+NCnLLdCIrMqbAqCX+YMKpi/ZL3ecPU9cwC+pKxwq35dXlxM6jrt9MVTCbzb
	O2Oupm8+Ucr1Y9JLy81x7wtAW2TlJyRwDgemQS3DqX+bnDIa9FwZqkDfLLiqjawK6WA2eG7dix8hr
	u5urAq8Jr5Fh3/e0gKrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb4-00000003DpW-15UU;
	Tue, 29 Dec 2026 01:01:50 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLax-00000003DkE-1VBD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:44 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-7321702c4f9so3211012eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506102; x=1799110902; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=A3+sUUhVtBBibjwpGpONq2LFSLdDJOPYmwm3m843Gb5WrBiLXi0d2uFt6eVYr506ri
         Xt0zoQyOH0sfNvx5McOiVEV5Xduk7R2vSD26TPI1Yzgr8MyFWczz5JV3M0YI43Ue7tFL
         9WGGv8uoUqgKs/HJ+pdikfAaDW+Sjub8iwwodDVuIFfI8XG1LnHPkcakDJFpUzQ7E0jk
         oU5C86jSalIeYOIAZgercpO31B/aXVdTFkOJeYbADJ7NuIhjcs+SKARjse8geBBPide9
         nNXg3ZNlUvXlWRIyT8bWEz9yW3FHqKX157eAp+tJVAeRKMvD2CK6MZVyxjjXOlGOtkhR
         ABDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506102; x=1799110902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YNilRa+FhA6u9f/vo6GZk5Y4vBCZ+BKcwGGHwoRcl4=;
        b=FS21id1UjDPEDoyhYPDwObxHg0ts4eSeRkziZyruiU60+uX2DU961SLALdc321Sg9o
         wqWwvic5fZCneAaMTlmPZIb78FvvYtrhDtICxw6n/qflV6fKwSDqKYfJLlg3f1te7eyC
         uHsyykcDkRO7QsQbDIzsaynqNVbrZAvRYchiafe+jRumf8I5N4VrA4UY/a7qG5zmB+z5
         9PjpFGShX3yql2hT0SIpeuYsyFnbfaEHJWw9CJZsDDCs/MWX/UnCTBzc4Pio8ep85YEX
         4aOkcY9xxCjjWp4QDQEYeK7SJSoaJ7KutZjFK3zye26RMKzn3ERxEfOV8/2g9hEZqkJW
         hyaQ==
X-Forwarded-Encrypted: i=1; AL+hErHeIB8s8Kw7uk6ylzSAm33YnrCgK6NE3GQrxE+M+GkSQXXiiVyJuybY11DtoYLEAWK3bCdjatZD6HeUd+ZxqGTg@lists.infradead.org
X-Gm-Message-State: AB4q+uHcdKAv31f6BbMsPBoE0XFtA+O+WWR5fV5uUA3ZQBCa3KNfDgZA
	KOQMaqIaW47/3jkrmdY/xAvKphmbTJTEMwieAQjcui3Toc56ASSHQy2P
X-Gm-Gg: AZFdTZenom8oiJo8N5MxWepvCbq2DWJ83Xn9kJyQXHXCuSmP22P3CBGtLrIQTxq4/bh
	dmDbVDkVJLglxDEZ0TlfnESsUChduhB1na7vDSfbQ6Y33UKwBDCm+bVa9X1MoQNtf9/o/RiD70F
	Y1a398y6EgSwBxUWQ3wuXZFlnSzh9eZUte1FpYv4l0XYOXPniJHY0VAxkj6AG0uJ/vQbXc40uKK
	BPmPEwUlXUi+DOhd+5bc6QpdCatZlNgT3/oNYETFKnOrTGj+eTMiF4zV7yVOAtGXhnO8snBaq41
	Rii9vRZKXLxi6y99BVT+E7TgjK5q/piLYuumI18ntHtY0SyvsDyGLURSamOtcqMOV2Eq1utqAD5
	BiYo6jVGo4UtebAEK3BRg1s6xypNsGhIMTfgWuEzhr7nptbp6UaDZzYP4AWdzi07cZnxkn/rJi/
	asNqIu2jnchr/IFXeIZKkUhnloOK0hDXmOhZ5Mhj/GcoBY/RyugZmhIEwFD5TbhdmxNKNQ/IXs3
	0krMW6RAozla8ndp7DFauYOrz14FrkZWj5GW62jqB7o+gvb9MRCZkmKhVbn/5aVmzJH3JI7ax9Y
	8Xnk5ZmlGdG7PvsvgTY1yq+J9PnG0lE2ch92wjsKF6FBRwROylHzNsInY/ybV5A7EwfkZYJDBLx
	yRMGL0ZffZs6YTc1PmyoAsI2mrIXYYCFYLHqP/1thwBCIYBqaImReqqEJyYA/PyB34IlmxM1eD6
	ZAgiTTpHNv8yiKIyUJao63hNY2zvOaPMvDvaqmg0KCohGYywIrEWL7A9+sXbNrms7SUmmIpROzM
	iBF
X-Received: by 2002:a05:6820:2221:b0:71b:7deb:6545 with SMTP id 006d021491bc7-73ac319571amr12729701eaf.15.1798506102196;
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:13 -0700
Subject: [PATCH v6 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-6-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170143_446918_78402493 
X-CRM114-Status: GOOD (  22.88  )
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

For a standalone POST after hardware reparenting, scale the live
prescaler using the old and new rates reported by that notification.
Ignore a nested POST while an enclosing preparation is outstanding.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: linux-arm-kernel@lists.infradead.org
---
 drivers/clocksource/timer-cadence-ttc.c | 144 ++++++++++++++++----------------
 1 file changed, 70 insertions(+), 74 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..d8873b598ac4 100644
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
@@ -241,88 +271,54 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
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
+		ttccs->old_rate = ndata->old_rate;
+		ttccs->scale_clk_ctrl_reg_old = ctrl;
+		ttccs->prescaler_rate = max(ndata->old_rate, ndata->new_rate);
+		/* Increase the divisor before the clock speeds up. */
+		if (ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
 		break;
-	}
+
 	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
+		if (clk_notifier_complete(&ttccs->clk_guard, ndata)) {
+			if (ndata->new_rate == ttccs->prescaler_rate)
+				break;
 
-		/* scale down: adjust divider now - after frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		break;
+			/* Scale from the original prescaler, not PRE's temporary one. */
+			rate = ttccs->old_rate;
+			ctrl = ttccs->scale_clk_ctrl_reg_old;
+		} else {
+			if (clk_notifier_is_prepared(&ttccs->clk_guard, ndata))
+				return NOTIFY_DONE;
+			/* Hardware reparenting can also send POST without PRE. */
+			rate = ndata->old_rate;
+			ctrl = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		}
 
+		if (ndata->new_rate == rate) {
+			new_ctrl = ctrl;
+		} else if (ttc_calc_clk_ctrl(rate, ndata->new_rate, ctrl, &new_ctrl)) {
+			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", ndata->new_rate);
+			break;
+		}
+		writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* restore original register value */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		fallthrough;
-	default:
-		return NOTIFY_DONE;
+		if (clk_notifier_complete(&ttccs->clk_guard, ndata) &&
+		    ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
+				       ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	}
 
 	return NOTIFY_DONE;
@@ -339,6 +335,7 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 		return -ENOMEM;
 
 	ttccs->ttc.clk = clk;
+	ttccs->ttc.base_addr = base;
 
 	err = clk_prepare_enable(ttccs->ttc.clk);
 	if (err) {
@@ -357,7 +354,6 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 	if (err)
 		pr_warn("Unable to register clock notifier.\n");
 
-	ttccs->ttc.base_addr = base;
 	ttccs->cs.name = "ttc_clocksource";
 	ttccs->cs.rating = 200;
 	ttccs->cs.read = __ttc_clocksource_read;

-- 
2.53.0


