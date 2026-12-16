Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685E9606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKBxEQTI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hgbTV/fX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=; b=ZKBxEQTIBVUG4k
	c8IrKn/5zQFOl2ay0A522HYPizYfrSERr3Fm9+NqDbQTBfRjDU07leE3TrA6I8VheaizrY2zvujKF
	L7uKciHD+80dbgfpmX+xiNbu3+8kgFE8fHwmV2j+rCR6t6qvzkx6zw3NCmLWlcWo8Wj+3os660RXI
	GmfGenFLpQGjzPnLATp+ILKk1fPoEM2RaITQciK/tKuH3dq6c8COUeXCzSlHbbDHRDtrqaS1eDGH6
	ki0cKfvjnXqx+LVphGhJJDEOtXgjTsmwAwNEWCKdqeV4lY1KldxnSS5ycryMpFNekP1slUDxqDFkv
	Wj4gcRziu3sc/twIq2vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEc-0000000EE4v-3ecu;
	Wed, 16 Dec 2026 15:48:06 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEK-0000000EDwl-1f5x
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:53 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1686387f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436067; x=1798040867; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=hgbTV/fXMLMdzfx7uViGMWsbxWuBNRlBQMgMqP37fnfCYTex+6cVE6R6NNa3TwIdQp
         E1ldAtK8jGZzvIEczOVRITloj1SUZ6ZY04SFqB8UPaPELWdylFoP7A0AW0RMPm+oS0fF
         K/ebiE7QGtLKdzKJIdDrGUdoIx1rGAVkpwxe8DDkE2WpVKP1DUJ63+tJvPnpCR6H215U
         GDytC3EphQYxmLg+8xk1alGoGiQF3GzqyTdTsgTD1+6mqwKZxWaXoCsG9HERQpfsT76U
         aNparlhH4n9SRjkvZryTviULSy/YKngf81up1Bw1t9xosyj3nLO/BRQaA2avi5JOjdAb
         AjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436067; x=1798040867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=Y+P+H8TAIZG4okL04iDv0Xv4RpUqVgJ5U7vOXCptEJa0p+ofZGyb5fApiyxUH4D7r4
         zgs7goQvkoYSxLMV6SQw7u/j+qI5LVz97KfVZALOoMw4x4POJy0k2uqLOrRqu2grIYSu
         DnYQqd/gFOd6H6mZ2B0Bea252b99oNkfgoavxmLMpxTkggDlyW00ryG6glKuGhQrPj3o
         d4nt9oTbbyC/8BAnSmVHpnnkvQD+XNHIARw/0XK8o5DCVPeVv5H0oi45I76mYDtwTcEc
         kV+VY0eNlKhp3cXOpAam6PECFkCwHqHIhp7M5N3K07zYDXQXMyL5XGHo8Wzq7Ya0e5mh
         x3kA==
X-Forwarded-Encrypted: i=1; AL+hErHkLUz5fhqW1sLTNEHUuxn12xlaA4N0uV/2S5lmj/uAEhxUKg8X/wk/qRfQLfgPoKUsMAKjWVf1hAMgfQHnvNeF@lists.infradead.org
X-Gm-Message-State: AB4q+uElys5M9s36h1v/0Uyt9NLtyJLpE1d/o6VSzunfyO+Sa/WC4LVY
	mulkUrkw+KrgL2O6lfNdo4O2AK8W26yGln5VQ6ii3gHLOmP3qnr2vtjaso3W5zqs0dc=
X-Gm-Gg: AZFdTZdjTBQTYaPWO5uDmMkmCLExXKDDoVwqKUU7gYWevmWqnpSWSzDHnu+iqpYUuWo
	JObNjQZ+Mk8sq+yZqYw0J8zI4kuZmNOaaxEhuzDLwlijgbTjv3QDjk3OL5Yuf3B9pYLqZCXeeuH
	uaDkGXF8Intf9MBcGyDtKonSHoVoVPAMb/7nGwB739OlIQI6Bq2K5h1cWujUFtvl677ZW+nrPCE
	pQiG2h6Ndqn0Uip+zRAWCHFsBmzLDU0LJ1locVzCvfjru3gQnPUDK/Z0Y0ukW/E8HNFUr8eySPl
	eGCWDmpeHRgZxY54n05oQsf2rh0AB/VutUEprF3OYUpHzB//7CSCSSbzQJwoYYJGi3bldIvX6u4
	5UcOfF6wQPJa80gLsl32X4npcsTtBSRFU6+5MW0VFWb3yv75LzROODUSBQb2HO3u8Z/Fylg/cF1
	OBF8jIjPO4zOMRpCkQrxyJq4GwgOSx/rJkSsH+el67JPZU7iK4d2Y7m+oya/weRgPR2zliRHZAh
	PEezFa7wNf8oI2cwla4iFqDujo2m9seZFV4rkSWBrRjMDbxbQo+D5+/6QP6JwRCidfEDQ57BzVO
	5pU32Gp3VGFEQuhk1T2tGEY16DlCS8lSDDfBlxZaHbupvRSr7KoPYBuAldXqRevZk/VkvDB0ZvN
	RFAU7fHcXD8ay0EUby4lOMes=
X-Received: by 2002:adf:e011:0:10b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eb0d1be7a1mr2607067f8f.23.1797436066741;
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:40 +0000
Subject: [PATCH v3 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-3-46e033a34aa2@baylibre.com>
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
X-CRM114-CacheID: sfid-20261216_074751_167150_0D504198 
X-CRM114-Status: GOOD (  20.46  )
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

Add a driver for the auxiliary device that the mtk-mfg power domain
driver creates on MT8196. It registers the GPU temperature that the
GPUEB reports as a thermal sensor, so that a thermal zone can monitor
the GPU.

The auxiliary device shares the device tree node of the gpufreq device,
so a thermal zone selects this sensor by referring to that node.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/thermal/mediatek/Kconfig         |  9 ++++++
 drivers/thermal/mediatek/Makefile        |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c | 51 ++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/thermal/mediatek/Kconfig b/drivers/thermal/mediatek/Kconfig
index d82c86d9be56..a721b75d0790 100644
--- a/drivers/thermal/mediatek/Kconfig
+++ b/drivers/thermal/mediatek/Kconfig
@@ -34,4 +34,13 @@ config MTK_LVTS_THERMAL_DEBUGFS
        help
          Enable this option to debug the internals of the device driver.
 
+config MTK_GPUEB_THERMAL
+	tristate "GPUEB GPU temperature driver for MediaTek SoCs"
+	depends on MTK_MFG_PM_DOMAIN
+	help
+	  Enable this option if you want to get GPU temperature
+	  information for MediaTek SoCs such as the MT8196.
+	  The temperature is reported by the GPUEB, the microcontroller
+	  that manages the GPU power and frequency.
+
 endif
diff --git a/drivers/thermal/mediatek/Makefile b/drivers/thermal/mediatek/Makefile
index 1c6daa1e644b..3ec5295e8514 100644
--- a/drivers/thermal/mediatek/Makefile
+++ b/drivers/thermal/mediatek/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_MTK_SOC_THERMAL)	+= auxadc_thermal.o
 obj-$(CONFIG_MTK_LVTS_THERMAL)	+= lvts_thermal.o
+obj-$(CONFIG_MTK_GPUEB_THERMAL)	+= gpueb_thermal.o
diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/mediatek/gpueb_thermal.c
new file mode 100644
index 000000000000..076520968d05
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
+#include <linux/thermal.h>
+
+static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
+	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
+		*temp = THERMAL_TEMP_INVALID;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops gpueb_thermal_ops = {
+	.get_temp = gpueb_thermal_get_temp,
+};
+
+static int gpueb_thermal_probe(struct auxiliary_device *adev,
+			       const struct auxiliary_device_id *id)
+{
+	struct thermal_zone_device *tz;
+
+	tz = devm_thermal_of_zone_register(&adev->dev, 0, adev,
+					   &gpueb_thermal_ops);
+
+	return PTR_ERR_OR_ZERO(tz);
+}
+
+static const struct auxiliary_device_id gpueb_thermal_id_table[] = {
+	{ .name = "mtk_mfg_pmdomain.thermal" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, gpueb_thermal_id_table);
+
+static struct auxiliary_driver gpueb_thermal_driver = {
+	.id_table = gpueb_thermal_id_table,
+	.probe = gpueb_thermal_probe,
+};
+module_auxiliary_driver(gpueb_thermal_driver);
+
+MODULE_AUTHOR("Alexandre Mergnat <amergnat@baylibre.com>");
+MODULE_DESCRIPTION("MediaTek GPUEB thermal sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("MTK_MFG_PM_DOMAIN");

-- 
2.43.0


