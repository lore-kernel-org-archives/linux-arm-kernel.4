Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B71606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2yJppFf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CG5NbcGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=; b=U2yJppFf/s9GF0
	4DIdyl+ZTuGe6WZS+jtpopL+C1BzW0IncJ4xoppLNfZ74PB7Ot53qeYpCMlCgcLPkxKRh8Ldhho/k
	QwGtiT/+hpbX+JkDCx+GmkE0sfhUUEiLSZ6Y2D3tVvj+4XSoiqqsm9HFanBNyYV6RPpf5sRSoH7cN
	KuDfPHrHv4I/gtonQ7JpwafbyMMtyGJEreUrDMuQYg7WFe20dO4xG37G5h7tdK3W3nda0IJ9mBkIK
	KMZvP97VqzXWgnZsERfaP/AhMQ8jncOlc0j9zvmYCDB65k02FcbQvrmTqV2vvMfHwVUZMas9151nn
	E/bpKlDEwiat/VqltHxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIf-0000000ElFd-2ZwU;
	Thu, 10 Dec 2026 11:27:01 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIC-0000000Ek9a-3blg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:45 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-389abda70cbso2696309eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901992; x=1797506792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=CG5NbcGgyk1/QRhLgICBsU+S/GVrgIRxa8SJ1hSMlHtAa6y0MEKfJ+LifK4XT1gfW/
         9QMxEjL9nn/feu0gR1SE/vg/vEy3mx8azvzNKBAIvJWDKw1L8h+cSZ8iYrnkQMOMj2HJ
         ETKES2bODmwG8QyRU5k78+c7TX6v+a0Yg/XS3HsRtfJCRMgzBuETy8GDv9qwLXNX3UuY
         JR6o8Nz65HyVRRLjeVfJqaKnzeMCiwDtd/BJrDh1NcDKHJnM+7nFtzF815QZqlqqb6nU
         8U32xXvFvVGOMlQSMagpM1j0dhmV0oEgJ2K3T78FNm2z9Gx9P3RBuyKQwEjmP7ffKu+C
         sBzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901992; x=1797506792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=IP+o5Ro4egeDUfyvSlaIrXqJcAPClJnIliiElRITOb0cwmNgc457TK6H4n9QiHhU7u
         cYN12J+R2R4CBE1iDoET5cIrvwmMkmgDCisLF7ZUHG+7fsBwSCR8URqEFv/YK4hQXyZZ
         xD8W5X5ci2+dkwVflAuM7N2HQ/vzwb9E9PlcBqlk76jyqFqoNPJhJtcgL6JOW8QSTzzv
         6dOhamZayJyGVvOyKgmJtl5fXePRU42/pigkonP/fFPU7T0Fj0WATtwuCiV9m+9ALxAZ
         gB0f+MeYH8vo0y7vLDoyCColulJsOBOHsO/m6nkEzJrmY5xx5oJTCrReAcE5M7U/0mQY
         pn4g==
X-Forwarded-Encrypted: i=1; AL+hErH6Mn0sOmtdv5W3h+oeq5LOzbwGm5Ps8ACKuQB+hZkYC6PWiwlCTn6i3xiq9SxIWYxHKF8g9qjZLKHqQ55f1M4g@lists.infradead.org
X-Gm-Message-State: AB4q+uGpfvPJeGcWQCsDN+JeKwu6trDjGpTFgJ9mCDZCuQkG1HeeNoee
	G/FdCtIWrKIVeDX2/uL3Vd/mt8yIOP4QXKbmeqEwlWAwdbghf97ktG+G
X-Gm-Gg: AZFdTZcxXGvIW3IaKvz0Ihbb8+mbNVN1X+SavVyQjynTcNxjThGdRZ2pPUKquuG0w3D
	ONl/RV2FOdSlN5vNPcQ+xKJPdF+dD+OG5J3I7FRKvfqmrbS+OE2QnWYunnpFF+pDcBZGEn6sAqA
	hSWBQoJu5eX8z5XXAPwciwkGraJAotT3TPtobXZFrNT2/BTizaEqSxDbygdc4Isesv8gwZsGsGG
	le0vUJ/NSeuKBGMXF5D54OA2EE3jEOA6wfkHTrftP4ypWpIhSwRurd97tVPVlMhVmqAzKCubswy
	CwOm8x3BpzaIo7aciS/OzAUNjdI6OlBO+HsGeiHYjCwH7EsQ5FjwNAtCQHK6Al82CHs8eOFQuZc
	Yxfou3KBjoRYp143digt7klD6pxkXJ1fDLWdQOAxyO/vmzD129KEVtIy+4oTlY9UKpb++C5ZrKm
	Qb6njkULNbu3rA6lOii4GmrVTvAff6QXYGUJgK2RM8PQBZ3W0KeCnw/cGcpbzYTz53iP+586pvp
	Q84dzpEVw36z7YnwDnBQjKu2MpevNZVGizXzsu5nNXUDYUV2Ysuntlin1RmeW2Z+eOP9nYr9W4R
	wL780RjrfUTE1FJDlcQKfNsvgNF/G406wkvzO0bdvGewRdHTRPlh7XHLsDLbTcnYgs0//05Ejoq
	X0liVE0Y09MMFyz/BvDJSQUoHHrAQ6ZIWZhPGDSaKbNqHCa5U
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr8090914eec.22.1796901991897;
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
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
Subject: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Thu, 10 Dec 2026 08:25:56 -0300
Message-ID: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032633_134888_20729F05 
X-CRM114-Status: GOOD (  19.50  )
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


