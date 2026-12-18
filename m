Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3AF606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nXv4euFk;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mV589NHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=; b=nXv4euFkTJ5JCa
	xGivDZd7cwX+xkJzyKn360HYwZrxQ5pvNAD/pZPfzNGvTveo65nNgIeQa2bAxU3VTWnvoxkEGXg4f
	0nmoBHCoXDhgCcXKtQtOzKlH3OB9BmtDxktmiI2eCc6ZlPv1uGAdI4Q2n9bVvbPSA20MaCjrl9uQ8
	42ukAv2dRTclYpRsjAAZQw+hr22XKlaZuE5D4JZwbZ1//LeHrZkLWcvr4j95xAwEG0CKJJSFfer28
	6r1nGbXblTEzlYdRy34w5Rqz+8WIFt+Xxjwch9U5n2NBH+cjqBwHPa9MN/JLpI0ltPRvdq8nxUmqG
	cVFB+batdu7DmpTt8mfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3t-000000020dy-3ngJ;
	Fri, 18 Dec 2026 10:19:41 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3n-000000020aF-1v9c
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:37 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c566eb60272so306262466b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=mV589NHxmA0bwZoEHI/1RJUZ5qwY+TxQPgLF/rtwJOIcKiREsc8gx6RcgATCh0Ce7r
         zUg+mtPtuXiE2K8MS/XSjRpgvPHG7osLCmVkHrLkn6a+63gI1L+HTIE9yycoiwdOptZ4
         EvzYanRSmaCqA1kAMXFSNE0DZ3h9iWFMxbKi5URP0425D5KGX9ft1P9Vi5P9iBVKKzyn
         6+cYi2PdA1xMpCjLXU/Lgx0rJXe3GI+9WuEEcPL6F0hj74iGGQm0oaM0eQEKPwut4uUJ
         BCabNdj2hSYZP+nnmV945snT3UTW5VqGD/QumS2f6/L021a5oDBeI2hI/0VsoYqXmgqB
         NHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHrvoPlINlWFrrwXsug7fE/vQSEvWgRdIjxZSsP72OQ=;
        b=bZsnM1z1pX4/RhlhmtoaFPkD9RVeYA0H4wFCZFFHOi4kOeWjAwbhEMlj72NP0EdFTv
         b76AY9esf18iNpsnmKD2pfCsO2fva9t/+fAdlLrFPYaPcPMw1vdKUoRXwo4fdmlVB+oc
         4kUOtQAw3Uc8eSt0fW9ncvz3X+wMwNnb4WVFFwKwu50yplGbfcUyBhkPnFIZl3zCc8Hd
         nRqdG5LM9gwhB8gQi6tkxTJzTHTrZ7wrXuzqXRWInJTrbUuIqog2Jgh6yFciFo4D7JM/
         nsvCHykz4r9JPfEgYNwEyLpwa8dow611J0+8COdA3eV25KB7zwhCzLbzpFFHrCH0Fz3A
         uYSQ==
X-Forwarded-Encrypted: i=1; AL+hErHQkifOZZmim6ttkrF3D2Cih+UhuJ95Q7IaM2YxJOiAu2AogNHXntGFQLrGnlH3TbU7Z+U0pqvjj1lK/04GRrXY@lists.infradead.org
X-Gm-Message-State: AB4q+uEAOr1oxVEk7dIXThmbaspmmogFfAdvaNePygfebpbQmlW9UJ4l
	4RRg8cB/s/KNGylu0uZUXfYzJCOzH5nooRwyaRgWvWdUf0sFTmsF/6WUKwHFWE0uPx4=
X-Gm-Gg: AZFdTZfa1B/Teevv4hSqKkg6KE5ZGgZ48zb8S2dpoiWsidSMneRfSaO2OtX9akeQO9s
	uVpvuljE2WOWDCw/yrCAbG0zKSw6oXYBlAz2edK1H9PSqcpi0e+tpZhBDyd6Few4AyzbRR4O20F
	5ZRZJCre1wybbR3cSNmz5YOpmXD+cBTFuXy63OUtodqWXWn/UPmOxshs/PSbpVJeB/H+uY9TOXv
	9AYhL7DblJodIjBjNl+3aKjn5bq160Ob3e+3KsFVu7TClF7NFN4jenYfrCW+BMXbsa4t8LNyTgt
	7cqIdd6NONeNRWpZoEdKNzCcoO0hFBYdv/wroQ+w/eyrDmuAbduyumiYUp766Nk/tdAdNungWSp
	9FXoTB9U10fnKCZOpMoG2dc6EqAGwArHI/jeFinjWSIPUvkuWRDtBCbAlmE/vunv+j+nM7WjgLn
	df85QdxqfTFeU+29AZ1v5EXLsdSGL7GI4SloJTMrX5kmTtTzOiW1lWVk0TIZBZeHevOZ1COvLKV
	47nzuDJ6D+WJh3MlfmzG3tzz9nybE1Cvnbp/7h+ByaiI3dllfhG/iA17i2fr78B9xP4JGbrzlSu
	zKU1XP0npedn6evYpD3B0pQ3A5wbmzhSmSKocMwKzSycDs466AqBOS1Asf+A3394vtasn+niP0P
	gwTaRANNM/yAF86jrdI+tTBjpJPo/XQQ7scaxjWs=
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr367499566b.42.1797589173451;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:31 +0000
Subject: [PATCH v4 1/2] phy: exynos5-usbdrd: gs101: re-init PIPE3 on
 orientation change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-1-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021935_988723_DBDC64DB 
X-CRM114-Status: GOOD (  21.66  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SS lane mux on gs101 is programmed only when the PIPE3 phy is
initialized, based on the Type-C orientation known at that time.
The orientation switch callback just stores the new orientation and
relies on the USB controller to exit and re-initialize the phy, which
only happens if DWC3 enters runtime suspend.

If a cable is connected during boot, the phy is initialized before the
TCPC reports the orientation (e.g. ~4.0s vs. ~5.3s on Pixel 6), so the
lanes are programmed for TYPEC_ORIENTATION_NONE, i.e. as if reversed.
DWC3 doesn't runtime suspend while the cable stays connected (and
runtime PM is forbidden by default anyway), so the phy is never
re-initialized and the link comes up in high-speed only.

Re-run the PIPE3 init from the orientation switch callback if the
PIPE3 phy is initialized and not currently locked for the requested
orientation. Rewriting the lane mux registers alone isn't sufficient,
the link still comes up in high-speed only. Re-initialize before
signalling VBUS valid so DWC3 only sees VBUS once the lanes are right,
and only log failures so the TCPM still configures the USB role.

Track the locked orientation separately from the requested one so a
failed re-init is retried on replug, and stop storing
TYPEC_ORIENTATION_NONE on unplug to avoid re-initializing when a cable
is replugged in the same orientation.

Fixes: 09dc674295a3 ("phy: exynos5-usbdrd: subscribe to orientation notifier if required")
Cc: stable@vger.kernel.org # 6.15.x: 2ef1e78ef722: phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
Cc: stable@vger.kernel.org # 6.15.x
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 68 ++++++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 2186b745d58f..71900530a785 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -509,6 +509,9 @@ struct exynos5_usbdrd_phy_drvdata {
  * @regulators: regulators for phy
  * @sw: TypeC orientation switch handle
  * @orientation: TypeC connector orientation - normal or flipped
+ * @pipe3_orientation: orientation the gs101 PIPE3 phy is currently locked for,
+ *		       or TYPEC_ORIENTATION_NONE if not locked
+ * @pipe3_initialized: gs101 PIPE3 phy is initialized (and not isolated)
  */
 struct exynos5_usbdrd_phy {
 	struct device *dev;
@@ -532,6 +535,8 @@ struct exynos5_usbdrd_phy {
 
 	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
+	enum typec_orientation pipe3_orientation;
+	bool pipe3_initialized;
 };
 
 static inline
@@ -1713,6 +1718,10 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	u32 reg;
 	int ret;
 
+	lockdep_assert_held(&phy_drd->phy_mutex);
+
+	phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+
 	exynos5_usbdrd_usbdp_g2_v4_ctrl_pma_ready(phy_drd);
 
 	/* force aux off */
@@ -1737,7 +1746,20 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
-	return exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	ret = exynos5_usbdrd_usbdp_g2_v4_pma_check_cdr_lock(phy_drd);
+	if (ret)
+		return ret;
+
+	/*
+	 * Set these while still holding phy_mutex, so that the orientation
+	 * switch callback can't miss an orientation change.
+	 */
+	phy_drd->pipe3_initialized = true;
+	phy_drd->pipe3_orientation =
+		(phy_drd->orientation == TYPEC_ORIENTATION_NORMAL) ?
+		TYPEC_ORIENTATION_NORMAL : TYPEC_ORIENTATION_REVERSE;
+
+	return 0;
 }
 
 static int exynos5_usbdrd_gs101_phy_init(struct phy *phy)
@@ -1783,6 +1805,11 @@ static int exynos5_usbdrd_gs101_phy_exit(struct phy *phy)
 		ret = exynos850_usbdrd_phy_exit(phy);
 		if (ret)
 			return ret;
+	} else {
+		scoped_guard(mutex, &phy_drd->phy_mutex) {
+			phy_drd->pipe3_initialized = false;
+			phy_drd->pipe3_orientation = TYPEC_ORIENTATION_NONE;
+		}
 	}
 
 	exynos5_usbdrd_phy_isol(inst, true);
@@ -1880,8 +1907,45 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 
 	scoped_guard(mutex, &phy_drd->phy_mutex) {
 		void __iomem * const regs_base = phy_drd->reg_phy;
+		bool reinit_pipe3 = false;
 		unsigned int reg;
 
+		/*
+		 * The SS lanes are configured during PIPE3 init, for
+		 * TYPEC_ORIENTATION_NORMAL or else as reversed. If the PIPE3
+		 * phy is initialized already (e.g. the orientation is only
+		 * known after the USB controller probed) and isn't locked for
+		 * the requested orientation (including after a failed re-init),
+		 * initialize it again before signalling VBUS valid to the
+		 * controller. Rewriting the lane mux alone isn't enough for the
+		 * SS link to come up.
+		 *
+		 * TYPEC_ORIENTATION_NONE (unplug) isn't stored: orientation is
+		 * what the next PIPE3 init will program, and pipe3_orientation
+		 * is what the lanes are currently locked for (or NONE if a
+		 * previous init failed).
+		 *
+		 * Don't return an error, so that the Type-C port manager still
+		 * configures the USB role.
+		 */
+		if (orientation != TYPEC_ORIENTATION_NONE) {
+			phy_drd->orientation = orientation;
+			if (phy_drd->pipe3_initialized &&
+			    phy_drd->pipe3_orientation != orientation)
+				reinit_pipe3 = true;
+		}
+
+		if (reinit_pipe3) {
+			const struct exynos5_usbdrd_phy_config *cfg =
+				phy_drd->phys[EXYNOS5_DRDPHY_PIPE3].phy_cfg;
+
+			ret = cfg->phy_init(phy_drd);
+			if (ret)
+				dev_warn(phy_drd->dev,
+					 "Failed to reconfigure SS lanes: %d\n",
+					 ret);
+		}
+
 		if (orientation == TYPEC_ORIENTATION_NONE) {
 			reg = readl(regs_base + EXYNOS850_DRD_UTMI);
 			reg &= ~(UTMI_FORCE_VBUSVALID | UTMI_FORCE_BVALID);
@@ -1900,8 +1964,6 @@ static int exynos5_usbdrd_orien_sw_set(struct typec_switch_dev *sw,
 			reg |= HSP_VBUSVLDEXTSEL | HSP_VBUSVLDEXT;
 			writel(reg, regs_base + EXYNOS850_DRD_HSP);
 		}
-
-		phy_drd->orientation = orientation;
 	}
 
 	clk_bulk_disable_unprepare(phy_drd->drv_data->n_clks, phy_drd->clks);

-- 
2.98.0.rc1.299.g237ac43ce3-goog


