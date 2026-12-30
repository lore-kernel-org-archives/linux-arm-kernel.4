Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B113606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pz3WMZew;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Poaetcyt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k1XfyzDYZJ53Azq8YbUcopKPS5ganbK+TY9YI6Trm5c=; b=pz3WMZew/SC5TE
	XvNOX0//XlmU3nkwQdSyLPKcsM9aKEMjkj1UJS/gypZ69KvrYRhqgnk+LYZG/SOD8H9PszzhPoG2V
	Aq8gVbOsRLSIaZtslz3x8WIR/EjMGzzpZKtWZdqsHXXx9aK9etDx/5RZcu1+B8SmFkFQywYOQC2H2
	Xshupj2mKCBYYHQSsi96FyltcaJCxKsHkSTNVMfQdS9IQPvJQVPFiAtN95hvq7ysnONVPe83M1nwO
	QP7gqwXnpgNdfC3AxGyhBJlhp9hVVxGZe6HVWAeO4AG+VPTV8HA4Vv1HbId4ruiJizLCYhRyeBDfL
	3NHYyEheiaLB1y8I/ddw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYM-00000005I52-3zfR;
	Wed, 30 Dec 2026 09:01:02 +0000
Received: from mail-m60214.netease.com ([210.79.60.214])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYJ-00000005I2M-2SBx;
	Wed, 30 Dec 2026 09:01:01 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9ff551;
	Wed, 30 Dec 2026 17:00:55 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1 2/2] phy: rockchip: usbdp: Support DP lane polarity inversion
Date: Wed, 30 Dec 2026 17:00:12 +0800
Message-Id: <20261230090012.347079-3-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230090012.347079-1-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c62e571f03a8kunmc015dac67e782
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQk4aSFZCQxhJSENCTk
	9PTk9WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=PoaetcytCLq7WdxDcnTKKUc9auPb5TiieNfX7MtlwM8HKwrpgSHuSU0CwLmnETkdrkW0ejFaT6u7fmNrsKTKu9jp0eBj9Ly80crMkKFsNzYgXKYs1oWm0Or7dGQFfpLtsJc39fBJcx0RQyeSgSqEz2WojJs62DPNkLZPVLGI7gs=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=k1XfyzDYZJ53Azq8YbUcopKPS5ganbK+TY9YI6Trm5c=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010059_844368_C00D4770 
X-CRM114-Status: UNSURE (   8.97  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Add support for the rockchip,dp-lane-polarity-inverse property and
program the corresponding polarity inversion bit when configuring the
DP PHY.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 drivers/phy/rockchip/phy-rockchip-usbdp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rockchip/phy-rockchip-usbdp.c
index a8a73480283f..5700acb9c8ca 100644
--- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
+++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c
@@ -51,6 +51,7 @@
 #define CMN_DP_LINK_OFFSET			0x28c	/* cmn_reg00A3 */
 #define CMN_DP_TX_LINK_BW			GENMASK(6, 5)
 #define CMN_DP_TX_LANE_SWAP_EN			BIT(2)
+#define CMN_DP_TX_LANE_INV_EN			BIT(1)
 
 #define CMN_SSC_EN_OFFSET			0x2d0	/* cmn_reg00B4 */
 #define CMN_ROPLL_SSC_EN			BIT(1)
@@ -191,6 +192,7 @@ struct rk_udphy {
 	u32 dp_lane_sel[4];
 	u32 dp_aux_dout_sel;
 	u32 dp_aux_din_sel;
+	bool dp_lane_pol_inv;
 	unsigned int link_rate;
 	unsigned int lanes;
 	u8 bw;
@@ -984,6 +986,9 @@ static int rk_udphy_parse_dt(struct rk_udphy *udphy)
 	if (ret)
 		return ret;
 
+	udphy->dp_lane_pol_inv = device_property_read_bool(dev,
+							  "rockchip,dp-lane-polarity-inverse");
+
 	udphy->sbu1_dc_gpio = devm_gpiod_get_optional(dev, "sbu1-dc", GPIOD_OUT_LOW);
 	if (IS_ERR(udphy->sbu1_dc_gpio))
 		return PTR_ERR(udphy->sbu1_dc_gpio);
@@ -1332,6 +1337,9 @@ static int rk_udphy_dp_phy_configure(struct phy *phy,
 
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LINK_BW,
 				   FIELD_PREP(CMN_DP_TX_LINK_BW, udphy->bw));
+		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LANE_INV_EN,
+				   FIELD_PREP(CMN_DP_TX_LANE_INV_EN,
+					      udphy->dp_lane_pol_inv ? 1 : 0));
 		regmap_update_bits(udphy->pma_regmap, CMN_SSC_EN_OFFSET, CMN_ROPLL_SSC_EN,
 				   FIELD_PREP(CMN_ROPLL_SSC_EN, dp->ssc));
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_RSTN_OFFSET, CMN_DP_CMN_RSTN,
-- 
2.34.1


