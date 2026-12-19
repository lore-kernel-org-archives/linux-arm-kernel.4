Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD0606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lAGmSe98;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHR84PFb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=; b=lAGmSe98aTUJAU
	BRcd3iNqQjYd7JiPtVvcItgFCZcFi0JMEeC4a8w2p+gqlqqsEaJVXYnOwLRqKgwFoVa+sTfwbzZGw
	jIMjqB0dkuSlOTMr4oSTzFr3o88sFTEid7S1xeVBBo7RJ5kX6X+0VWNIs9Xqq9E+35nhoAHp+Z/sk
	UP3GzXNgKO9EuzfVGruh02yLQw16js99Ec0avAV3Hze1ugScRSKqI3SJDXhIu2ci+EX6IX7QSEvb+
	IW2VagS8sIkHqyUfuHVS4lvORo3RksSH2YZ6YdN1539O/YKdQF+aCMicaiidIKDHKN7eWFVTZhPeq
	vRFia3PuaWLEfxYw3egw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf38B-00000005OVc-0F62;
	Sat, 19 Dec 2026 22:42:23 +0000
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf382-00000005OQ4-0OHp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:42:16 +0000
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-50a68a295c2so2141125fac.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720133; x=1798324933; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=RHR84PFb4QiQkwxklAMkkrTfmu1Rev2jAEYRJMpsBUp/OVbImbXN1DrmKx4hn8yPMR
         Ft1SSgbbutVQBkkznra1tuC/MPK6m/SVvB1LfX6RDtCKQzOhHWy6IsW5hXzH8gqSmxcA
         xoTn8WpHCfhxyqArCQ8uwfhRDgDKlPpas4sx+gWqVihyWOhJW0oMdIZFMVd88KIcXe3n
         OqEw9cFX6aqzu4zkXFDNRDN39I9jly8yDDeGeGPVgoYiasYzO11cyvvIGitsgsO7FVjX
         beljilFTfmHL3U44DiQFfeJg1PCvOVyf2FmsFq5HrqtvpvgQfY/H/JXoGU+pNdiKI2KD
         y4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720133; x=1798324933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LAna1SuTvJRmFL4YwKhU6nD08tmuHiG7Ms0d98VkKzY=;
        b=Jzfj+gt0S585/CJBuuOMrKkhWGwzyq1W26/E4eSuMkuXO0lxIJqwl2gN2a+LJpNHyG
         Tg2bzVto6W9z1ftvHdKJnwCOEh1qDq9/oZ9rXRTwXy3qSOM2fmvwTEYtz6/7r/8284uL
         Pjixk5Vt+AL6n/WpUMuFdBCsorWIFqwUgwkktutUGpSa4f5zVh3dUzCIILMWe84AW5Cb
         qIGuyDyiSXCy6tnPcY1eAIcUR4o0krY9vJ4E7hbK181ID3rb7oLhSm1RSI5/RAq6nbUi
         Cyb5u5v414dcRw0a1vc6Q9gakW3hnGxLUnTIz5QCD1EFWOZghJUwzUMN1qzzG08synHN
         3ejg==
X-Forwarded-Encrypted: i=1; AL+hErEcHxbCE9jV4H4g4fCt8HcrfR0bUeuM364obe4zZKFBIdoJyMm1fLbaM3lGJuZfGiPWnmbfczIj2g1bhY6AoUQl@lists.infradead.org
X-Gm-Message-State: AB4q+uF2HkBWuSqoXQbkhaun12CuvLOnFakp0ysvhhcpXWdNRzwhJZ4n
	71XJeqdQ70qrwSCrt1xBY1MWXcKYL+JRh5LebqvmmEDQF2CHG3zjNkYC
X-Gm-Gg: AZFdTZdc891h7CkltVEyrItp3DrIPE4W2JS7uGPAN6H+u9Jfnqdx/UFpVkyaZUThv+c
	JYYgsvzoUyaK5Pzv3dBKHpX0QOwyM5NJsgQ6QRrL114XI4b+4fEOSiQKaS2832D3RHMXZhSYjoW
	+bCailjiqJvYAnXfy6K36ovXQaq9/Y5x3Mn6jCGuF3XWryum7755/4M2PGuNPIOXPVq/7Ps2h1M
	wZFn/uaj5GrSig/Mrukz5WEEKQl539CQKpZoGmlHv9NY8GkHS+M8pNgYI1WRj8f1RV1VGGD4LXk
	2jOq4GUmL3/b4GIjXWauZE4UI1pPxjLpz54aFBEpiEhrMOvrAA3UgxNrvCFzTQHkEzvEKmRjNhH
	LRF4nmzAiHei3n9yBkzqlQtdO0j4ijR42JEu4nnFyWJb4v4m5IkvhK1XBtNQdh03qrYVcmHnqhz
	al+BeCtmxzIkQ+Deaa2WD8Q6T3RsVctnus5lRYyyy+oOu/vkpQcpwy0kaDXX1zMKCY2bSnC0L17
	gHzuurI088DeEQrBSUtMKa/dO5lqmDdr8VeWpfoL0KfV+pAfZTrTxtZ3/7AbxA6KsaKqKArRWN9
	QufrZvD3K7oazMGj5nrcsdY4RFF/biQVVXL5AQ2GV76mTFhwMbPD2wqkLluJ/ZwuTTvELFP/YzP
	vFeotpj/sS+Fjz64GfAcwUy2Ccqas2N7v7+x/It8eOrKVbfuJebwa+0+u9qO048rr1HOOyV0o9+
	phvWusCy4jgXYZF5RQhE9Ecmzo72uKpsLft6h4pU7PNWCJfp31xEwOO30R7ooMsg6nIBdBVhGuO
	6te
X-Received: by 2002:a05:6870:d150:b0:4a7:455a:b186 with SMTP id 586e51a60fabf-5121f6e662fmr2176822fac.26.1797720133311;
        Sat, 19 Dec 2026 14:42:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:53 -0700
Subject: [PATCH v5 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-22-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_144214_177802_B42B362F 
X-CRM114-Status: GOOD (  17.52  )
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

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers. Return -EAGAIN from both master paths
so the I2C core can retry. Release the reservation on a failed PRE or
after the matching POST or ABORT finishes updating the dividers.

This relies on the clock core completing preparations even when a
parent change is vetoed or the rate stays unchanged. A missed
completion would leave all later transfers returning -EAGAIN.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 1751b1ec4bdb..a44e0f8cf82d 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -184,6 +184,7 @@ enum cdns_i2c_slave_state {
  * @clk_guard:		Clock change that reserved the controller
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -218,6 +219,7 @@ struct cdns_i2c {
 	struct clk_notifier_guard clk_guard;
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
+	bool clk_change_pending;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -317,7 +319,7 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id)
 {
 	guard(raw_spinlock_irqsave)(&id->clk_lock);
 
-	if (id->xfer_active)
+	if (id->clk_change_pending || id->xfer_active)
 		return -EAGAIN;
 
 	id->xfer_active = true;
@@ -1441,6 +1443,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1448,6 +1451,8 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		else
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
 			clk_notifier_complete(&id->clk_guard, ndata);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
@@ -1457,14 +1462,21 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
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
+			scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+				id->clk_change_pending = false;
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;

-- 
2.53.0


