Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22454606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xfbxigiA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C9sQF3iB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=; b=xfbxigiADhzKrb9ytdEsq4yWfP
	DWbn4QFJ8nVJsgEj1TNOT2gmUpejOfw6p/pXzxOqQtXyTXWQHvqEazXZOkgwBVfLuV5WsQvIQ6aju
	I/O0rssB0izHjpOWeA0905eHIfoVkhlgNbwTfjt39MgG86zyz5v7Fi1elHkwGwajMM8iE0RkClKsg
	ZNvlK/p9UwN33yxV40ynlVkScLjkAupBtaDJGXEXAsOZXF4km6mena4P1E1PKRyh8ulUeZlizg1IQ
	gMVYIaml8+XhDfPH/QLFvxh5746k9HUKrTHlzmUuXGkSIN9c/SHOelRalW9pXAUxbu30cfZr9XULF
	S9nAKqIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yq-00000001EbS-3aUI;
	Fri, 11 Dec 2026 15:56:20 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2yn-00000001EZQ-2zA5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:56:19 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f045e399acso12026105ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797004576; x=1797609376; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=;
        b=C9sQF3iBlFRwLMTvUcogvAlauoROQHq+lIiDb1Wqr81rIknARoxjLBGfmjlQCN3JeQ
         cV3ZA7WTEjBRNBNlc7xDuGRkFJZ4zLH7Lsq0b47wRM01TbhIq8l4tOmcUNjctgg/H025
         LTzmyc2A9uO/5CsE33u6BbxH2zq/PCzgtxQctn1XtvNROPixsINwjxx1eRKQMI5Ubvt+
         dkeTRBHg4zrkt+90nZtiEANhJKKuFBtyI8rbAyZcOM7ujPGFZC20y6crRyNKJHZtE2cl
         z1hHht/l/N4mNVz2oeh9I6FBUe8XqbSzE/ANvv4tOLssgUVakAvAPzy/7IPHiqn1NSwI
         SJZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004576; x=1797609376;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=;
        b=Fbd7aHwAnZQ9A2biEd517wXXiDpjp0tRiq9O1grlivqdRyP5JL6wuC7sILIUVPevJi
         7V5HOLfoyIXwuK7CPR2ltgvtEWOFyr6f0fkWReC/bxuRHTQDQxq3Wc2KIJasItVShvfv
         JnCRUUbLLyCq6GhLMrKAw6eeTnGfrPlrh4oi6v8EKC06KopYugItUg9+lsmbD1N6ZQsH
         gwUVJ3Vs4krkRXLaR+gssDkDGWwFps5n8/XsnWhzBcnFf/6kwhu51D2W9CcBTJnr8pa6
         9ZTm1xlkSfyDt2vnEGnowMilS2HR/3bACbix6sLTsP03hGeOYV5UZDeBKDtFjkEZfNfh
         9ivw==
X-Forwarded-Encrypted: i=1; AL+hErHob0LhUx+7FIJ1XZ0NdlPVrX+FKiP0gxV/NDTx6nM0Fbmf+7rSFzzMds5jl9wqF0w5hmGyqvG84D3FRM3HbEc0@lists.infradead.org
X-Gm-Message-State: AB4q+uEQo8JPwyULF4NNAYfXibY6kkTgzhwmqtk/7StgI6nRzrGqy+Tz
	HJLdpr9DGMeaL7SV+gm0FfytT3Aa1QjkYFUPuFrk3DmGylSy60WaAAq+9KzDPOs921i3PP/gGN1
	6uxRWMGxyLH1qdpDWzOjdQA==
X-Received: from plbju12.prod.google.com ([2002:a17:903:428c:b0:2f3:cae0:170])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:da4b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f47b9f9fbamr30374505ad.27.1797004576132;
 Fri, 11 Dec 2026 07:56:16 -0800 (PST)
Date: Fri, 11 Dec 2026 15:56:14 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211155614.730489-1-ericchancf@google.com>
Subject: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075617_793403_41CEE934 
X-CRM114-Status: GOOD (  14.83  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ACPI or MMIO platform driver support was added for TMC, CATU, and
ETM4x, runtime PM support was hooked up for their platform drivers via
respective dev_pm_ops, but setting the .pm pointer in their AMBA drivers
was missed.

As a result, when these devices are probed via the AMBA bus, runtime
power management does not invoke their runtime suspend/resume callbacks,
leaving device clocks (such as atclk and pclk) unmanaged during runtime
PM transitions.

Move the AMBA drivers next to their platform drivers and hook up
dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.

Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Chan <ericchancf@google.com>
---
Changes since v1 [1]:
- Dropped patch 2/2 (DEFINE_RUNTIME_DEV_PM_OPS() conversion) to focus on
  the standalone bug fix first, as DEFINE_RUNTIME_DEV_PM_OPS() also adds
  system sleep callbacks (pm_runtime_force_suspend/resume).
- Rebased and verified against v7.4-rc6.

[1] https://lore.kernel.org/all/20260910145107.3640991-1-ericchancf@google.com/

 drivers/hwtracing/coresight/coresight-catu.c  | 21 +++++++++--------
 .../coresight/coresight-etm4x-core.c          | 21 +++++++++--------
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 3 files changed, 34 insertions(+), 31 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index ad8dafea7d2f..d9a12d5e48fa 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -612,16 +612,6 @@ static const struct amba_id catu_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, catu_ids);
 
-static struct amba_driver catu_driver = {
-	.drv = {
-		.name			= "coresight-catu",
-		.suppress_bind_attrs	= true,
-	},
-	.probe				= catu_probe,
-	.remove				= catu_remove,
-	.id_table			= catu_ids,
-};
-
 static int catu_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -702,6 +692,17 @@ static struct platform_driver catu_platform_driver = {
 	},
 };
 
+static struct amba_driver catu_driver = {
+	.drv = {
+		.name			= "coresight-catu",
+		.pm			= &catu_dev_pm_ops,
+		.suppress_bind_attrs	= true,
+	},
+	.probe				= catu_probe,
+	.remove				= catu_remove,
+	.id_table			= catu_ids,
+};
+
 static int __init catu_init(void)
 {
 	int ret;
diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c b/drivers/hwtracing/coresight/coresight-etm4x-core.c
index 2247ad55d444..ace5e077a10c 100644
--- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
+++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
@@ -2460,16 +2460,6 @@ static const struct amba_id etm4_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, etm4_ids);
 
-static struct amba_driver etm4x_amba_driver = {
-	.drv = {
-		.name   = "coresight-etm4x",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= etm4_probe_amba,
-	.remove         = etm4_remove_amba,
-	.id_table	= etm4_ids,
-};
-
 #ifdef CONFIG_PM
 static int etm4_runtime_suspend(struct device *dev)
 {
@@ -2528,6 +2518,17 @@ static struct platform_driver etm4_platform_driver = {
 	},
 };
 
+static struct amba_driver etm4x_amba_driver = {
+	.drv = {
+		.name   = "coresight-etm4x",
+		.pm	= &etm4_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= etm4_probe_amba,
+	.remove         = etm4_remove_amba,
+	.id_table	= etm4_ids,
+};
+
 static int __init etm4x_init(void)
 {
 	int ret;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index bc5a133ada3e..ece2e8c9be26 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -953,17 +953,6 @@ static const struct amba_id tmc_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, tmc_ids);
 
-static struct amba_driver tmc_driver = {
-	.drv = {
-		.name   = "coresight-tmc",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= tmc_probe,
-	.shutdown	= tmc_shutdown,
-	.remove		= tmc_remove,
-	.id_table	= tmc_ids,
-};
-
 static int tmc_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -1044,6 +1033,18 @@ static struct platform_driver tmc_platform_driver = {
 	},
 };
 
+static struct amba_driver tmc_driver = {
+	.drv = {
+		.name   = "coresight-tmc",
+		.pm	= &tmc_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= tmc_probe,
+	.shutdown	= tmc_shutdown,
+	.remove		= tmc_remove,
+	.id_table	= tmc_ids,
+};
+
 static int __init tmc_init(void)
 {
 	return coresight_init_driver("tmc", &tmc_driver, &tmc_platform_driver);
-- 
2.56.1.987.g2ec0ab4260-goog


