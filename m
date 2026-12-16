Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB2E606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cnd5IzJg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhHaF8zi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=; b=Cnd5IzJg4Mxvan
	oV9OzfY9yrV7XmMpTRYlZK5nWTWefJYz51HmwxEPIPfVSYfVCOscFqTOQp25DqoW0Ajs5UYjuggNB
	CnzT4LaRgPb3V6SpAQ51QZcrTwoiU5f3uZgflC1A/5HBtY9SSUBf4LG1DULKHmOJqoWcy16biH5S1
	VW6x5TNdvV+ELfupvB9hqhEAcbzYqaO7qvhyGtuWm88RuBHfiQAFnHVkea3nyBstPxte1lLdravgM
	Tu/RTOKXbMYWaOWs+kxc2ZRWHN5g/93fwLYzI/rphPf3b0yNlGyqwANge5+bOMwiMbczxOaBHjfm7
	TYj6aVCsiDKp67jLwcfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZk-0000000C1Mz-3RHM;
	Wed, 16 Dec 2026 01:13:01 +0000
Received: from mail-oa1-x33.google.com ([2001:4860:4864:20::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZY-0000000C1CD-3jit
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:51 +0000
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-483a66818edso810590fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383568; x=1797988368; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=;
        b=EhHaF8ziHFYUgEvL8oLDK9xMNJ+iSF9SkiWSLQV0uMwIV9ukubnDWf8Wb7XexUR1kQ
         cTNa+KXwY0whH012UHWunZFfSmUJTA2Pgn5T77nZEa92gVaHz2TTUFNyKFZC4YN5jSFv
         NSXkgbYb674jSdagBj3dqkyMGnAplhC0hTf17yEDIsbEgpJYrswjjkejHYFngkUt8wh8
         FczhdgZQW1DKOvZCyX/BT9Qu0JPDuUFCcosS2mLn9Q7bW6S9k6DdwJsKkPmzkpWrCZnR
         rpGlbsPugRH33t+LFKsO2U1PZr1fIT4Lml4AxHdC2RrQz2kV7pYrlqeKzgo11W6auN88
         q5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383568; x=1797988368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znX/3F/CWcz+xsZNb/LzMvHM+FbNNS4Fh6s/m1pecDY=;
        b=AOW969U7prJvjolUTtvr4ZLFH/OXDyHGPKL82pOieWEjhoW00lr74IOTHj6/3dKSQ5
         kQmV4DqI6A4Ng2MFYYQKV7AFFYWfqKlxJQujeRCXXEWt9/gYjx9KACRHpy3KuAVeO+TO
         vMWVxywBeQrc4weriEbshCononu0vJiB32hIn5jdeBvMHcePFpWqbQLtspf66742xMlE
         SPgechkwxs30EBDsT6oXwL+jPzGFvJfQANtPB4HrKvUA5IMmqLKACCkn5wi1t6ri6n2y
         0tUV3n2zMalsnfSjj3T71tPVCP0UqO/O8qoLU0zmuLBFDL2tYGKRc2Xp5dSgrbZOdzVk
         A4Tg==
X-Forwarded-Encrypted: i=1; AL+hErEYoFwbHpdPCGNDY6K5jgXCaC7DIBgE//gVnq8V08J7bnJpKP3Ab1U3GutqJlsx2OeSV/3ESZZDSNf1xZNLzUUA@lists.infradead.org
X-Gm-Message-State: AB4q+uEsjJxQJpzEzAOfePNmN/odwkjpC9sahcoHt1lTUoRbrlwSLs0A
	DNdgOBS+DCtdVBDKSubri18x++CgFK5A6dh5d0K4ZYbEzXQRxMh3mmwk
X-Gm-Gg: AZFdTZfTs6FTRTjWb9aht8btCLnLAq2g9g+BChALX84RlqHKoUFVH9yChXfg14ZonAX
	OXHy/IUEw7OxjdyR42mkcbDbF8AKe4tPyB1jfoeJRsG9HhSrdmHClXSjKfOShbA17qH+XU78vRe
	vN1voC4WA+Bjt5W56Kji1gx792alL7fd8t/EtruQ6WHMev1yxupscv6fmmrq6Aq3w4E5XVeDecI
	8lqge8sgSafUULw1574lp23EH86jwpQ84Gp30Ky+PC3J/1PuR4TALof90MDyH+75bkVLeY0tIEJ
	ZvDS36Ad36s54dNYNzhfOv76rkkdzaNVcpWZUGX/KuBaCXBS7A1ao/3Y0SCBNXXHW3nHDKlvfJY
	hOXx3ZmC2MAuj8ep16k7QZqKsI0Swh6QPLWgKS42e68RffkAqWLLWx4MYTudGX3ET20YLoOPEkx
	gOvUllJCaIgk1Ie+rBOtAcP7y5k71fLse8EV38L3gaq4+Hak5AzE4MsKe1ukJ4sb525ZaBlpQcU
	5We0o4iOowref9aEoOmEGFYaMuihqphA2e5ke8gM1l8GnQASFKAk97784AWYW7KG5kqWLdLEAIu
	4zy5+80bKer+kYutGKcHEQKhcIDMPVCmbYMs3Go96wytbhl+tUnzMpbKFAWalX1YXP4A5sHR9yx
	+i5TPSqVQOg5wqhubR64j9l6Z4ZKFzbzYJrmcRTJvUBPAIYeP5a+4ZZyzetq3727Kzl1oojWvTZ
	vxSOeNbyc+YfmCcLLW04CItWH2cytbEnbKjctVE/sxBMMJM6NlTbQ6Ta486v9hXFAU19kr5o3hL
	rg=
X-Received: by 2002:a05:6870:3d8c:b0:48f:e0e5:a1f8 with SMTP id 586e51a60fabf-509284e4e95mr888108fac.44.1797383567761;
        Tue, 15 Dec 2026 17:12:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:22 -0700
Subject: [PATCH v4 11/20] i2c: cadence: Restore dividers only for a
 prepared clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-11-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_171249_022587_348DADB4 
X-CRM114-Status: GOOD (  28.37  )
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

If the controller rejects a faster input clock or an earlier notifier
vetoes the change, the abort handler can still rewrite the control
register. Writing the cached value can clear HOLD during a repeated
start or replace the live slave configuration with master settings.

Reserve the change before installing the faster clock's dividers and
release the reservation if the calculation fails. Restore the old
dividers only on the matching abort. If the controller has suspended
in the meantime, restore the cached dividers for runtime resume.

A runtime PM status check cannot tell whether the controller clock
is enabled during suspend or resume. Serialize the cached dividers
and their register write with the restore after clk_enable() and
stop writing before the last clk_disable(). Atomic transfers use
the same callbacks and can take an extra enable, so count those
references and check for unsupported transfers before enabling.

Check for nested changes even while the clock is gated. Remember
the input rate used to calculate the cached dividers. POST can then
apply the actual rate if PRE skipped a gated controller or the
provider delivered a different rate, without repeating the register
write when PRE already installed the right dividers.

Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 101 ++++++++++++++++++++++++++-------------
 1 file changed, 67 insertions(+), 34 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..91fa3f45e2e1 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -175,11 +176,14 @@ enum cdns_i2c_slave_state {
  * @send_count:		Number of bytes still expected to send
  * @recv_count:		Number of bytes still expected to receive
  * @curr_recv_count:	Number of bytes to be received in current transfer
- * @input_clk:		Input clock to I2C controller
+ * @input_clk:		Input rate used for the cached dividers
  * @i2c_clk:		Maximum I2C clock speed
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that installed temporary dividers
+ * @clk_lock:		Serializes divider updates with clock gating and restore
+ * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +214,9 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
+	raw_spinlock_t clk_lock;
+	unsigned int clk_users;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -237,11 +244,15 @@ struct cdns_platform_data {
  * cdns_i2c_init -  Controller initialisation
  * @id:		Device private data structure
  *
- * Initialise the i2c controller.
+ * Restore the controller once per successful clock enable. Atomic transfers
+ * can enable the clock on top of the runtime PM reference.
  *
  */
 static void cdns_i2c_init(struct cdns_i2c *id)
 {
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	id->clk_users++;
 	cdns_i2c_writereg(id->ctrl_reg, CDNS_I2C_CR_OFFSET);
 	/*
 	 * Cadence I2C controller has a bug wherein it generates
@@ -265,6 +276,10 @@ static int cdns_i2c_runtime_suspend(struct device *dev)
 {
 	struct cdns_i2c *xi2c = dev_get_drvdata(dev);
 
+	/* Stop notifier writes before dropping the last clock enable. */
+	scoped_guard(raw_spinlock_irqsave, &xi2c->clk_lock)
+		xi2c->clk_users--;
+
 	clk_disable(xi2c->clk);
 
 	return 0;
@@ -1146,16 +1161,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)
@@ -1325,12 +1340,21 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 	if (ret)
 		return ret;
 
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	/* POST normally confirms the dividers already installed by PRE. */
+	if (id->input_clk == clk_in)
+		return 0;
+
+	id->input_clk = clk_in;
 	ctrl_reg = id->ctrl_reg;
 	ctrl_reg &= ~(CDNS_I2C_CR_DIVA_MASK | CDNS_I2C_CR_DIVB_MASK);
 	ctrl_reg |= ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
 			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
 	id->ctrl_reg = ctrl_reg;
-	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
+	/* Resume restores the cached dividers if the clock is gated. */
+	if (id->clk_users)
+		cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1360,9 +1384,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1371,28 +1392,39 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (!id->clk_users)
+				return NOTIFY_OK;
+		}
+
+		if (input_clk > ndata->old_rate) {
+			if (!clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
+			ret = cdns_i2c_setclk(input_clk, id);
+			if (ret)
+				clk_notifier_complete(&id->clk_guard, ndata);
+		} else {
+			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		}
 		if (ret) {
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
 		}
 
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->new_rate, id);
-
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		id->input_clk = ndata->new_rate;
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		clk_notifier_complete(&id->clk_guard, ndata);
+		if (!clk_notifier_is_prepared(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:
@@ -1555,16 +1587,6 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, ret,
 				     "Failed to de-assert reset.\n");
 
-	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
-	pm_runtime_use_autosuspend(id->dev);
-	pm_runtime_set_active(id->dev);
-	pm_runtime_enable(id->dev);
-
-	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
-	if (clk_notifier_register(id->clk, &id->clk_rate_change_nb))
-		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
-	id->input_clk = clk_get_rate(id->clk);
-
 	ret = of_property_read_u32(pdev->dev.of_node, "clock-frequency",
 			&id->i2c_clk);
 	if (ret || (id->i2c_clk > I2C_MAX_FAST_MODE_FREQ))
@@ -1582,7 +1604,12 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 
 	cdns_i2c_detect_transfer_size(id);
 
-	ret = cdns_i2c_setclk(id->input_clk, id);
+	raw_spin_lock_init(&id->clk_lock);
+	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
+	if (clk_notifier_register(id->clk, &id->clk_rate_change_nb))
+		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
+
+	ret = cdns_i2c_setclk(clk_get_rate(id->clk), id);
 	if (ret) {
 		dev_err(&pdev->dev, "invalid SCL clock: %u Hz\n", id->i2c_clk);
 		ret = -EINVAL;
@@ -1597,19 +1624,25 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	}
 	cdns_i2c_init(id);
 
+	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
+	pm_runtime_use_autosuspend(id->dev);
+	pm_runtime_set_active(id->dev);
+	pm_runtime_enable(id->dev);
+
 	ret = i2c_add_adapter(&id->adap);
 	if (ret < 0)
-		goto err_clk_notifier_unregister;
+		goto err_disable_pm;
 
 	dev_info(&pdev->dev, "%u kHz mmio %08lx irq %d\n",
 		 id->i2c_clk / 1000, (unsigned long)r_mem->start, irq);
 
 	return 0;
 
-err_clk_notifier_unregister:
-	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
+err_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
+err_clk_notifier_unregister:
+	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
 	reset_control_assert(id->reset);
 	return ret;
 }

-- 
2.53.0


