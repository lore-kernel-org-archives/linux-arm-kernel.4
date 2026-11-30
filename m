Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9FE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFfaZs63;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=NEepFVUV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H1To/lK32nSJQIv7MtDIhzGQIxn3cpBlDKH1xuIG2B4=; b=PFfaZs63g9zSnC
	VEEyv5R0QYoqJ+sxkjnyHeSpGN85E5gsgW58tkiK+tG2MBbvMkjRlaUHuF+R0H3KzQHVhrPCCP3DK
	xN58LHj8ZC0Oi4HD6Z+3ZDHeUuncVtJ6K0Vcx/zOBZ59R2EKvEvUSZIu6uLZrazTUpKb2DaO4cbtE
	9HQUJfcm/sT7/KjghvM4CNmNtZ38kbrKehtxS0Iywv1pF+kiW3eweSikeDEKl/IWr7XDqlANMdTZL
	kbHXUc5owva0o0FBbRyvOVR/b6TtCE/0YvvSD4qxqXJIcA5Ml7apUIINuqla2mHQObc1Mn8+EEWxX
	/U+7ISyGrIX8058q+OOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqp5-00000002tyr-2fWp;
	Mon, 30 Nov 2026 02:08:55 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqoo-00000002tqO-2pbd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:08:40 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1FDDA411A9;
	Mon, 30 Nov 2026 13:08:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H1To/lK32nSJQIv7MtDIhzGQIxn3cpBlDKH1xuIG2B4=;
	b=NEepFVUV9LMRufHvabHAOAffpUzkKrqYgIV8+jdhZOA7cCSCDfGLuj3vPw2G2vhaS1WLlI
	P4InS5KQhctT4pB0fhjU+hpmpJTmewpx2MtyBk+UVC0rq+sjfG6J2E3vEPtsvRi6ZNDcvt
	pofxxreyvhZDISiKx4U/R+fMSdvbhC2hAdJKPSWx1ZFJMdePsAneF2JjaTM1T1IZ6ZlCI2
	4v3EK+DKdOge4i2ySrDB0OVy1oQvXL2XWbTgGUYePoW1N1+XzZ/+8PbeUUQq+nQYDYyiGv
	4qYtEqhFucqHAzL+GVFx/DOLXn3z9WttQFVxiIf23VQ6vyP5Y86XAJXUoTCDcQ==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The sender (alastair@d-silva.org) perfectly matches
	the intended recipient mailbox (alastair@d-silva.org), and the
	content is a technical "RFC PATCH" regarding "soc: sunxi: sram" which
	is consistent with software engineering or kernel development.
	There are no phishing red flags, no urgency tactics, no suspicious
	links, and the From/Return-Path domains align perfectly with the
	mailbox's known identity.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 04/13] soc: sunxi: sram: Add A733 system-control RESCAL support
Date: Mon, 30 Nov 2026 13:07:49 +1100
Message-ID: <20261130020758.3593663-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180838_866691_F735CBDB 
X-CRM114-Status: GOOD (  14.44  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register a syscon regmap for the Allwinner A733 system control block so
consumers such as the HDMI TOP PHY can access the RESCAL calibration
register.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/soc/sunxi/sunxi_sram.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/sunxi/sunxi_sram.c b/drivers/soc/sunxi/sunxi_sram.c
index 2ccaeacf8c70..9651ed5c5c6c 100644
--- a/drivers/soc/sunxi/sunxi_sram.c
+++ b/drivers/soc/sunxi/sunxi_sram.c
@@ -328,6 +328,7 @@ EXPORT_SYMBOL(sunxi_sram_release);
 struct sunxi_sramc_variant {
 	int num_emac_clocks;
 	bool has_ldo_ctrl;
+	bool has_rescal_ctrl;
 	bool has_ths_offset;
 };
 
@@ -357,9 +358,15 @@ static const struct sunxi_sramc_variant sun55i_a523_sramc_variant = {
 	.num_emac_clocks = 2,
 };
 
+static const struct sunxi_sramc_variant sun60i_a733_sramc_variant = {
+	.num_emac_clocks = 2,
+	.has_rescal_ctrl = true,
+};
+
 #define SUNXI_SRAM_THS_OFFSET_REG	0x0
 #define SUNXI_SRAM_EMAC_CLOCK_REG	0x30
 #define SUNXI_SYS_LDO_CTRL_REG		0x150
+#define SUNXI_SYS_RESCAL_CTRL_REG	0x160
 
 static bool sunxi_sram_regmap_accessible_reg(struct device *dev,
 					     unsigned int reg)
@@ -373,6 +380,8 @@ static bool sunxi_sram_regmap_accessible_reg(struct device *dev,
 		return true;
 	if (reg == SUNXI_SYS_LDO_CTRL_REG && variant->has_ldo_ctrl)
 		return true;
+	if (reg == SUNXI_SYS_RESCAL_CTRL_REG && variant->has_rescal_ctrl)
+		return true;
 
 	return false;
 }
@@ -396,7 +405,7 @@ static const struct regmap_config sunxi_sram_regmap_config = {
 	.val_bits       = 32,
 	.reg_stride     = 4,
 	/* last defined register */
-	.max_register   = SUNXI_SYS_LDO_CTRL_REG,
+	.max_register   = SUNXI_SYS_RESCAL_CTRL_REG,
 	/* other devices have no business accessing other registers */
 	.readable_reg	= sunxi_sram_regmap_accessible_reg,
 	.writeable_reg	= sunxi_sram_regmap_accessible_reg,
@@ -424,7 +433,8 @@ static int __init sunxi_sram_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	if (variant->num_emac_clocks || variant->has_ldo_ctrl) {
+	if (variant->num_emac_clocks || variant->has_ldo_ctrl ||
+	    variant->has_rescal_ctrl) {
 		regmap = devm_regmap_init_mmio(dev, base, &sunxi_sram_regmap_config);
 		if (IS_ERR(regmap))
 			return PTR_ERR(regmap);
@@ -486,6 +496,10 @@ static const struct of_device_id sunxi_sram_dt_match[] = {
 		.compatible = "allwinner,sun55i-a523-system-control",
 		.data = &sun55i_a523_sramc_variant,
 	},
+	{
+		.compatible = "allwinner,sun60i-a733-system-control",
+		.data = &sun60i_a733_sramc_variant,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, sunxi_sram_dt_match);
-- 
2.53.0


