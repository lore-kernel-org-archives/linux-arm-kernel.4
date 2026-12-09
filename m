Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5405E606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swozLx6n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyIKJ7F4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=; b=swozLx6nPS8UK6
	6dbx8taeLz4KcMUm76DOmmOC7frNaOCntJuD+rRNEaVi9k0+1laCwNttC0qNbc/zHfKGI4vVKQf75
	wsXqT2Nym1ex33zFPxrYp5cc3wayqYTKwOWZjZFsbyaBxFcbiYSSkUJgXLXvn15IMb/wjVQbSR0Kj
	rN0X466naQi8kNZv5XbeNQsOvOoJ1lUf7nUubopGL+iBCQmEjJrSc31eAewax2Y3FqrVrx9YGNitg
	Cx9plsFxDWedbSt3ciH/Q0KzNmIwpOyAhM02Sh3UGaTQkPOhfAS3X1pi0tIl71ABudkYOa1n12PPn
	9Hp/WV19KbHbMmdnWeiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6x-0000000BcBY-42PD;
	Wed, 09 Dec 2026 10:41:23 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6s-0000000Bc6b-0vMR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:20 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b5d5df1f13so637450c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812878; x=1797417678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=AyIKJ7F4rUAEVo4O/w7BbFaTr4C0cAVe9bZjlAaL6aJIcorq+LAqk7M0kBfVv3d4kd
         zLNq1Oh8SA3bc6i3vgTDdaKxOtbC6u+9SqLZeTX+m59P6oqcvq2QX2EjPsR8b3SGPXW3
         jRDBK6hnVnLk3U2ct1B4wdHiXNZBT/XtE6HxOyAA5oSYYdKahovaDa19IvddZ8tFWP2Z
         CUmUKuflZgPlf0umcHsm/67lqnZInj0uAGqjQDNwh1eZIv+05dWdL6ZJDoNxkQJvZVwZ
         kZm9CygPzOAx47B3HHykt+WzUmwaCXLVkcDpB30N0X1AybvxuiseXPMwjwnqXeuCh43W
         O1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812878; x=1797417678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=CMnHZFgSkw2u8enko8y70R1K6I8u3XhcPZMUaEQC+pWGCFCgyvPI4jvQszPeJnjDJU
         NU9cU02BNgBH7r8UxWhBnJxE8bdRZXo3ObfOEc/4onszHpKcTc/D2FgBILoLV6mSuydp
         nhT8MPGg5HnfX9t5aOpEtPcLoxZmBNPnIxpR1g4bhtuHIq60J7wvVSzkZfpZutgNJEBl
         peXp3B4sTZQTVFIRD6HvZGAofBBc+R17SiwkKuGKD9Son189ZomFPkDatuZJRCBJ+O2H
         eb4LcYNppv2f2KZFiUep6iqMxo3A6ZJHfWNk/RYrqhctfAYwz+IN7mzW/9O58FHPazkn
         OQCQ==
X-Forwarded-Encrypted: i=1; AL+hErFpmYUTT6RGUrTKjZN/9P4gh1OfA5xFOdnGbsYJTIF2Pyttg8prAX7Gm0esaxNErqlQLJokO1q3wgFw0kds51AU@lists.infradead.org
X-Gm-Message-State: APuU4Z+J9W29GEGLsIjuWEpiMzsNUvcjIIcWE17Y78t8C4o4+DdFNC3c
	urN8Nl8F5HNfC76Pu47tb0LspV7V0XEoYSt49SDLJLySo9CZAGVpyc6J
X-Gm-Gg: AZFdTZdgSxuA8RQvay1GxAANSUu8q3hLdgRsyXrYqUtydMiKd4waa/xlT3zFIeCrzaZ
	/oFWQcPsLZ37fljCC1O1rQtYLJ/M4q4Q/MmDgX1t1Bii1EIoKbX6vS4ZxxBO2S9N7xQsmDY2UT3
	Gm8q7Lryi0cm3EKqjCuSUM6t2OA7Kso3GSX9sbzjIL8lLlQBcsX7OzrLqB+dX/ycI+AsAvcPV2T
	UpZIZ0fzVbOQOuZfwJsON5sTKFuofK2LCOOaSfcQ10c/UaCwdq+oZwXq8MiD5//Vio2Yu4GHOpX
	XgtiC0fK5d2o9/Uv9umy2l74ZEFgbxEZCA1S6mg7PfZ7EVmPFrcK6zPOForSksZ/mr1RMfnZioV
	cwWf0F9kmBg6O4S0nj2/5CBj3DOmLQcSG3V01n4eSoUwddS/qSt6e1fubCDIebfjTAFGLYM93md
	Qzi1EcMQZzHpho3nk/UIFRbPStOJweeTNczu9b00yHZsr4RC374GUC9c8gLLJSVUfQ1nkURNB81
	7lztFSfcE6i5qHTZHbpMeE1VORVgRbf7t9uJxDaTi5etzPXlSB4N5hSDGArckIVbvEjh0U0TeZE
	KHNuI3S4k5SZ4f/i2oZiuQf/LaNtgY2W14Ce9bJKIjp33NToJrV4bp22aVB3xAvId4UCOEN8dZm
	oOmbP90x9duZ6iWTw5ClyvqoSteqVgW6rLwUd1duzlt7N7PI=
X-Received: by 2002:a05:7022:b194:10b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1b5fe6ff4dbmr1801429c88.3.1796812877551;
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Wed,  9 Dec 2026 07:40:24 -0300
Message-ID: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024118_542842_C5ACAE2E 
X-CRM114-Status: GOOD (  19.51  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0


