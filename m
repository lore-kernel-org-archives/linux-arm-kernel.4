Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2068606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRW34gs7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UvMGD10T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=; b=KRW34gs79OWE+V
	G+wjiUvhLPTLo8+PQAndFUvmztKiEtmx4UTn+0SW6HJeRF6LQ47RJ5jmeu9NCXW5ji8RM7c1ZrFco
	Hc2GrBk/ftdWgaPOHsySOjydmcLdAdTGdDrQcG4LIR9Rq5oiQqR6a7+vCwRBJjapSUQqJKz7Umg6G
	RWbImP0SPEtXk5hdAClryzvYjjKP4Jkpo3JnY+9UaKqAqL+XOSs/HThz2Ykn+njKU7RCye7M1fYjj
	B8qZGKJqLYw1nX5COkC7lIk3Kbn8uEt2rvzRGDecfDEHVcXcd9wRXoJX/gkRsR+16pFoXIruYPH1V
	VUP9GqiNUfaV1wfQNXLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdU-0000000612W-0e55;
	Mon, 14 Dec 2026 02:17:56 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdF-000000060pa-3veX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:43 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4a85c656c58so1436754fac.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214661; x=1797819461; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=;
        b=UvMGD10TW8/HbbSZ2LxYNOlMHe/SputStOPqBzDRJ0B6F1Q5AbihgcJGHePEb3queS
         3u/U4RIlqrtn5M++iqehci88EjAhCK1xysxz3Kx2mj5d8xU00qJmq6VhoraYVgBb4e60
         qWTMR0/U0UMcH7ZH0wSq+nCHO+TPeL433zfDt/I+k2lZe9RAM5uuXZB7hLIswM2azpak
         QBmmT56HA8HBEkCDj949ny7UzvJC9IaodPim2e0jApsawRLGaEU01XC66ocFEKGywlIQ
         zHvkEtvCNrhzGcD0X/iTS4fxE4B+VFzbaPLpO8NTffDeEEVQbmZe5NXBBP0GIna1B52o
         2Awg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214661; x=1797819461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kz1ZIVfu5g2mJXPJzyL2MYY/orppNNBzi98NnjErXis=;
        b=IIdBCevsrBTvMtmLdDQD2xursG1z6Jeh0/8knmhX9W5ojFLFBqdGzbJnQHXLz2SDYu
         jmHTOjT/k86TFRn2HUGaK6ijTQ/d7zfyGd7VGAlDG9UGO8OA6QqCldikTVW93y3Djbft
         8YlQPSntwqCKna5PKnaXFx4N9ntH2dbMzK//foM+fdlZ+Ebq/68RUs/SHME8i0fqOp1u
         QvFqqzRqZ0KP6wZYQ/pnrdn0bqeLL387XAjpORoGk9nFYXJJyypGMD30jTuFDDm5O+Jo
         P9km+BOYJumLzB8lxczje3TCCw7aQL0wcUGPJ1THRpGSoEI4BKISG9s1k9//F57qTFBZ
         2OKg==
X-Forwarded-Encrypted: i=1; AL+hErEebmGe6AmmXWtrKrWS9o8ItAtZyZ71705OY5Ot8MwTqjLSSwa3OfDPZ3fXo+FPYt09EjEUWc0kreIJd/xmPhF9@lists.infradead.org
X-Gm-Message-State: APuU4Z9KK93Q1s6sVfIwsb6xNpmbvZYXm2fWgFgBaG5MeMB53PoKMeBn
	a1j8BudaXb8xDpjNAM2VWsljgtjGmLEIttqrq9c3ht5nKm8tc3Ril/cV
X-Gm-Gg: AZFdTZcFAp7Ez8zB7/XE0p9HvIS9PsELsR8g6QdC5FUeM6K3LjkaA8dGgzWgLcfT2NK
	GKi1ig8vUi9/1phFzydGzhrAwTWRzFd79eMQkYFZJ4aYwhYX1wiC0sGBLqcgQ9HSb8s9MmwVfJS
	OMc7DN5thCTsCSF2L7cf2QHdyDE4iBAYzV/9Gnw4k+2ScioIoCkmLpnXJtKw/BWNxTP+Wm5xaBq
	eE9g5v+1E5iVcrMyWcXUfrNublygrheGJD3zwcAwHGSDixbeYZqN2zTK1BKj3XhEI0UT/e+Rgec
	9CgB0Krxm4scCml8PLYEnVkG1iDw7OUx4pEnGWOOIgcpjj4gG//NrJjsNHEh1VDeAPMlRM81b/U
	H/QkZsCBGGLivHEx8YxYOm3YrOX6sgclQCwLf9QDy5rpwUe0iVkZNWSFZxG+M1d0jvSRIjbIvUC
	Q1zZ2bpGiFLHvyueNp+r1FgbZfNz/P1vQwvDgIRpe9daAbeot1IqJsoLxyjcupWY224sBM94iwt
	YCsNa7/fDU+YGF0K+Xb8Dr8vyJuMaWuxCOvVhixpddreT8Cos3ZYIb+5iWCZp8sGLOMhsFSbe3j
	2X63Ba5vhp/NSL4L17rEZJcyZ2vOjbw+728WzyvngU3iDsaHUmEwQcRjjS7sCpU1idv8w95bFfd
	Udhq0w51PNobZBQTcPHt1yslFWSh5drHlHICGxzgFG21y0UcwzrSfGq0qa+2Ggvm2WtL7rbnvwt
	zYn+lrjr8qAEMiIkfmKdFibf6+8HRt4OLgLRm20AkmwG4JWdhsZGGl6lrX/OxKL55Wpuf1R9rdl
	sv2KH6NLELuvUgkSkq7tihX
X-Received: by 2002:a05:6870:9e07:b0:4ad:5cf0:aad8 with SMTP id 586e51a60fabf-4fe248c12aemr6221195fac.3.1797214660985;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:10 -0700
Subject: [PATCH v3 11/19] i2c: cadence: Restore dividers only for a
 prepared clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-11-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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
X-CRM114-CacheID: sfid-20261213_181742_033975_C67F54BF 
X-CRM114-Status: GOOD (  18.49  )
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

Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 38 +++++++++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..36735b55c5ff 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -180,6 +180,7 @@ enum cdns_i2c_slave_state {
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that installed temporary dividers
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +211,7 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -1330,7 +1332,9 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 	ctrl_reg |= ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
 			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
 	id->ctrl_reg = ctrl_reg;
-	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
+	/* A suspend between PRE and ABORT leaves the write to runtime resume. */
+	if (!pm_runtime_suspended(id->dev))
+		cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1360,9 +1364,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1371,28 +1372,43 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (pm_runtime_suspended(id->dev))
+			return NOTIFY_OK;
+
+		if (input_clk > ndata->old_rate) {
+			if (!clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
+			ret = cdns_i2c_setclk(input_clk, id);
+			if (ret)
+				clk_notifier_complete(&id->clk_guard, ndata);
+		} else {
+			if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+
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
+		clk_notifier_complete(&id->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata) ||
+		    pm_runtime_suspended(id->dev))
+			return NOTIFY_OK;
+
 		id->input_clk = ndata->new_rate;
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0


