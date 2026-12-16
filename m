Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1050B606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtRkoKTb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5oC6DD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=; b=YtRkoKTbXGLs5k
	54h3tbu1NmR+8/rUGkKX836Kd0F5gsD+MZSMq2TchPaSFoRbCUnCftbFlDSpzuQlRpVpKOwZth7Kj
	O4LUhkPbaYWdwCLDqKGVgH6sy/kNytGPs1o7RooBngIl65sjYnN4zrvs8bJ98I+ZzxV3QXW2Yrv7m
	317YmDLQQ+zkihUuqAJV7uZLDYYwn1Qawv8JtZgshluyphrhIGB/TPiDq3XKRyi8CABExuZnXAD3v
	TchZXPreveKdcVzirnmer4G6fNbLLQbY+reXJS1+YvQWK6808oxzBJ952kys1WQfDEdaQHU0mlYHD
	GVjPgufWZTQIOPpFEN4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZX-0000000C1C8-0MPq;
	Wed, 16 Dec 2026 01:12:48 +0000
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZO-0000000C15e-21pU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:39 +0000
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-57ed36fe5eeso853459b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383557; x=1797988357; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=q5oC6DD3SS36bJ3FL6mrfF4UZVekdodjwz0GQN2cpfJWcPP/IIrKATmC6Cmdk0OwBZ
         pXe4fXrhgZY1McUkCe4qlvr5PCJqMTs0yQ+Z/OjsM97y9iEFR7k2OUyFx7giqSIRc/EB
         tsM0k8qiSZS18rdKhAoiU8i02GZmBRdX0K1+7Go4u7LI0K4//IAC9DiJrU5Bl3T57LjO
         kcKEtjgYPK7aungwjKxqwNsLvCm5hcpr41D8jJr8jHTf84KpYb/hWGVLvzkHs3nxawzT
         JNpDNw/yDtd/zA5JIM7HtDghU4vhZpFGkiJNS3ztlDPNFGZF7/NgXTo6C0XVzwdpIhTu
         uf1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383557; x=1797988357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=uxCS6WpfwRXk+4D91OCN9Py3Ksgrz7Ga6p9snbBM4BO4qDHPS6Yqsiug2oJ2zocvCm
         L/tPPpYPoVXku/WF+p0qpqD05L8n7uuZSbejZHGwNaluK+VuKic+UR3frPhqm/ZNMRLr
         VJ5CkDuPSp3keRuQmYNjXqKutfly+M0yPuY+D77CA7r/fzX8gcArWXSgV4/wDYqo3IMS
         UjwIDgwoxWOldQwfrtyXDH9mzM3yICjiKRtEJdDJnSVA36TabIP6cthf+o9SKxL/xFfC
         UVzN6z3uQqHt/hJ4ZAxlAc7BXyVcHNIvPkc5JkwUpdavpmk0UeL74xaiMxs84B/CREth
         vRHw==
X-Forwarded-Encrypted: i=1; AL+hErFuvFr9+cEtak02WL3N2IjXM7aKqsF7HcBJTqtf52dBbj+N+cZzzQoaFzaQSNc2SH3Tw+b8K4mRD1cZ9e7xsaN4@lists.infradead.org
X-Gm-Message-State: AB4q+uGxKZ9S9IXyNUsrTfVuyCd7XNII9ICiY3Ex9YbHEmAWqzidUUm3
	aoOleRwz0peAfuyDudfnYXl4Xv5H+p7dIuRliRqMy2GjqzpymUA1B9Ah
X-Gm-Gg: AZFdTZfZWbqT85qkY6UiJJDfDzJaqZDh65nzp7+tlqfiifl+oZ+fSmfHzEKU+1nBXuE
	fCQHQctZ1rp35dyfq7jDWi7Fy3rDmd3Na8QZaFSM3MExbs9dVBP3WqhTWf9TtI5GWyounT8qfH/
	tfj0udNwWFAEh8N9MQnYSYbB6aq2+Pw9UcU3h/7x3zCLnCBJd8WDDBqIFL//iZeA4LRLOaiPRPm
	wa7kF6S/DimVXDXmCcF0VO4IwCJDk2bDfz0Vi91I3H8jglPM1OB7wdZpEdlF7HXd6fVbUj6H6oL
	Q9SHKucw4ut8HBwFM5s7j0jAlD8QJ0J6ARrVUS9botl1VcUXG3+pTXaPVo29wHN9ds6qQu2B6f6
	jX4MnMOsQIbOK/qXZQsokD/JR/R+c90h9FeIyjTywmLeVAGYr6ZWdlMYs55cEWmUVdSiiotrkWx
	ZmlmZR140/9FaSaX7sh6sFsaxtRk5A6HIuyv7/QFKZ/xIRyYnh1yIodWynJWblCzMzH3eIxuSVE
	SrHHFzDiymn4ZXdgNOyV9tJ86zbL4mwt5IIxEHw9B52tZAEYBON7QfyXp4E4LDa4T2a706dG5CA
	s3EV7sLil4EuCI9CkiuPqzAenvjtS/q3rhFJtuShW/ZCElbQpzcjA6FuUPGiKreWnjxIqtJAV/U
	e8usfLVaQ8eQM0+vFlyti6n2VmxKrtnMrdnw3ZHZRAdqEldlzOh4t16zpYS6v1yMZ+8Hbz+7cfS
	xf9b5+F0Jtz7+DyQ3QCDEkREZnPgAYV4xzttKHENZFXbXjegwpKXLChebm+Bo9oyHqePL8VBusb
	I63O6sm535m9Pq0q0YV9RIz
X-Received: by 2002:a05:6808:10d3:b0:4c4:a240:9c3a with SMTP id 5614622812f47-582422f1b7amr734165b6e.4.1797383557277;
        Tue, 15 Dec 2026 17:12:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:17 -0700
Subject: [PATCH v4 06/20] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-6-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171238_566862_470FAD1C 
X-CRM114-Status: GOOD (  17.55  )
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

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the old and new settings only
once this notifier has reserved the change; restore on ABORT only if
that PRE wrote the prescaler.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 36 ++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..16ef62275787 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,6 +82,8 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	bool			prescaler_changed;
 	u32			scale_clk_ctrl_reg_old;
 	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
@@ -245,9 +247,12 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
-		u32 psv;
+		u32 ctrl_reg, psv;
 		unsigned long factor, rate_low, rate_high;
 
+		if (!ndata->old_rate || !ndata->new_rate)
+			return NOTIFY_BAD;
+
 		if (ndata->new_rate > ndata->old_rate) {
 			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
 					ndata->old_rate);
@@ -268,17 +273,9 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 		factor = __ilog2_u32(factor);
 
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
+		ctrl_reg = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+
+		psv = (ctrl_reg & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
 		if (ndata->new_rate < ndata->old_rate)
 			psv -= factor;
 		else
@@ -288,13 +285,16 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		if (!clk_notifier_prepare(&ttccs->clk_guard, ndata))
+			return NOTIFY_BAD;
 
+		ttccs->scale_clk_ctrl_reg_old = ctrl_reg;
+		ttccs->scale_clk_ctrl_reg_new = ctrl_reg & ~TTC_CLK_CNTRL_PSV_MASK;
+		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		ttccs->prescaler_changed = ndata->new_rate >= ndata->old_rate;
 
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!ttccs->prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -304,7 +304,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -314,7 +314,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || !ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0


