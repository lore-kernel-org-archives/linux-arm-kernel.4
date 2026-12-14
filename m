Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385ED60A6F78
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=juSk+G59;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NGzZDtYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=; b=juSk+G59h+al5h
	3WnpBHtsSZng/fbncr1SSs9jteitoh0Zko3SzdCq8CaJKBhoLMA7DWzAQJSv6OcQ1lSb5tAejXC5j
	szq7Oyg/eKwk2fX4a1wcTWc6ZvmLthIgD1535nrtTT+cn+aQ6HKwLUUzKoQqFA2BLql8+L9jqY6lM
	YNune7Yf9XW83VPWaCxN6u0gfI1+CHK5BAt8xGPxMFnZjls+KCL0DXdRNYHnhI8eUigJK0Q/deZfR
	f6umHJOxzD7MbD3r0GHJNrhoPoRvU0j1y2O/ewyhDMW3s5Vo9i9ODsesbJVV4AtLoekEoWgPF/aAj
	8z06HP5brdhGx+/gDosA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdF-000000060oo-0FwE;
	Mon, 14 Dec 2026 02:17:41 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdA-000000060l8-2en4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:38 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-862b98b2e47so1260325a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214655; x=1797819455; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=NGzZDtYLrKlcPSMQMqVL26dEOCupqNt2fzIs2qo0dLYOw7FGDT9QN5FnHoiS/7mHT6
         Xuvi0RREc8luw4XoA6P5c9jEsCcIKHlFnFBcLP1vgUzpDoG68u4TyHwIJ2M7uLDWzXBH
         0OERnptEXStLKodZXriZq9MFntF+kKFRxj+6URGfg4Bs7Q6KzjagEyGC9BLNSwLisw8q
         239VS3AChd9CTlMvhgTslV8VtbpB0beh4Z7S7OAyl6jVGyTb3YI+bRs+xXinrwtReZWC
         nkx4RfsEfSnRd8A8BS6Uxo+NPC+oZWxnDxeKyyhTnBgKL35zTPLzB2Ew7z6TZizRxBqR
         1XWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214655; x=1797819455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=bLNhfdpamBrOG5tnLc2RXL9Hh71xRxyw/8M3MQoaarI3whF5/BxEObj3VWJ+Wzw2mp
         2z146mjPpM0vNgBfm3ZZU927/YxJbvoKBn1ZgbDXUl6uDYlv1JXIQVoAVNPqeTB9SWW8
         +K4ClDuuiyEIBYWQ+cAsum0pNWnQ2saROUoOGvSxGDqayEjol62FNVvhb0r0Et4v0tSV
         sX0X22LVF4GF6CRXrhdi2V5EFFZIxlnzmcGWhfaNmfCi65uBhfx2VjzaoF1fW83lcA+0
         bjIUs4eOO4AyEW8MMwK4A1KPT2BXhIsquELYqcO8a91L2cBR8P9jcDy4VX2abPYcsbF7
         yzkw==
X-Forwarded-Encrypted: i=1; AL+hErG97PrGPgTxx6y+oQdpGOdJrUSwppR7KZOxmcL4/WDHylU/501e9soLE4HgZXtoNtMxaaDaefosgtrC8O2aKyQE@lists.infradead.org
X-Gm-Message-State: APuU4Z9/K6JAJrJT/vK1JB3TmExhIOaLrsVUw87F4rFhCNoPKuLOH+Aa
	9nz5YrJOpplu3yg/Hmtv00Ek3sACfurdnAOTYYIF3y2idSy37AFzFFHX
X-Gm-Gg: AZFdTZdxLmz7sge++3RbjQmponi72Z31mik9tEz/72CcxEmSmf8Ciz9Df0TAYixA/8n
	quLOh02Z6ivPJTTfNn1+uMOygxWgetrX8MbfE8aGCZTUI/9aHiBhgpG6QaV0LVViE+SY/IKLkEO
	LRMS+TpRc1pwIv538Zc9IChm/2wUNgXtpM5CJJ3+thLS26CHwH2jLKTO82qav4S0r7+YhNVBlW3
	aXZ+EYu+kFmI471XvjW18uREKOUQQy+fjE2uDDTeVv2Oexd9Ocx01w3LhPiknWgLkZCJwY2oG1A
	FuUKZ/nyd0ShJ5g6ApFZBskjnClpiKA+C7gZepLRKYwElf+N5r/crGHxNRQ+ziwrvcLIZB69d4k
	Le05r98wzsXuWevOwYzf1ISFyltnkpMQlkoJl1YvUAft/X7AOjnLgJ3aYm0y+MoOiB/LLIGNFdC
	RKGNLO4wwIfuDIyzdlfG6Zh2HXuUCJGxqcK7wT4/JFoH1mccl8zgpqLc3QPeYGTPLz5/ZYwxnpm
	cxxv4PedZ9hs+5ib4FaHwSKdPr90RPpT/8msbqWH6vxYWbS3knysCagd9se3sjXwJGgquYS6RYq
	XZAyG6w7v/RDB5b8KN+A2PkMLqc5hu1teeTGeRSFJnq4C/HtDAOJYu5z7grxjBB0zx/tB1+b947
	IN+72p0qCEAz3QBg4UF2OdpPX17z/5FqzXqh9BwHFVCTFr8vtlLvJ9NkFWwpuYtoUsTLuORrpJ6
	Bgh/zQ8zUOnH1iRB11u6KJzgRi5DM16JNiq5ikFVetrgh7ATnpBV+w3LyMMB875yDVsdIegJwj4
	kI=
X-Received: by 2002:a05:6820:2915:b0:71a:e7ec:1cdb with SMTP id 006d021491bc7-71c5fc04656mr5259729eaf.47.1797214655513;
        Sun, 13 Dec 2026 18:17:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:05 -0700
Subject: [PATCH v3 06/19] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-6-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181736_698243_897F1462 
X-CRM114-Status: GOOD (  17.07  )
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


