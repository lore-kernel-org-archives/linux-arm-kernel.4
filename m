Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1619606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KaTdaDXz;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kLP+JuLX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=; b=KaTdaDXz0xSZ6tKyXLvKsYtU5o
	iTpCEvY+ti3fpMalgJJJRBniLmSbOz87WVlezGpsqlJ1jLvREVO9SCXe6gtCiEZytcwPB7/6UQKyc
	RmYjnSJ34QMDAt4vGb+YaScmtiJo7lIkGZmiJYvJyR10Ohm1reW4ZzJb0Upc8vSB7k61nNFh+Csb5
	NqD6S9H9R/JBZ957d2nEyRPyBGd4gvonxe4Z4fKsnCl7REefaO29kpLHOtxlwGae8hoVQ6YUqOMJv
	3JD3mKWJA4ARg8GT2UxlOylUcb0gr7Is8HqJdxRr0CL9cXI9dJlJgOWFSLZXAkEMJRFtcbwdkQ94R
	elakHF0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyJJ-0000000AZy9-2R0O;
	Tue, 22 Dec 2026 11:45:41 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyJG-0000000AZxI-1Drm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:45:40 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c56ac34384bso126273966b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 03:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797939936; x=1798544736; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=kLP+JuLXF8wW34CYsXrHTNH42iuIJ5ZMX7K7RXsOkqoxOyQyixaHEnEd/FNYwWCo0D
         cBEzk8tiROPxhQMB8Q374t9NZ45jEHhTF+G38MoEb8E34Onf0zSnSzpeftN64GO6bcJ6
         Sbm2yCOiPSV7t63WBGtAaM170pK9VjU0J4gR7y58Lt0Y6fz8qAFjDvb7J0GUfl4ZMCIZ
         7KWGzsO4E/HvTt9pTLgQQaxy23rNgBRNRxfTj2B/E7pgkZYCHrnjDjGa4mmMTb6qFclY
         R3TE2sW83sU0oi/knvXncxejw/4Sol/c2TBmp9Pm0wuYiKZm2KlCLxyBgbRZGYI4GpQR
         N/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939936; x=1798544736;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=I4G8F+1mjKwOBRvRm7lOojFHMQ+obbRncuJGENgFFTJrT7JQfsbzHlP0F2b7PDdqzK
         atx+AVeuzgZ77/E24bM7mI1sz8ze1aDx/hSUb4FHwhecbsVL81pavJejmPUTtpXbfeBO
         kwHdpBikQICh/PVpvm4iUpShv3Gpbsx251Up7lrcqZnjcYdD2Y5r4zkpEN4YkU8vUSWN
         i4Wm8ElYWEMsDM4j6wUckIQO89IR2BUgestvvOABRDNLlfe3TkjpD5HO/Ewo2LJPnZq/
         QmQqEGGJTF7iSQJKtk+u3D9CTiJjNtxSa93SVg22GZOlbnW3B6WhVc7mvtYBweoXp2EQ
         IhdA==
X-Gm-Message-State: AB4q+uG3iHlak89yCllUAO2ETnPeds7lRnYK6ZlSOGTHEpz4cUW3FVAL
	QYL2eciqMQNVyhnHv63vySI9+stkdkzTjvzYXIOJokb75BuzwZrHiXLGPDFntsjos+U=
X-Gm-Gg: AZFdTZdsUNb7YtdxfCMJsbzXgMVwA+fdNxpOf4kTVMhXYhKixBGbKwYP0bCSV7FfQ0U
	zHgZzCYzzOxjSZUkTLOgk8WKra0C6MtmAD1zSHPYTRDFofchdUgZNnAWihvV44nmJzQx21gnivP
	FsTw7LRYzuTNTHDAlvFR8DQ4EglbAo55fbOLsjL0r66Mb3vXBSTKQC4DPYAmXvmFpQSUUZLgCCo
	3qINpdj/ynubTBnMH8K3/HhxhkTJJdlSnSqTRFOzAaJ6V4rxLHwalX2FGGWWoQF/KqsNzdf14En
	xBdu6iJCndwJVJJyUJcbBMlq70rfg6+5UPQiedoCVsA/fb0T3LDtjgDGDqUKIM26e7xpCGmwKOF
	dxy4BX7CvwYP9FouNT7LrfsfuN3WNtm+7sdyouvKXrAy60nfNqmmPIM/ARSb7DH9Jwt2rb7045l
	+Iik5/Nu8oMkY/nwYxm5Ws7Ypcb7434l3NKgX+WETuqcl9oY50Zc/sxNOVBwqeE4WP97j2YzIom
	MvPwq0mYofznDQjOH5o1UltS6lcs5cVrrr3bxfrpFGNzIk3/AkKULhSPLIcJRa5pAQ9MeATHMhZ
	NQL2WvcaFpEGEGS37KfI13EYreo8kZ7wKn5ET9BQpWklh2IBPwO5THk1eYmethyQixJ3ROfoV2x
	ZKO1M72g0zFCOjH9Z9CXZoVwTA2QJpf1xSLOioOA=
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id a640c23a62f3a-c59ea9393bamr121506766b.46.1797939936018;
        Tue, 22 Dec 2026 03:45:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm239603666b.85.2026.12.22.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:45:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 11:45:34 +0000
Subject: [PATCH] phy: phy-google-usb: skip continuous RX adaptation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rx-cca-v1-1-52555e5411ef@linaro.org>
X-B4-Tracking: v=1; b=H4sIAN5iKmsC/yXMQQqDQAxA0atI1gY6oVjtVcTFTEw1RaxMnGIR7
 96pXb7F/zuYRBWDe7FDlLeavuYMVxbAo58HQe2zgS5UOXI1ToPHZGEZPxg3ZPZIHG7XqqbehwZ
 yt0R56HY+2+5vS+EpvP5GcBxf2oBkGHUAAAA=
X-Change-ID: 20261218-lga-usbphy-rx-cca-2cb74682dab9
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, 
 RD Babiera <rdbabiera@google.com>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_034538_369299_D445B9C0 
X-CRM114-Status: GOOD (  14.61  )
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

On Google Tensor G5 (Pixel 10, ROM firmware v2.18.0), a SuperSpeed link
drops into SS.Inactive ("Erratic Error [U0]") after ~75-80 seconds in U0
because the ComboPHY ROM firmware's mission-mode RX continuous
calibration and adaptation (CCA) loop ramps VGA_ADPT_CODE from 0x0a0 to
0x1e0, triggering RX 8b10b decode errors in GDBGLNMCC until LTSSM
Recovery fails.

Map the "usb3_core" register block already required by the
google,lga-usb-phy binding and, once the PHY exits reset in
google_usb3_phy_init(), set the mission-mode skip bits for RX phase/DFE
slicer calibration, VGA/DFE continuous adaptation, and figure-of-merit
evaluation in RAWLANEAONX_DIG_RX_CONT_ALGO_CTL. The skipped stages match
the workaround in Synopsys cases 01698072 and 01706410 (slicer
calibration and VGA/DFE adaptation) together with the figure-of-merit
skip in ComboPHY firmware v2.27. The broadcast always-on register covers
both Type-C orientations and persists across P3 power gating, while
start-up RX adaptation and continuous AFE, duty-cycle-correction, and
reference-level stages remain enabled.

DWC3 holds GUSB3PIPECTL.SUSPHY clear while the TCA transitions to
No-Connection, keeping the PHY in P2 so usb3_core APB accesses avoid
static power-gating timeouts.

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Tested on Google Pixel 10 (frankel) and Pixel 10 Pro (blazer) at
SuperSpeed (5 Gbit/s):

- The skip bits apply at every link rate; testing covered SuperSpeed
  (5 Gbit/s) only.
- A 150 s continuous-U0 ADB stream soak holds U0 with constant RX VGA
  code and zero GDBGLNMCC errors (previously dropped into SS.Inactive
  after ~75-80 s).
- Applies cleanly on next-20261217 and independently of
  "phy: phy-google-usb: reset USB3 PHY before init".
---
 drivers/phy/phy-google-usb.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..e8e3efcc2e93 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -20,6 +22,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
+#include <linux/types.h>
 #include <linux/usb/typec_mux.h>
 
 /* USB_CFG_CSR */
@@ -49,6 +52,15 @@
 #define UPCS_PIPE_CONFIG_PG_MODE_STATIC BIT(6)
 #define UPCS_PIPE_CONFIG_LANE_RESET_NO_PG_EXIT BIT(9)
 
+/* USB3_CORE */
+#define RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET 0xe206
+#define RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT BIT(1)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT BIT(2)
+#define RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT BIT(5)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT BIT(6)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT BIT(7)
+#define RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT BIT(8)
+
 /* USB3_TCA */
 #define TCA_INTR_STS_OFFSET 0x8
 #define TCA_INTR_STS_XA_ACT_EVT BIT(0)
@@ -157,6 +169,7 @@ struct google_usb_phy {
 	struct regmap *usb_cfg_regmap;
 	unsigned int usb2_cfg_offset;
 	void __iomem *usbdp_top_base;
+	void __iomem *usb3_core_base;
 	void __iomem *usb3_tca_base;
 	struct google_usb_phy_instance *insts;
 	/*
@@ -355,6 +368,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	struct google_usb_phy_instance *inst = phy_get_drvdata(_phy);
 	struct google_usb_phy *gphy = inst->parent;
 	int ret = 0;
+	u16 reg16;
 	u32 reg;
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
@@ -410,6 +424,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/*
+	 * On Tensor G5 ROM firmware (v2.18.0), mission-mode RX continuous
+	 * calibration and adaptation (CCA) drives VGA gain up after ~75s in
+	 * U0, causing 8b10b decode errors and dropping the link into
+	 * SS.Inactive. Skip the mission-mode RX slicer calibration, VGA/DFE
+	 * adaptation, and FOM stages while keeping start-up adaptation and
+	 * continuous AFE, DCC, and reference-level stages enabled.
+	 */
+	reg16 = readw(gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+	reg16 |= RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT;
+	writew(reg16, gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+
 	gphy->phy_state = COMBO_PHY_INIT_DONE;
 
 	retain_and_null_ptr(rst_dev);
@@ -570,6 +603,12 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(gphy->usbdp_top_base),
 				    "invalid usbdp top\n");
 
+	gphy->usb3_core_base = devm_platform_ioremap_resource_byname(pdev,
+								     "usb3_core");
+	if (IS_ERR(gphy->usb3_core_base))
+		return dev_err_probe(dev, PTR_ERR(gphy->usb3_core_base),
+				     "invalid usb3 core\n");
+
 	gphy->usb3_tca_base = devm_platform_ioremap_resource_byname(pdev,
 								    "usb3_tca");
 	if (IS_ERR(gphy->usb3_tca_base))

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-lga-usbphy-rx-cca-2cb74682dab9

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


