Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28FE606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tD7mojqD;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Grx06YBv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=; b=tD7mojqDDXfrZf
	LqjnDu8LYOOS8U48hnIOABZHLU/i1lEV9yB5k+klVgCyUgWLCn5t8NvcR2Cj9U00wKGZ3rZxmPRMA
	yc+3fhY0vcAvtK6g5IPsHw3rvfKipQycKIVIpQUrRrVUE/QIl4AAajhnKPNHuNEtATMe4PevlBqdk
	iA/fDsna5wbTa97hjaIjKk1bCLP4N0vrluBwwnGJzMk+/lygTEKXZ73LYrFmSQ6SiasmpW5npkhC2
	9+74Cl2EeDz2uE6bxdzZWbNL6WnOyFbHcmkE3bR7VuVn7ORt32iBG1Wwu4kKIBT1cplrULWNHDlTc
	iamDG6P2yqBsUxsUTSew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2Ei-00000004qwT-0dIu;
	Mon, 30 Nov 2026 14:20:08 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EM-00000004qjD-361m
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:53 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so108203285e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048385; x=1796653185; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=Grx06YBvkMVWnXKYci+bjlbWqyFbZo1tkq8mPTgbxl0A+z300rqzXDGt5UDSu2YiaJ
         RVWvkpyhIKLJVFfN2W4feKL2g7JV6pwwTQx7USFX58xBOvKoYCjnBjCcLHjOTGY+zNWG
         qyUf+EpWwB/TCZEvbwN0YDmZdDBPn4LGaGyV0nE0b+pr3Fr2oEMrOikVpKZFNOdbPn+R
         P3Qkm712RvowMMaOjpKRgWOuMYh5F6tO6yMvQ6Lj+O89vO2+EN4cawrv0bA84sWtBwxy
         a4pRVgd+FKFFyGtnUrsmXVuZ1CCYXoFOolYnE1opuNXbPQdCvMUuRvm2byS4RHeFRyq8
         01pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048385; x=1796653185;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=eT0XxWYa5SDBkMaN0olpC5/P5YHs801nrhhL+3RW9qWk8qYleSeOf0B71fCQt2A48z
         Gy274bFK60zWryH8ikdzzh7kotS8jVmtzl8Q/aWyXz5q9NLQ+idE+UyadTiLwDHUSRV9
         F9/x0zh7mSgGOo4z6OkAdv0SRqQZGmeHA3EsTeWmazCpT16LDkxYiFO4by6q9NuNStmP
         GXeoHi6PWR5UK680vIVjiGTVdL1ZGCB5c1TPcdabvICBs9okKa1y+vWWY6DW4n6MNytl
         N/l2nLx0qaMA9uNfXO4JyHSwTJvTrAjhnPKG+nr/ne4LhqKfwGGvYl1k4ZjGjXYzIAw0
         kVPQ==
X-Forwarded-Encrypted: i=1; AL+hErHL0p8V+36/gPcrPFpgg1P6G61zRcS3Ny1qtC+sgVp6xoXgHUxQlJUXyavkz5p7Q+aqUVNvhmMCKqYXUI7gCAem@lists.infradead.org
X-Gm-Message-State: APuU4Z/RKsF/inQJ960n6vaOOhTMWRlT6eUFtVuV7Tp/BaacYgaPJFJZ
	04Yt/1D5ZPiWoiPOBRpD2zd26V/dGSKe/b4GSZrrAY5Qfda+itUvTFEPTuePIchzpFE=
X-Gm-Gg: AZFdTZdHbJmjoXF4QbglBkgg3hSY4ftnEDeryLpvroE/fnYiVvm5kg6XxS2EV/U1JEd
	uPo6yuSmsZp+Q4J+5fwMwVmwIrVdNWdltJEoK7vShFkP/FTUBzSrTmiXx52XJ3psGT2PVKOX6Y0
	Nnn6pYFtyVgdpN1EyH40RoEcPBTaclTsYGnCe+Qf0B2GQHF+t9KXg/g0QKCmMiPiHPlbj/R+4Gz
	OmokeubtzXuqlr+XjS1jxNRsvdAIPuUkhBq0kjg5yLUFDzR/RTwwVAg7kYO4FR5jrMcsbMOlIh7
	tjBig7dRoojK+ehO605EcremAEa8rHLCr0myYD3eRZoW41diX98Nq7iRH7AxuJNIvxgB9u7UVEg
	jVIb4CjOv6pzyhAeUaeSCDbUY5axaAL8Ablf7UbD54Jg6D6YKiTHEFEkNL0HRGlWIlOY52/j9GJ
	VJWnAUSf9UeRzGJmL9wQbP3AbZ27Xf66e8SmnuPVK9SqC/xE1IGSZHiDtFwuqGoL9GWTGsfjXj1
	AEosTS5ph6vqXwOaqvKBwLfYDLWJzPlUT5Mmf9DPOrL0n7WRhUm82HASkl1vSNpGt+g8xIIrTPZ
	neZ6HzDxYoB3kjaxwp/dATt11D5LQU3MgcmuLaNU81POxUCp02m+kXbk
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr704268235e9.9.1796048384843;
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:33 +0000
Subject: [PATCH 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-3-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
X-CRM114-CacheID: sfid-20261130_061947_996082_07CB56AE 
X-CRM114-Status: GOOD (  21.14  )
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
 drivers/thermal/mediatek/gpueb_thermal.c | 52 ++++++++++++++++++++++++++++++++
 3 files changed, 62 insertions(+)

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
index 000000000000..f63b5751a0c0
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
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


