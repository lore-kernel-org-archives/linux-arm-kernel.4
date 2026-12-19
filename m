Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD7C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 06:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vCRF4ZIL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CAzs+lJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=; b=vCRF4ZILg6KEIW9ll6S4O4f493
	mF4Enqvl97EDn7kMGJlYHvVekLGq8ZlVmbTg345E8SQKCd3qQ704tcORdYXcVqBuAEn+lf10MNrTw
	RzMOI4Ggj90iqOtrEv6Rnp3E0t/tofwM2dtf4BGOtJFtF6xIinUjxYG1Dg/wavyLboGOXSHnp1+PJ
	NmAhO0wO3QwFOjfuQFX9T3R8iQmVxuGDTEpcEP9uFJljeKeN0GP1Kvc5WxlXS8WudSsIi6XciRj/7
	35dUgAlUEojHf8DOoP6Oo7yT7vU+C/UizQUgHFl8kUZfQXoLDfK9+c3O95g6zZY8Sk7sY7m6quNgD
	kpyRkGIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenqJ-00000004CvP-1A4c;
	Sat, 19 Dec 2026 06:22:55 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenp0-00000004CTP-3k9f
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:39 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f53522770cso21328145ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 22:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661292; x=1798266092; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=;
        b=CAzs+lJ7Q1xwgVa3R2l+pug99H1dkeRDEYmRDDIFWPRnGOXAMO6OyiadeI27A0ubhP
         okteW0CcxnBi8MuH9LhFXM0zvFoQGKwGtXidHoZK6ImAwXafft+TLgN9zbw1hHxjjCF4
         P/Acd3/3h+R45j3mpEv/xo2Hq2/e3trCMrRBBQ9EfunqboiLsMNm3Q2+6e/FPKnfHJSS
         GZj3kix5TdkOVtuzkIpR8rPm4hpeJa6cmzzOKlMhls+gkjFcbZHHFEm0VPKGOGzzNEkS
         ZSmdOjrJzqi/6A25MLtVuDztgnFwyl2i6vV1/PlsnjiBnT68HYIO73i4f2b2M9PI65/S
         R+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661292; x=1798266092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaiyvFEtmuOua2ppg1yC2Ygba/CXbrX9UzhNSjTKblI=;
        b=fF8a2PxeYCNYzphEqYrQKi6qPfj0EmKVrogfPzVPSUVlII4kgZSzWsLWDQ99Q9fImZ
         p/3tDIpafVBbyqqjADGqWDoyT+ftFh0HymHC63x20ZUDvTMcQHt+3u/fAdnqkxlO7A3P
         Vv7tk7LHnucHMTqoRSHFEqrANOPkSR+i71eRSZA54/cy+tkxHWXwUs4H+G0DUQRTompj
         jJ93+/JmRBe8SBaVVXDDRIkr0KlQ3QxuWWlsz9PeTav41T7zlZO34Evprd8AdIaP7KKA
         4K0nHuQA+ivHM2qWOgNcRs2fCACYwLbcdqPt4pMMxV/qDIqxuOwkLQsevbk+KL+x38nt
         d3Gw==
X-Forwarded-Encrypted: i=1; AL+hErELPNy4B3A+DPfQXPNwd4sW6L7GuM1rFLgfF4YB4t00/fC3nO4U0iC/spQBXZfR1gEaZu0yPq/mW09DS/LcwnE7@lists.infradead.org
X-Gm-Message-State: AB4q+uE6K/z0NHo5xMNfxV1gAr7tXO4q0mtU5mzimwDYqg897EB6nCCy
	T1bLbQa76ko9I0pIpglLEiEJPA8mqNAZp7ggxMt+lamcMyqlinHrmIHb29/+66B9Hht4lN2BDUo
	YpIamzBfgMJk1S9aidg==
X-Received: from plxm11.prod.google.com ([2002:a17:902:db0b:b0:2f5:3bb2:19f3])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce10:b0:2f5:837c:f95d with SMTP id d9443c01a7336-2f58cca1a79mr7186235ad.13.1797661291472;
 Fri, 18 Dec 2026 22:21:31 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:22 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=9722; i=rdbabiera@google.com;
 h=from:subject; bh=ZrDTmTOOYjJCmSUsUiTji7p5iNS3rJLAk+4AYrwVG7Y=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlOLOXrvcUtQsOveAwATLf+ud4rS8c1MZ5Nd01/84L
 TRD5nl4RykLgxgXg6yYIgt3ySXpU+F7HTisihfAzGFlAhnCwMUpABPxNWNkeN3GWr8uqqE/0blT
 o+Hta7aXJ5/JaG1o/bbNffvSu4vuMzIy/H8ds1nbK/drZYVoqFZEWpS61vUbHo4switVr8Q8M2P iBQA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-15-rdbabiera@google.com>
Subject: [PATCH 6/7] phy: google: Add USB3 API for the STAR 6887553 DWC3 soft
 reset workaround
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222134_953330_7FF58E1C 
X-CRM114-Status: GOOD (  27.15  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On DWC_usb31 2.10a and earlier, a controller soft reset can break the
controller's handshake with the ComboPHY Type-C Assist (TCA) block,
causing TCA mode switches to fail (Synopsys STAR 6887553).

Map the already-defined "usb3_core" register region and export three
workaround helpers for the DWC3 glue:

- google_usb3_phy_mplla_force_off(): force the MPLLA off via its enable
  override and poll until it turns off.
- google_usb3_phy_mplla_override_release(): release the override and
  hand the MPLLA back to the PHY.
- google_usb3_phy_set_ss_rxdet_disable_override(): enable or disable
  overriding ss_rxdet_disable to 0 to mask the TCA request.

Enable the ss_rxdet_disable override during USB3 PHY init as well so it
stays masked until the glue releases it after a reset. The helpers may
be called from atomic context (under xhci->lock), so they do not sleep
or take phy_mutex.

Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 MAINTAINERS                        |   1 +
 drivers/phy/phy-google-usb.c       | 146 +++++++++++++++++++++++++++++
 include/linux/phy/phy-google-usb.h |  38 ++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 include/linux/phy/phy-google-usb.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 3839407e89f7..7d559f6a290c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11434,6 +11434,7 @@ F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
 F:	drivers/usb/dwc3/dwc3-google.c
 F:	include/dt-bindings/clock/google,gs101*
+F:	include/linux/phy/phy-google-usb.h
 K:	[gG]oogle.?[tT]ensor
 
 GPD FAN DRIVER
diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..d441c4c4a985 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -16,6 +17,7 @@
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
+#include <linux/phy/phy-google-usb.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
@@ -60,11 +62,25 @@
 #define TCA_CTRLSYNCMODE_CFG1_OFFSET 0x24
 #define TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL GENMASK(19, 0)
 #define TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL_100MS 0x1e85
+#define TCA_CTRLSYNCMODE_DBG2_OFFSET 0x30
+#define TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN GENMASK(11, 0)
+#define TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_VAL GENMASK(27, 16)
+#define CTRL_IF_OVRRD_SS_RXDET_DISABLE BIT(3)
 #define TCA_PSTATE_0_OFFSET 0x50
 #define TCA_PSTATE_0_UPCS_LANE0_PHYSTATUS BIT(8)
 
+/* USB3_CORE */
+#define SUP_DIG_MPLLA_OVRD_IN_0_OFFSET 0x12
+#define SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_VAL BIT(0)
+#define SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN BIT(1)
+
+#define SUP_DIG_ASIC_OUT_0_OFFSET 0x98
+#define SUP_DIG_ASIC_OUT_0_MPLLA_STATE BIT(1)
+
 #define GPHY_TCA_DELAY_US 10
 #define GPHY_TCA_TIMEOUT_US 110000
+#define GPHY_MPLLA_DELAY_US 10
+#define GPHY_MPLLA_TIMEOUT_US 10000
 
 enum google_usb_phy_id {
 	GOOGLE_USB2_PHY,
@@ -158,6 +174,7 @@ struct google_usb_phy {
 	unsigned int usb2_cfg_offset;
 	void __iomem *usbdp_top_base;
 	void __iomem *usb3_tca_base;
+	void __iomem *usb3_core_base;
 	struct google_usb_phy_instance *insts;
 	/*
 	 * Protect phy registers from concurrent access, specifically via
@@ -225,6 +242,22 @@ static int wait_tca_xa_ack(struct google_usb_phy *gphy)
 	return ret;
 }
 
+static void set_ss_rxdet_disable_override(struct google_usb_phy *gphy, bool ovrd_en)
+{
+	u32 reg;
+
+	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_DBG2_OFFSET);
+	if (ovrd_en)
+		reg |= FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN,
+				  CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	else
+		reg &= ~FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_EN,
+				   CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	reg &= ~FIELD_PREP(TCA_CTRLSYNCMODE_DBG2_CTRL_IF_OVRRD_VAL,
+			   CTRL_IF_OVRRD_SS_RXDET_DISABLE);
+	writel(reg, gphy->usb3_tca_base + TCA_CTRLSYNCMODE_DBG2_OFFSET);
+}
+
 static int program_tca_locked(struct google_usb_phy *gphy)
 	   __must_hold(&gphy->phy_mutex)
 {
@@ -392,6 +425,12 @@ static int google_usb3_phy_init(struct phy *_phy)
 	set_pmgt_ref_clk_req_n(gphy, true);
 	struct google_usb_phy *pmgt_ref_clk_req_dev __free(pmgt_ref_clk_req_n) = gphy;
 
+	/*
+	 * STAR 6887553: mask Type-C requests until the first controller soft
+	 * reset has completed
+	 */
+	set_ss_rxdet_disable_override(gphy, true);
+
 	ret = clk_bulk_prepare_enable(inst->num_clks, inst->clks);
 	if (ret)
 		return ret;
@@ -472,6 +511,107 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.power_on	= google_usb3_phy_power_on,
 };
 
+/**
+ * google_usb3_phy_set_ss_rxdet_disable_override - control ss_rxdet_disable override
+ * @_phy: initialized USB3 PHY
+ * @ovrd_en: true to override ss_rxdet_disable to 0, false to release it
+ *
+ * Part of the Synopsys STAR 6887553 workaround. Hold enabled across a
+ * controller soft reset to mask TCA requests.
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL.
+ */
+int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *_phy, bool ovrd_en)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	set_ss_rxdet_disable_override(gphy, ovrd_en);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_set_ss_rxdet_disable_override);
+
+/**
+ * google_usb3_phy_mplla_force_off - force the ComboPHY MPLLA off
+ * @_phy: initialized USB3 PHY
+ *
+ * Part of the Synopsys STAR 6887553 workaround. Call before asserting the
+ * soft reset and undo with google_usb3_phy_mplla_override_release().
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL, or -ETIMEDOUT on timeout.
+ */
+int google_usb3_phy_mplla_force_off(struct phy *_phy)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+	u16 reg;
+	int ret;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	reg = readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+	reg &= ~SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_VAL;
+	reg |= SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN;
+	writew(reg, gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+
+	ret = readw_poll_timeout_atomic(gphy->usb3_core_base + SUP_DIG_ASIC_OUT_0_OFFSET,
+					reg, !(reg & SUP_DIG_ASIC_OUT_0_MPLLA_STATE),
+					GPHY_MPLLA_DELAY_US, GPHY_MPLLA_TIMEOUT_US);
+	if (ret) {
+		dev_err(gphy->dev, "wait for mplla off timed out\n");
+		return ret;
+	}
+
+	/* Let the MPLLA settle before the controller reset is asserted */
+	udelay(10);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_mplla_force_off);
+
+/**
+ * google_usb3_phy_mplla_override_release - hand the MPLLA back to the ComboPHY
+ * @_phy: initialized USB3 PHY
+ *
+ * Part of the workaround for Synopsys STAR 6887553. The DWC3 glue calls this
+ * once the controller soft reset has been initiated.
+ *
+ * Context: Any context.
+ * Return: 0 on success or if @_phy is NULL.
+ */
+int google_usb3_phy_mplla_override_release(struct phy *_phy)
+{
+	struct google_usb_phy_instance *inst;
+	struct google_usb_phy *gphy;
+	u16 reg;
+
+	if (!_phy)
+		return 0;
+
+	inst = phy_get_drvdata(_phy);
+	gphy = inst->parent;
+
+	reg = readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+	reg &= ~SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN;
+	writew(reg, gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(google_usb3_phy_mplla_override_release);
+
 static struct phy *google_usb_phy_xlate(struct device *dev,
 					const struct of_phandle_args *args)
 {
@@ -570,6 +710,12 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(gphy->usbdp_top_base),
 				    "invalid usbdp top\n");
 
+	gphy->usb3_core_base = devm_platform_ioremap_resource_byname(pdev,
+								     "usb3_core");
+	if (IS_ERR(gphy->usb3_core_base))
+		return dev_err_probe(dev, PTR_ERR(gphy->usb3_core_base),
+				    "invalid usb3 core\n");
+
 	gphy->usb3_tca_base = devm_platform_ioremap_resource_byname(pdev,
 								    "usb3_tca");
 	if (IS_ERR(gphy->usb3_tca_base))
diff --git a/include/linux/phy/phy-google-usb.h b/include/linux/phy/phy-google-usb.h
new file mode 100644
index 000000000000..323616715f6a
--- /dev/null
+++ b/include/linux/phy/phy-google-usb.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * phy-google-usb.h - Google USB PHY interface for the Tensor DWC3 glue
+ *
+ * Copyright (C) 2026, Google LLC
+ */
+
+#ifndef __PHY_GOOGLE_USB_H
+#define __PHY_GOOGLE_USB_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct phy;
+
+#if IS_ENABLED(CONFIG_PHY_GOOGLE_USB)
+int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *phy, bool ovrd_en);
+int google_usb3_phy_mplla_force_off(struct phy *phy);
+int google_usb3_phy_mplla_override_release(struct phy *phy);
+#else
+static inline int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *phy,
+								bool ovrd_en)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int google_usb3_phy_mplla_force_off(struct phy *phy)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int google_usb3_phy_mplla_override_release(struct phy *phy)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* __PHY_GOOGLE_USB_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


