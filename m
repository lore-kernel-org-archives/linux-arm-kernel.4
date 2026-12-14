Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C450460A6F7E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yaddgCva;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLNQ6kAO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=; b=yaddgCva1SO+3s
	1z0VAFes8qJse2gDlsqhdyLDW494sIH9AxgKQHqmIRvpatz42rgRwzlzOo/+56oA5AJrfRSJjOGvY
	O1UEgHp8qV2dpFa/o8qaRuuZC3G9Hfv656s/kHB0qI2Rc37MZjyXk9YMufJYNXE9sB81IdKRbxsaH
	NZNtttqB6Ydbc9DEMEhr9y4gP5qJH9EPxgiBWgizT7n60pqx7NH1kwpP4UnI6/5ffTEkJMGStyaB8
	2zxooW9klZxxiwJDOMH4x7OkdXdLBT59mGJgibY3GDvg4BvMXOH8nFYfewi1gh6ouokIxO2ukoKOg
	vzLYrK4LYuTxukE0CfEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdE-000000060od-3xEN;
	Mon, 14 Dec 2026 02:17:40 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvd9-000000060k0-1JLq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:36 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-475920b9ca2so931911fac.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214654; x=1797819454; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=VLNQ6kAOAiibsWQuR2d0+TY3OH2K1JZIaz6HxXZ+Q+B9AzNcAdwT8c6GYlFEIVHsnT
         yJzbZgKBkf3F6o1rnMxwe93fAQLUabPxjYzbEKAaO/41Ac6OyaX2SFlUYgV20gHJE8G8
         UU/jo1AG20UiLmrCoFyxYUYOyKnK+gEbkaI9aK09k4W5bgMpTx98x1k+hi750rYuZbDu
         nhIPREmc6cI9XRNiBtIEQY3M23dzv1UPy9kqZLCzh2kmZTmoJdOYwAivPa9Bmf6QulPC
         cYEpNuIFLbuGJaugln569GyLdNoFw5fY7NV32ZITiQ5K1e983Y+znSMASbawUSmIv4st
         k2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214654; x=1797819454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=IwSMDD9hXd1paNq3WAeYseEsePMnGXcQY0KsH46heqehPUWIHBIYZclPZlkiD1MzTs
         O1LBLkPBO57vhoqoof4oR3GtuUMn4pWURqfC8YELuBcsyRAJPFoJOBwZQtplipaRprQa
         rAyyfM1NYZSA/kKH5lYBRhxRS9fKiWxO0ETHBLGqFwtcwBZVYt9tUNO41yya7hBGRh2M
         urObEPx+RMWEZb0c1jMkN5tR/TD6ovNU7DbXunie4YRlpR4T60mLxktFsriN5vUf4UOx
         QIbTrwGxupz0S9gh0YwgXFD/4Iht/H0TTCgsaCdghr2CHHhrZ0457+NA8Fo34M+MeS7Y
         tTeA==
X-Forwarded-Encrypted: i=1; AL+hErE4PwttCZoc+4ttzqIIYikwBaNVPphtA+HhkA2VUyFzNummJ5Z67eMvaNQ5hVkAgAET8Ql5PVlPgjdzmNGLiNld@lists.infradead.org
X-Gm-Message-State: AB4q+uEazZgjH0TPXv8hLwILapqUy92vWXH+5xzKOhMJyZtrx1X3Ysdz
	r9ugJTZZaEAcGDwALoeGAAt6eYfEdRcR2TwF3q/NVIF8iOPsX9086pvE
X-Gm-Gg: AZFdTZfalvWNrMlX2t5y5vQIuiT3iEMZY8XWy6o45H6sMe6dw3Zci3ITCLRbI3xJofU
	kq7Tio+vQ5yrCgXfy8lhdh2vT47i3bqPxALsz2/gmwxyEATuLnR+QzleTNAe4r5U7g9ef6uielX
	tPmkSvT8vXUQRmnSLeAH9wuSgu84XTHA1VEKbCpxw47vF+Tsm8y2rgVIfTcTNkSsQr7W63OiISu
	FVgM6DptaJ26GJXUUSwmkyxMa2h4jFRBuUNYwY975HjGEcrTULLBBDH2ICeyQ9sUfqDiYu5//Iv
	SO7IvLMIablnfP1+H6morXT+CLDkqlgDPUrcjLq0L67c+Fmy1pMzDjoPM6bhECjTsVunEfkUciN
	YRWUNJcr4y3hbqjIg7Tfsy5xauOSdlDPLs5dQ0Dtd+WV6a1hqTShtcYfeltyYwnwCEPvDMKCzgv
	nL+2fLoicUn2eMomZaiTwmZ0zsV53m/bSFIfySOuqa6vfmbKv4fY7dietbUQEwGED6vxVvEileC
	euF5iDqFukcPbTe7qncfoDzO68Y0KeP/2RFuGvny/qWYC5KfNTfsxQqbdZUnf4BWHP80BrgjSPd
	RudEOg1B4iufm1cmhtmajSFeYGmKk5FixPvqWsnxKp91VhIYt1Fw0ffF+PdtBD42AgLHXaTBx2V
	Wx0qbr/CjMZNL32wye4TQOe+3XXBxES+08f2Kv8wT7bD0OQiimz0qBySLvINi6Rp139/xHlpTMn
	BEJ2QDxRrWdtv33g63a3BkxQ67SVBg4trCPbPjLeFOtGsoWGuU3UD2vCbz9bneLKSuXyTZJS3Lh
	20=
X-Received: by 2002:a05:6871:2b04:b0:49e:d4c:e6f0 with SMTP id 586e51a60fabf-4fe2c0ba955mr6117174fac.46.1797214654209;
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:04 -0700
Subject: [PATCH v3 05/19] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-5-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
X-CRM114-CacheID: sfid-20261213_181735_365496_D2DD7308 
X-CRM114-Status: GOOD (  16.28  )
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

Reserve the notifier state after validating the divider. Remember
whether PRE wrote it, and undo that write only for the same change.
Apply a deferred divider only on its matching POST.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..80ddd8856359 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,6 +50,8 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
+static struct clk_notifier_guard gt_clk_guard;
+static bool gt_prescaler_changed;
 static u32 gt_psv_new, gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
@@ -299,14 +301,18 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
 			return NOTIFY_BAD;
 
+		if (!clk_notifier_prepare(&gt_clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		/*
 		 * store timer clock ctrl register so we can restore it in case
 		 * of an abort.
 		 */
 		gt_psv_bck = gt_read_presc();
 		gt_psv_new = psv;
+		gt_prescaler_changed = ndata->new_rate >= ndata->old_rate;
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!gt_prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -315,7 +321,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -324,7 +330,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || !gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0


