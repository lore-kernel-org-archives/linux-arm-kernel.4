Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66194606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBK5+NDk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OQs0SzPb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=; b=RBK5+NDkX9ZFFM
	H1fcIpGI98CfN8vBBH9tq51Yb7aUl8cv4LhC8qx/MYNNmULQg42wOU8MzBbTrv5tDUkKvm1/v4bjd
	8DgJV0O+Cq5habsO1O/ULoIsFtFmcPZOdhr+FNnaPxTWBTW6JwlzGwV+mrR/8fx603H8jB99/rJSZ
	WVbbgtlftjyl3XnLwiyXkPb+mNBx+dljMhAcqvyCILzkB7cnyr8s6eHkp7HllWthD6twmLiwwj60L
	ZeTDzAIIH6Vq6cJGtblw2DAxND1X678L084duadKz904qJa0zFwc5795B/zB0bFU0dqk7vyHKt9Wo
	3UE0WxpPeb5IgQ1rW95A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEa-0000000EE2P-11Up;
	Wed, 16 Dec 2026 15:48:04 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEJ-0000000EDvW-1tqI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:52 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1820014f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436065; x=1798040865; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=OQs0SzPboi7L5e9kaIf0rWyBZ77JpRKFpjSRfdnrZX2YpqYovW3XevFWMOBnzZQe5b
         H44LGPZaelwX/XLmHFhcNf0koZpHzcmQCUER9+JqJAz6UTn6jBOsVmB0w6BrS6dyUM7w
         aEyvONzL1PyVtlsJCu6L1eltOZVLJ+nnQqkBX1e7rog9/OspIzroQ7u/WXfcntJXzqsu
         ksb6aGPg+6t2Xr8w1rDhmjq0utHVkJvES4gX0M9hT3FbwcTK4Ecm2QuRfGw+zddyuxEO
         bJ6ptk8+6POxxly7Ob1wMKhOobuYrhUeWaWY7LARriqpg1c+Z2Jv+SG/OmARkMl3W4z7
         X0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436065; x=1798040865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=HJgOOkchtwV/o0qcnhPeLeqBjiNNxkdYrK+xtqyL/VfJdA1z4Ci9BSJ6CB5LZTAlHS
         izFeCW59YfmwNcnSZO5X/rMW2dIcambPXw4U6BR3WYRIgqtGXUaggO2xpQFll4d59+YL
         9WT+Ust3vmKQHyjJ550buAtaByAdcQ32TLyGwjUlLKwtQ3ZjZn9HwIBs8IezG5s4UQEr
         V6pPz6rl23qBk4/FmW6LsScABPCoWKc8GfthDAmh83doUmcTJ674sl3EcFStyMGz0c7G
         CKsPt7k9uVGF8pK0uRpbgWaPX4OC8I0vXX+mWzMo7bH0EMURsxp4wz5m/5ZQacXiv8LN
         +Hww==
X-Forwarded-Encrypted: i=1; AL+hErFuKv1jA6Rm36HEj3ka5vrimydycFihqjrt5ZFZvZxZFmHTZrFg9eWwlqHyQOqTCO3RcFQswBdvUWn4nKT/uQj6@lists.infradead.org
X-Gm-Message-State: AB4q+uHJh/L+wXyzwJS5zJCzY9u8lueT+Q8v6R87Sn2nqkemTc0ja2o6
	0TPibEMwr53ZVyz+dlWlGowGmsy/qa2ti+BphKhaIF78D6EJxi1lS53lSo9QGNWeERA=
X-Gm-Gg: AZFdTZfTt+lvx9QYkiKi6zuh36z97PHC3ZDYI+q+LW8hcmIhG3cCG2XwV8RejSdnN+F
	koyUnDDoItrslY/uNK9O9x5j32HafDo7SYgnbarhBYR/gd8lhQuEdiGnh//LSt1jTwzKCSQNTYT
	rqZr3muZaop/UOEChdEEJwl6pxaWNTdD8wAHDpNd5kPZUSCATtU49Bw1puqIsQQAqtDD2r13SbL
	oQdBBN2oeatr0gTjfJll25C3vqXh9v4CggwJZL6YF1rL0pMX1J5B4ZR0J46v8bpDoGvrC9CRNLq
	hVIGWiVK+kJ7nZggVppbH+xc8fZq/Av5L0b4G6v6bFpjsOHqyPMlNyEd4afZ5kwwS6QGQID8CBj
	mOr7t2vFC6tgzbE6LkyRDbTXHRmuOcwdsS1QWXFcpnq0i8aECLRT9TTMr/V5DVH1CFDfQirDPKF
	aAAS0QUkIyfJvpqn9Ka6r/FbVD/llteVhoPE4a7/FZ51wtQo4jxuIa+hr3w+GJ5GWLs29w3J+Vk
	n3on2UeQmgv+em2YcZ5eGEzhp16Kutp4q91P7WassnxXqjx4oqzZwD/PTPo2ZtU1OLGeB8x8K3Y
	fYhucnf4gAaKEO95skm50uWVMl3aS+GwmSSs8/R0YqvFiHmMhhZkzQ/gBRoMoSSylF6wU21PrXi
	kVw==
X-Received: by 2002:a05:6000:268a:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ea5c7f1da4mr5820636f8f.34.1797436065410;
        Wed, 16 Dec 2026 07:47:45 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:39 +0000
Subject: [PATCH v3 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-2-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074751_164956_DF07AC07 
X-CRM114-Status: GOOD (  23.85  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPUEB reports the GPU temperature in the shared memory that
mtk-mfg maps, but mtk-mfg does not read it, so no thermal zone can
use it.

Create an auxiliary device for a thermal driver, and export to it
a function that returns the temperature reported by the GPUEB.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/pmdomain/mediatek/Kconfig            |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 35 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++
 3 files changed, 49 insertions(+)

diff --git a/drivers/pmdomain/mediatek/Kconfig b/drivers/pmdomain/mediatek/Kconfig
index a2eb704a773c..b7c0fa40b9cf 100644
--- a/drivers/pmdomain/mediatek/Kconfig
+++ b/drivers/pmdomain/mediatek/Kconfig
@@ -32,6 +32,7 @@ config MTK_MFG_PM_DOMAIN
 	depends on PM
 	depends on OF
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	select MAILBOX
 	select PM_GENERIC_DOMAINS
 	imply MTK_GPUEB_MBOX
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..13037ba0e2ec 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2025, Collabora Ltd.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/completion.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
 #include <linux/units.h>
 
 #define GPR_LP_STATE		0x0028
@@ -275,6 +277,7 @@ struct mtk_mfg {
 	struct mtk_mfg_mbox *gf_mbox;
 	struct mtk_mfg_mbox *slp_mbox;
 	const struct mtk_mfg_variant *variant;
+	bool eb_running;
 };
 
 struct mtk_mfg_variant {
@@ -725,6 +728,8 @@ static int mtk_mfg_power_on(struct generic_pm_domain *pd)
 	if (ret)
 		goto err_eb_off;
 
+	WRITE_ONCE(mfg->eb_running, true);
+
 	/* Don't try to set a OPP in probe before OPPs have been read from EB */
 	if (mfg->gpu_opps) {
 		/* The aforementioned deferred setting of pmdomain's state */
@@ -753,8 +758,11 @@ static int mtk_mfg_power_off(struct generic_pm_domain *pd)
 	struct device *dev = &mfg->pdev->dev;
 	int ret;
 
+	WRITE_ONCE(mfg->eb_running, false);
+
 	ret = mtk_mfg_power_control(mfg, false);
 	if (ret) {
+		WRITE_ONCE(mfg->eb_running, true);
 		dev_err(dev, "power_control failed: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
@@ -908,6 +916,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/**
+ * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
+ * @adev: the auxiliary device created by mtk-mfg
+ * @temp: the temperature in millidegrees Celsius
+ *
+ * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB does not
+ * update the temperature then.
+ */
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
+{
+	struct mtk_mfg *mfg = dev_get_drvdata(adev->dev.parent);
+
+	if (!READ_ONCE(mfg->eb_running))
+		return -ENODATA;
+
+	*temp = (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
+		MILLIDEGREE_PER_DEGREE;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");
+
 static int mtk_mfg_probe(struct platform_device *pdev)
 {
 	struct mtk_mfg *mfg;
@@ -1024,6 +1054,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_power_off;
 
+	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
+		ret = -ENODEV;
+		goto err_power_off;
+	}
+
 	ret = of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");
diff --git a/include/linux/soc/mediatek/mtk-mfg.h b/include/linux/soc/mediatek/mtk-mfg.h
new file mode 100644
index 000000000000..8ca41b7faffd
--- /dev/null
+++ b/include/linux/soc/mediatek/mtk-mfg.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#ifndef __MTK_MFG_H
+#define __MTK_MFG_H
+
+struct auxiliary_device;
+
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp);
+
+#endif /* __MTK_MFG_H */

-- 
2.43.0


