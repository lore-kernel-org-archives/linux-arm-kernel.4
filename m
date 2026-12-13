Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F3D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZjtlOwqK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ansyZbzqVc4rYrn9Esl7q/bzpmJdm/8oIkofP9DXoJo=; b=ZjtlOwqKAd+IKN
	XQFOPlyEebyFDiUbdsv5KZ9wjL8d8PJPzGXNxF7oIF3uG3inZ1U6aHa3nsZfPW3h9+zjZ29V7LFZy
	B62/mtXK68dRAtUTdkrRinOJRAW5p1Ts7I5MQMCIaSTTZqJcw3jLMVuidXQ5jkf0Zx9exDc0JFmDl
	0ZyiAtm7a8Lwn/A+KTeoBjMx0MttLFlxyyprQWVK+HvWh0mLia3742gYW1ECGu+6qDtm0GOOZHvYx
	UiXQr1euX9UqpCuLtGz4UouNxiRaUkICfRmsSwtGYGUlE1/yvx/8/bMtHX+XfuTJD2fYtI3O4CT8p
	V3RLXT5AVi3VfkOEHR5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhm-00000004gmI-0NbT;
	Sun, 13 Dec 2026 11:25:26 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchha-00000004gSA-4AIR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:18 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so1374806f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161113; x=1797765913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ansyZbzqVc4rYrn9Esl7q/bzpmJdm/8oIkofP9DXoJo=;
        b=lW21O/l5VT/UnBQXWKRtYUtzKKgZ5XNopTBIc6U/Ue+nDdBFIOCebbUFzQLCY45m0o
         lvty+PHMBNWqfHDvc+8jWc9dahvRoyxEDRQRxr6vx+ILrShka+tNTGN5qfiv7KvcVyiK
         yYVcO3UV/BtAwkT0Zmuz7YPFTsL3JGhDYoxQi9/XVJqUDER2xMRvV48bwVQoY66RLx1o
         AzfTZJqQYra5hPQ/rBIQq2biM4gJbq2S/K3B4qTiZhlwbVkXs0PRxhqcLIuyXMDyEqm6
         2PE3/1ZUM4Z7LuYJwvngLpI6Kw69G7WY+fYeQXrWf5v5Gam1WQiOjdFyM9oF4Z46f2o+
         oIIg==
X-Forwarded-Encrypted: i=1; AL+hErHnKUSMyU0CFYNp9Fr/ZZ2MX3fXlMJgFYxfbqE9lJgmQEtmtLEnHtdPoxd/+JSh7T686sxj6k/x3sL9TqvsPGFd@lists.infradead.org
X-Gm-Message-State: AB4q+uFM/InQmz1HNUcbV4SUfcCrZixU7dbIR8KM/Nzq3X/eiAQgby37
	bz+x52wtaADWXviobjw5y/zvvgk0ibfMTCxfEYFtaFvBHNNIVvFd5y05
X-Gm-Gg: AZFdTZf5e3iXwDaBTMVwr1RoFZpJD2eKuOopBFzQ3UyFs0B3beMjHiaQAbI05HvzmI1
	YJErPRccXL9EtB9Fu4o22KSbBjwgkL6jpx1gUm3aDSrirFn4IRa0vSCBtSvHUoVP+P0NDhwQEKN
	rpBJ/P+wzIwNThEHOfS2AdFSY5Qv0l9W6Khnrnncf2WCTIxksUylOsYrwgfky1i8TS5H3Q9XO5E
	LOWdHw2cia/goaQQeEl+pEmsiXLUTBfytbQNlCTSYgnCYXpnxHJY+ryb8pchqRm4vJiaCIowD1N
	RHzhLj/X6Vwzmei8t/hl5Qq5bhiMlA1/JxfEa/WVib5rcE4xqIU7ngLjiyW8MhZFNV3BdXFJ+qs
	y4rp94VQYpuTafEIH46xLP0HFwKDgAisn7CxyWHG3jA61gMj9f4bgwLclZ1eMx/n7TseaGIkQDd
	cfJGMBhMU+O5U8ueIB+0v+8ArNSPDakcnvD4nEJ4uX14Ht0PpxFakAkWOx6aYgEPrPgrn2J4ZjT
	Z1EeOtXr3ReGr/+3SFJLvCUmQx7uX4Mlg4hCxKSE7IIYcFDSDNp7+QX96oJiD8p56bKHusy4u/l
	5caFMH1VYF15DCmIVNVFXesUVwZ8+bZ+mDtBX7LCgpUYDKSj7Gimwel0lLSFISHjgl+idVCoxfe
	CCIC+m7G4gkOvwxJYpmd6XUsU
X-Received: by 2002:a05:6000:2503:b0:4a6:ac28:eb57 with SMTP id ffacd0b85a97d-4e55a8cecd9mr5308383f8f.17.1797161112938;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/10] phy: amlogic: phy-meson-g12a-usb2: add T7 support
Date: Sun, 13 Dec 2026 11:25:01 +0000
Message-ID: <20261213112510.961141-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032515_062840_E6AB291B 
X-CRM114-Status: GOOD (  23.71  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB does not work on the Amlogic T7. The chip has the G12A USB 2 PHY,
but some tuning values differ, and the port also has to be released
from reset and set to host mode in its own control registers. Without
this the port never becomes ready. The T7 values come from the vendor
kernel and are close to the S4 ones.

A warm restart also leaves the PHY stuck: USB works after power-on but
fails after a reboot with "Host took too long to start", until the
power is removed. A short reset pulse does not clear this state. The
PHY must be held in reset for a moment and then released.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-g12a-usb2.c | 95 ++++++++++++++++++++---
 1 file changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
index 5fe9d484d349..b20156ebf5a3 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
@@ -13,6 +13,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/regmap.h>
@@ -147,10 +148,21 @@
 #define RESET_COMPLETE_TIME					1000
 #define PLL_RESET_COMPLETE_TIME					100
 
+#define U2P_R0							0x0
+	#define U2P_R0_HOST_DEVICE				BIT(0)
+	#define U2P_R0_POWER_ON_RESET				BIT(3)
+	#define U2P_R0_ID_PULLUP				BIT(4)
+	#define U2P_R0_DRV_VBUS					BIT(5)
+#define U2P_R1							0x4
+	#define U2P_R1_PHY_READY				BIT(0)
+
+#define PHY_READY_TIMEOUT_US					1000
+
 enum meson_soc_id {
 	MESON_SOC_G12A  = 0,
 	MESON_SOC_A1,
 	MESON_SOC_S4,
+	MESON_SOC_T7,
 };
 
 struct phy_meson_g12a_usb2_priv {
@@ -158,9 +170,31 @@ struct phy_meson_g12a_usb2_priv {
 	struct regmap		*regmap;
 	struct clk		*clk;
 	struct reset_control	*reset;
+	void __iomem		*port_ctrl;
 	int                     soc_id;
 };
 
+static int phy_meson_t7_usb2_port_init(struct phy_meson_g12a_usb2_priv *priv)
+{
+	u32 val;
+
+	val = readl(priv->port_ctrl + U2P_R0);
+	val |= U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	val |= U2P_R0_HOST_DEVICE | U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	usleep_range(10, 20);
+
+	val &= ~U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	return readl_poll_timeout(priv->port_ctrl + U2P_R1, val,
+				  val & U2P_R1_PHY_READY, 10,
+				  PHY_READY_TIMEOUT_US);
+}
+
 static const struct regmap_config phy_meson_g12a_usb2_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
@@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = reset_control_assert(priv->reset);
+		if (!ret) {
+			fsleep(RESET_COMPLETE_TIME);
+			ret = reset_control_deassert(priv->reset);
+		}
+	} else {
+		ret = reset_control_reset(priv->reset);
+	}
 	if (ret) {
 		clk_disable_unprepare(priv->clk);
 		return ret;
@@ -224,7 +266,8 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
 	 * set, which is exactly what the A1 path adds here.
 	 */
-	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
 
 	regmap_write(priv->regmap, PHY_CTRL_R18, value);
@@ -248,14 +291,14 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_ADJ_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_VREF_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_DBG_1_0, 0);
-	/* S4 uses edge-drive trim 2; other SoCs use 3 */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 use edge-drive trim 2; other SoCs use 3 */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 2);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
 	regmap_write(priv->regmap, PHY_CTRL_R20, value);
 
-	if (priv->soc_id == MESON_SOC_G12A)
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R4,
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
@@ -263,13 +306,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 			     PHY_CTRL_R4_TEST_BYPASS_MODE_EN |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_1_0, 0) |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_3_2, 0));
-	else if (priv->soc_id == MESON_SOC_A1 ||
-		 priv->soc_id == MESON_SOC_S4) {
+
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R21,
 			     PHY_CTRL_R21_USB2_CAL_ACK_EN |
 			     PHY_CTRL_R21_USB2_TX_STRG_PD |
 			     FIELD_PREP(PHY_CTRL_R21_USB2_OTG_ACA_TRIM_1_0, 2));
 
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4) {
 		/* Analog Settings */
 		value = FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7);
 		if (priv->soc_id == MESON_SOC_S4) {
@@ -287,23 +332,39 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	}
 
 	/* Tuning Disconnect Threshold */
-	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF, 0) |
+	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF,
+			   priv->soc_id == MESON_SOC_T7 ? 3 : 0) |
 		FIELD_PREP(PHY_CTRL_R3_DISC_THRESH, 3);
-	/* S4 wants a higher HS disconnect reference than the other SoCs */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 want a higher HS disconnect reference than the other SoCs */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 3);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
 	regmap_write(priv->regmap, PHY_CTRL_R3, value);
 
-	if (priv->soc_id == MESON_SOC_G12A) {
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7) {
 		/* Analog Settings */
-		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
+		if (priv->soc_id == MESON_SOC_T7)
+			regmap_update_bits(priv->regmap, PHY_CTRL_R14,
+					   PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+					   FIELD_PREP(PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+						      2));
+		else
+			regmap_write(priv->regmap, PHY_CTRL_R14, 0);
 		regmap_write(priv->regmap, PHY_CTRL_R13,
 			     PHY_CTRL_R13_UPDATE_PMA_SIGNALS |
 			     FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7));
 	}
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = phy_meson_t7_usb2_port_init(priv);
+		if (ret) {
+			dev_err(priv->dev, "PHY not ready\n");
+			clk_disable_unprepare(priv->clk);
+			return ret;
+		}
+	}
+
 	return 0;
 }
 
@@ -348,6 +409,12 @@ static int phy_meson_g12a_usb2_probe(struct platform_device *pdev)
 
 	priv->soc_id = (uintptr_t)of_device_get_match_data(&pdev->dev);
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		priv->port_ctrl = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(priv->port_ctrl))
+			return PTR_ERR(priv->port_ctrl);
+	}
+
 	priv->regmap = devm_regmap_init_mmio(dev, base,
 					     &phy_meson_g12a_usb2_regmap_conf);
 	if (IS_ERR(priv->regmap))
@@ -391,6 +458,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
 		.compatible = "amlogic,s4-usb2-phy",
 		.data = (void *)MESON_SOC_S4,
 	},
+	{
+		.compatible = "amlogic,t7-usb2-phy",
+		.data = (void *)MESON_SOC_T7,
+	},
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);
-- 
2.56.1


