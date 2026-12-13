Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43992606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wv+XGSJM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCXjWogQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=; b=wv+XGSJMf19XsN
	viFb756wV3Y38lFKRbRC19rXssYVRBEz/nYMkYfpLR5j7MvQeBLfZtXxZDRAU0HxkWt39CZZnHKei
	OAbbTyn+g20pkgFRetFvAtUqfneNiKVuyOC2IsaxRxMBaSVstjo0cNH2CZLAoaiXFz/eQTGQhgv5c
	MhgXewIBE1DTqQBOZ4AcBPIF82y/XGjlOgHdskjWF//zziz5Nw1M1p9X01Xe1zEBx+X/n9tT3QfbY
	j+4JrVYOlnbHtjrcLQH0jmqCIDMTmyYLo2XhgUGC/FsQhn+TawiCjqwv+L428Gwz95gQa7p0O1ZJw
	uVhDXsqgj6mp71j+YJpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr1-00000004jNZ-0gI2;
	Sun, 13 Dec 2026 11:34:59 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqY-00000004ix7-2j1O
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:32 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso224300466b.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161669; x=1797766469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=mCXjWogQZYns3SOwUZbR+Uu3lvrPoKawwpt7a2B+obls+g9C77NWWAoZV+95b0N2GZ
         GVvzAa5yWxFIe5M0wxxFsbwQ3NnRjZpUBo4ql4uF+g2cq9uq0FxFEc3Y7lu7VhpBBEer
         VnjXp8L0obUVEm51S2jWaKrw19mhnvSoJlJ+uEWOZeFfI84Xbcoqq3wbIhNA2I4qXO5f
         dsgGPyrCQij+YOK++PRDG35k4iuWGpL4KuryooaBmpFH/J4zKOsPqDBAvJBGbuGjo9UF
         qhf1nFQHMouu+rOtbgFM48lhOZu8VrzfMsR15vlDylAptBLsTDARBMxzCTLiKG6Q8g4r
         krCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161669; x=1797766469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=x7TaC3THCDbRZDEOWxUwIzOJTdgfmxkPB4IK60fm/5xzU1U/guv1yRLCP7HfptiKj8
         18GFtnmEOAMHMGHxyZlhKJToKjYzcIINkWn5ODDLr6j4M//pRRk2F6B4r2T0lIxZVHDG
         KXzIoXzJ3L9JcZf4yGywhfFWh6Jip+uC1DRFqaBQ1y9svj+q1wW3+OU19h0KYk9cN22M
         hCyKsJtEuW4eSpJCcjcD83jmpUKVmW3DpL1fipjMdOMWFsxi2rzNxVmVulw8VTsTUaEV
         XDvYhu3X2gFqgVkOrnEevmCiknAdUC2On41WUj8kAtuRngyskjPiY7iLFABCV8oN/9iH
         zfSg==
X-Forwarded-Encrypted: i=1; AL+hErHk3m++Ve9bEMx/fQYk/DDgJpXvPwO+fsl02UBJ8w0+2o4o2D7+o9yXVpWgE+Kk81qGbUnZ3VvdLtN9RogULcpA@lists.infradead.org
X-Gm-Message-State: AB4q+uHUYWi2x3yKP/L4ES9Pi9cdBeeZhRf5XGyBeMG3CbNDtOnZiZVP
	YQHElmQO9BfpuX5EJgecUJmPVNvunlMVh27nhj5IHRWvWX7R1IBSHsVJ
X-Gm-Gg: AZFdTZece7kF3tTafVU4i2FqX4xsP1JLSyoL42+9NKqXsQB+FFAC77cpwz+pkYopd+6
	q4KvS/PpsxPHaVgtxHYf7tMp2ur1uq4fdhn/yPHOgbCJHm6EqHWVYEmG6FxUqGsytto864SvHCm
	p1/+bPm2WOFxRUt+0W430WSSJrM/zxWYHIKJGAZypiJrkYbCuhQBfNN+b0c/o3V1OnJMVmrhPeL
	OF4B4uZekjIZkm7lXqCFhlTeRqY0h3brKqi6z6BAMfeznSFfmosDecIet+EW0cr5N0YJPAvG1UI
	xCNCnynQEule+BdT0nD1j1PyDpf73XN8KqEJzR6fwCUq3qyuF85xW4Ppq/GwkcxC8+UYDInH9e9
	/X8X4NDHaKycraV/MjaPV6zm06PH9gmmFiPwPBXjm9OAurY7bHvibaPLRAlCLGvbz8cI2B39pi1
	ywoLpLdtSo2MPqI1PzcLgXyXgZoVqD8K70R0Py0UdmkLUOpxJjFPsv9KdjV3XfXnDkSqrpjHkCU
	zKGi/gEOmZoZ+r70toXGiffoup6ngh8gJIJAWjFwktPxDt12bzAukvUHlXFDv5Q1fYeYtqfQaFw
	sxKG8GAPobQzaWv0iMAbLtMfXs0=
X-Received: by 2002:a17:907:9d11:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c55f397dba9mr197017066b.18.1797161668857;
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm56332166b.81.2026.12.13.03.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 06/25] bcma: host_soc: Add support for an embedded WLAN bus
Date: Sun, 13 Dec 2026 12:33:41 +0100
Message-ID: <20261213113411.2139181-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033430_741523_703E5F9A 
X-CRM114-Status: GOOD (  26.47  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM47622 has two WLAN slices, each one a bcma bus with its own
ChipCommon. These ChipCommon cores have no flash, GPIO, watchdog or
SPROM that we can use. Add an embedded_wlan flag to the bus and skip
these parts when it is set. The flag comes from the match data of the
platform driver. The compatible itself is added later, when the bus
can be scanned.

Also update the help text of BCMA_HOST_SOC, it is not only for BCM47XX.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/Kconfig             |  4 ++--
 drivers/bcma/driver_chipcommon.c |  7 ++++---
 drivers/bcma/host_soc.c          | 10 ++++++++++
 drivers/bcma/main.c              | 28 ++++++++++++++++++----------
 include/linux/bcma/bcma.h        |  5 +++++
 5 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/bcma/Kconfig b/drivers/bcma/Kconfig
index b9558ff20830..3c0334b463f5 100644
--- a/drivers/bcma/Kconfig
+++ b/drivers/bcma/Kconfig
@@ -33,8 +33,8 @@ config BCMA_HOST_SOC
 	depends on HAS_IOMEM
 	help
 	  Host interface for a Broadcom AIX bus directly mapped into
-	  the memory. This only works with the Broadcom SoCs from the
-	  BCM47XX line.
+	  the memory. This works with the Broadcom BCM47XX and BCM5301X
+	  SoCs and with the WLAN subsystem of the BCM47622.
 
 	  If unsure, say N
 
diff --git a/drivers/bcma/driver_chipcommon.c b/drivers/bcma/driver_chipcommon.c
index fd91a39f02c7..e481a1138ff3 100644
--- a/drivers/bcma/driver_chipcommon.c
+++ b/drivers/bcma/driver_chipcommon.c
@@ -184,7 +184,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PMU)
 		bcma_pmu_early_init(cc);
 
-	if (bus->hosttype == BCMA_HOSTTYPE_SOC)
+	if (bus->hosttype == BCMA_HOSTTYPE_SOC && !bus->embedded_wlan)
 		bcma_core_chipcommon_flash_detect(cc);
 
 	cc->early_setup_done = true;
@@ -192,6 +192,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 
 void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 {
+	struct bcma_bus *bus = cc->core->bus;
 	u32 leddc_on = 10;
 	u32 leddc_off = 90;
 
@@ -200,7 +201,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 
 	bcma_core_chipcommon_early_init(cc);
 
-	if (cc->core->id.rev >= 20) {
+	if (cc->core->id.rev >= 20 && !bus->embedded_wlan) {
 		u32 pullup = 0, pulldown = 0;
 
 		if (cc->core->bus->chipinfo.id == BCMA_CHIP_ID_BCM43142) {
@@ -217,7 +218,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PCTL)
 		bcma_err(cc->core->bus, "Power control not implemented!\n");
 
-	if (cc->core->id.rev >= 16) {
+	if (cc->core->id.rev >= 16 && !bus->embedded_wlan) {
 		if (cc->core->bus->sprom.leddc_on_time &&
 		    cc->core->bus->sprom.leddc_off_time) {
 			leddc_on = cc->core->bus->sprom.leddc_on_time;
diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index 20b1816c570b..b40618a4fb43 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -9,6 +9,7 @@
 #include "scan.h"
 #include <linux/slab.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/bcma/bcma.h>
 #include <linux/bcma/bcma_soc.h>
@@ -165,6 +166,10 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +210,7 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct bcma_bus *bus;
+	const struct bcma_host_soc_data *data;
 	int err;
 
 	/* Alloc */
@@ -223,6 +229,10 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	bus->hosttype = BCMA_HOSTTYPE_SOC;
 	bus->ops = &bcma_host_soc_ops;
 
+	data = of_device_get_match_data(dev);
+	if (data)
+		bus->embedded_wlan = data->embedded_wlan;
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 72f045e6ed51..4b35604260b7 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -348,6 +348,10 @@ static int bcma_register_devices(struct bcma_bus *bus)
 			bcma_err(bus, "Error registering NAND flash\n");
 	}
 #endif
+
+	if (bus->embedded_wlan)
+		return 0;
+
 	err = bcma_gpio_init(&bus->drv_cc);
 	if (err == -ENOTSUPP)
 		bcma_debug(bus, "GPIO driver not activated\n");
@@ -421,11 +425,13 @@ int bcma_bus_register(struct bcma_bus *bus)
 	}
 
 	/* Try to get SPROM */
-	err = bcma_sprom_get(bus);
-	if (err == -ENOENT) {
-		bcma_err(bus, "No SPROM available\n");
-	} else if (err)
-		bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_sprom_get(bus);
+		if (err == -ENOENT)
+			bcma_err(bus, "No SPROM available\n");
+		else if (err)
+			bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	}
 
 	/* Init CC core */
 	core = bcma_find_core(bus, bcma_cc_core_id(bus));
@@ -488,11 +494,13 @@ void bcma_bus_unregister(struct bcma_bus *bus)
 {
 	int err;
 
-	err = bcma_gpio_unregister(&bus->drv_cc);
-	if (err == -EBUSY)
-		bcma_err(bus, "Some GPIOs are still in use.\n");
-	else if (err)
-		bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_gpio_unregister(&bus->drv_cc);
+		if (err == -EBUSY)
+			bcma_err(bus, "Some GPIOs are still in use.\n");
+		else if (err)
+			bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	}
 
 	bcma_core_chipcommon_b_free(&bus->drv_cc_b);
 
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 17fc50190014..f71e96b53121 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -343,6 +343,11 @@ struct bcma_bus {
 	bool host_is_pcie2; /* Used for BCMA_HOSTTYPE_PCI only */
 	struct pci_dev *host_pci; /* PCI bus pointer (BCMA_HOSTTYPE_PCI only) */
 
+	/* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
+	 * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
+	 */
+	bool embedded_wlan;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1


