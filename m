Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB1F606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VZbUIk0r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=theq7L4h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=; b=VZbUIk0ruWA5UZ
	iCPpmZMi512gtt9+4st3b+5OUAm0RwP9YyoYcTEuAJ/omO7qNQfKwVB0BknPV2U7gGZ0qU+vC3CAF
	NbWmj7WZPhpdKN73CVqbO1H62zK6i+YwEoaieXn7B1ej5bymTakOqj2R7JgqRjnJUud6q85BYJ0fH
	NZqL3bl1kFAvWCG8HouTf9DwreiT1fP5Psnk8he4FWfAGELhhXIvpfEgNfY91+RZi/QwuvkatKus1
	iCZ24Kbd3cdBVYXxLIr1aWyoYpbob5fkkaAdBTDBL2ndyuJ9TwtiDpcyxIdRUqduWJSmPhLGs+pFH
	S28UmKOq4gOIZshoK0Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbV-00000003EE9-0URn;
	Tue, 29 Dec 2026 01:02:17 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbF-00000003E3G-3Qxo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:02:03 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-720bbdbdbd2so1658347eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506121; x=1799110921; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=theq7L4hlyPJJDjMQvcmrk1LUspuqwIGgXMJihbE+LrP1XfzvG89cP8HPcpDIYdgAj
         uHdc9V4Zjiymg7gLoN5JQ+mqxWaVHJKWeV3QRvBwC797eePm6PScQEyhScDjolZM7Wtz
         YeO5lqQKg8HhYMEABEKrd9bB9Y6ri9mxXrWwr2FDKtNgdMMSrapondy2asZNL+gewBVg
         +4N+wsDExiCd3LLh9j8sO29gyrFtPhX+FfeIrNPMU3ohjBU+wwsasAmAUKFEKLIZzBSk
         xSjvJ41Qf9m2O/x/LkPAcyUP9M9s8kkhLbb3CK87vyzQtinDdnlq1LDbiWRqnp5XurA6
         3SHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506121; x=1799110921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=AE7U33TWLkmIAM1mdlAh3F5IeQCgGbV83ANHPLMbLuJEqQW9zoIgeKf1j45bFmm41v
         tlImTSQt4iWODpEDl5PJkjv8tBpGCrfCLo9ROg6UfYkk04eJ7ZGN4Q4/bU33nkjlBmY2
         EyHyeS5f7f6rEpB543v2jmlDfuAiEBIGSnQn7JAmkj0GQCbSqGj6EyxvZmQh75cPF5zk
         mP7l37GyCJjaZRxfFB3OHXWPhypakcwCJiC+WGgPal5AE78JTuexpvcIznoGWpfUJ5DR
         OkYU3A/rY2QJ8KWzB2QXvaaVQFKo/fBGwFoKFmlzZA2q7nHsQ9O1Awb+liRZR8KHgzq/
         zzlA==
X-Forwarded-Encrypted: i=1; AL+hErE9AEYPadPoplDe5X6b7NCm2IBTF6cX9FAAkltTioatc3dFbqzE5jPyXkcBw+R0yWLkuCjM2dLFeabVAB0kMJiF@lists.infradead.org
X-Gm-Message-State: AB4q+uFz4tx6sgkZAp5N95Vse9Qpc2ERbWCk9YTTne8QS1gOIFfNjPrC
	0cRqsZ8FCdkvWQHgIc/OkeBN3gUVPLUv5WrvOvJEzVXsYC6xKE103RDu
X-Gm-Gg: AZFdTZdi2FAlmBzz1LdSnTflfruL6lXZxA6/RpZzNwb4G1sWmLsUZEuushEMzb2iEDR
	M7bjSwz89ewRiiFUGnF8GjmOHugjFSjiQz4JtEm7lYaH3+r2CNZDRnjRTZ0z44DPREg2y6D6T82
	BTmDFKKtLy+5uXRNV+Ug1EWmMR2HxDSVRay6aRR68zYE+q6J5gRdpLoRexLRpcrT83GF13GWkHF
	qzRCcPbyBNTW5mjCd8Ece0ZR7eVpIDYlH9SKsiUqxENoCFDriVUOxhyPoui5nD9GlI3LR6293Zv
	PadHLlshVmwVsMg3d7XscmfsnPG2Mh2fyW2rpbgDM19mcjvd1GvROfhcbCgXsbNh6paVkn1mW0e
	2mbQ9OHXEmR7Q+mw+amONP50TwEW2AdtkJf0IotRvyu3/4eOU2ysPN+b3fDdJ4WMY7EskQZbDQb
	Z/FpLeOshwny5JcCK9jmS5MKpwrgzFaKtFVj8whjepwntROfFdGN+3AdwSFV6RJRIeSdRPcHIBF
	9+RVuVlvRif0E+t6tSk7z29dERJjXjs/wPtmPJggl+NqoqnW1cuJxFdo4Ypog/gCkTDUoYTdaPB
	yAWHccS8UaomY/VXKFgWq9TGIrwrE+MeGxvp0YeTVZLDHhR8Z+hGFOyIwUniQlRcwgfzY3Oyc6g
	ItceaZ9JY5/LWCrNX+UR5KK0MADFmWwsv4pP7sVznDWMPWase2Wd1TyjgYre9iEfkHTNa7nB2qI
	9qmd24emTUa/2ne5t3Nu89lou/xvQgqLaGIK0SbBmIzNWpULH4JN5wJzWEdr/3CnDlwBSyqdmHN
	KTf
X-Received: by 2002:a05:6820:2d04:b0:735:54d6:b651 with SMTP id 006d021491bc7-73abcd629f1mr15426189eaf.7.1798506120779;
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:29 -0700
Subject: [PATCH v6 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-22-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170201_899667_9246B527 
X-CRM114-Status: GOOD (  20.21  )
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

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers, before resuming the controller. Let a
sleepable transfer wait until completion rather than exhausting the
I2C core's immediate retries. Bound that wait by the adapter timeout,
including repeated changes that win admission before the transfer.
Atomic transfers still return -EAGAIN without touching the controller.

Release the reservation and wake waiters after a failed PRE or after
the matching POST or ABORT finishes updating the dividers. This relies
on the clock core completing preparations even when a parent change is
vetoed or the rate stays unchanged.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 55 ++++++++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 10 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index a7d6b7d81959..ec06d801defe 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/of.h>
@@ -18,6 +19,7 @@
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
+#include <linux/wait.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -185,6 +187,8 @@ enum cdns_i2c_slave_state {
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @clk_update_pending:	Cached dividers to install after the master transfer
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
+ * @clk_wait:		Wait for a pending clock change before starting a transfer
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -220,6 +224,8 @@ struct cdns_i2c {
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
 	bool clk_update_pending;
+	bool clk_change_pending;
+	wait_queue_head_t clk_wait;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -320,7 +326,8 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 
 static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 {
-	guard(raw_spinlock_irqsave)(&id->clk_lock);
+	unsigned long deadline = jiffies + id->adap.timeout;
+	unsigned long now;
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Switching from slave to master requires a sleepable settling delay. */
@@ -328,11 +335,31 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 		return -EAGAIN;
 #endif
 
-	if (id->xfer_active)
-		return -EAGAIN;
+	for (;;) {
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (id->xfer_active)
+				return -EAGAIN;
+			if (!id->clk_change_pending) {
+				id->xfer_active = true;
+				return 0;
+			}
+		}
 
-	id->xfer_active = true;
-	return 0;
+		if (atomic)
+			return -EAGAIN;
+		now = jiffies;
+		if (time_after_eq(now, deadline) ||
+		    !wait_event_timeout(id->clk_wait,
+					!READ_ONCE(id->clk_change_pending), deadline - now))
+			return -ETIMEDOUT;
+	}
+}
+
+static void cdns_i2c_finish_clk_change(struct cdns_i2c *id)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+		id->clk_change_pending = false;
+	wake_up_all(&id->clk_wait);
 }
 
 /* clk_lock protects cached dividers and every idle-time divider write. */
@@ -1470,6 +1497,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1478,6 +1506,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
 			clk_notifier_complete(&id->clk_guard, ndata);
+			cdns_i2c_finish_clk_change(id);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
@@ -1486,14 +1515,19 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
+			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;
@@ -1673,6 +1707,7 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	cdns_i2c_detect_transfer_size(id);
 
 	raw_spin_lock_init(&id->clk_lock);
+	init_waitqueue_head(&id->clk_wait);
 	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
 	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
 	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {

-- 
2.53.0


