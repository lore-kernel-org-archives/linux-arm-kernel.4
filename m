Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6B6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F/fzCIn7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ksi2GT+7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=; b=F/fzCIn70kFsUA
	Rqs7Fan4kHsQwMjIaVzAr/8fxOhPqDXwZ1FwSeM0SpSejNrnLGUi/oZzQlIe9KgmETY9RFd/Y8mAe
	MnSfAgFiGuYdUyXVifegzmj6aZncPY0pqyfJMVfqbzieAwzJa8H3f70R8mS3wHMzKT8PWjhVHA/Xq
	3+hwmEd973OT1JAVF3ufB4qLdAVhPv63kFbWfYTt1VzsQcnslN9NvSHUrVxaWDUyGJAHiPJKDFVST
	Vjt0xB+97jvMbKL6jfmcS0sSUcXnVolFCdJ0B7o1WfGiqcRFsCHiT6ouQgGTn7VVzPO1P6mHa3wGN
	qVGe6l9RuDQZjoGB2unQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavG-00000006Hpy-42lD;
	Mon, 07 Dec 2026 15:46:38 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavD-00000006Hmb-0Wqk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:46:37 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so35344265e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658393; x=1797263193; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=ksi2GT+7phF3uwztyTn72My8G81uOpQyDEDMfAs7jp12l0WRd5eXSaomxKrMUCPxh8
         sEWpedgkFlW1QWSVjl3syEKGe5oQBO5/1SQ5zE4ngFGf77gO0ZPoU+4mN8YOhPpD0rjv
         xqww0UCtecQRfn8Itj2e9dFNt6RK6fpklTU2Q4j3wu7JauvPck8Lk9Fjxx2VsxE3R2+v
         kP3Hl6aSqCNZgPtCowxIN+fdvk4de3HXadFILN1hF2/rc0lvNqWrnx2Uo/gZlsGnK2ox
         Xc087NQTh1ij/NLDNw7YTpD6tNHeA04/+bT/7EZJ8vyme4xEUc0WJwbqPJCxxuloKg8B
         SY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658393; x=1797263193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=rMizVX0s/BJ6HO+sXSax9BtdIdzjhxgpxnHYaoYStbIXiUt39ydoF82XPp0mDoQHGG
         dybrZ6NYbInyxE2xxlQEliDUe3D3Ckvz3gHEljK44rYuMP5RSR9QD04aEOj9uPGXPRta
         wJ+yvW+6JbTVKZ1TWKf1gzYE1ZjOGpveTniZ0I44gxHPC85QBGEwtkPh4gLrAT1C19jL
         rN1AlRCQuATqSGS96NAMIxu+SwIaEEc898OhDTrR2dPA90dwCcqxeHDH21gvkCIZIQGz
         2OjHNMrNBjHBBe74sEIZ2q6ld6Pq5J6LAteGbi85A8ZusdkYzjlGWZcR8S7QofG/x/bU
         jfYw==
X-Forwarded-Encrypted: i=1; AL+hErFQ1PHhbdAFCt4s+sR3tpxPQKhSW5+rDVYkzEHih2aT6Rv7vRNGaPx0U6tnSTD8ahvX04sgmr2n/Fo3LOJ/hP+V@lists.infradead.org
X-Gm-Message-State: APuU4Z/TkF/qHrGUeNHh7QakzKaNfYUNyvy0zZRZpxjG02e9uKX5G4aI
	a6TAGnoyIpWIPOljyyOK69mWjU4tA7+I7DXE1VO9D5fxZBd5Xpy2y8kRvF4C+8Cijk8=
X-Gm-Gg: AZFdTZch+U/d2/sB/paFlTS73Qz/wOsecdgZ5ippY32SPgbj/ZtKhs1tYvXx/CdxWiv
	3Y3FsT3cONjkzowCM1lYIwEa4ZMoDPKgxxpRuWqaXL4ixlCZhKhg64myorJiTySRj717547Wr5z
	wOvxA7uf+fEIc72J/3xMFb5uaIjIyQTaggJRPTNumAkg7Agko4O8puy4LnS++SAq05jJY292YYH
	aic8R+R/y8uZgZaZNlxNa/B3a5aV009N6G1/YxX3cxogR/aOFH5d4a/2B/b08lBNNnr6gOGR0KP
	MNVQcHWyVx41BqWWNXx1nIsffvp1n08xdjdJxzhG7rhG55JperRG/kU4UL1dsmvr54XpzgA+CL0
	x4vE6Fry/QuHff+fvR1CE0ubEDMPstDWxJkwx0s0T11D+oIuus9hySTTUtP6nTZcWD5ZA9PgcFJ
	iLWrK9kkMEr638Uoq0eCpogWHqoQwgDP0HPE9VSX37soDGgbvapw+Bm/ZkJzvLZyXBQyJrwAdBT
	U0fYxE4pRH34QUOVKDSd+9Vc9SyeH0wN9AO1CT7XTfotueiqKJm2nAmbc084UhhedtotwD7M+FB
	jxtO1nGZYYp7pPtoeQ+wnK4XxprlTmN8LN7qboqOPVESLisCv2bgeya1
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr205208635e9.35.1796658393277;
        Mon, 07 Dec 2026 07:46:33 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:22 +0000
Subject: [PATCH v2 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mtk-mfg-thermal-v2-3-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
X-CRM114-CacheID: sfid-20261207_074635_199741_9508962C 
X-CRM114-Status: GOOD (  20.71  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


