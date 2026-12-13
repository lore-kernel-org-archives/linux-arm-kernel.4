Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB40A606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V62I5GdZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCFty07x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=; b=V62I5GdZvIJl1u
	7Egxuhn5DiPHyFT4WDZEi16tWEogwkBeymKj4L5b2bF5oKy/reMApP67VF1/fEZlKc9jZDzOrP+RA
	XpQn2n/SHQm/GrmLtTcmZDgVZRYx2vyS1WxJ3oOQ1kM2YYVf4PkDZwgkOeIbcuNmEbhM4NsLvlDFk
	IY7H9YxPLSw3TClTMFaKmBsbx6ffvwe0eaHN0ec9NLNuzoLoY2CjRA6BBTfv4p2FJ0A5eR4hUnhLx
	N1PLamhgPiWEK57QvrFjphz1HohO9f5bLABcR8A1whCLlUcgJsFVFkWNMMMVuG0CRcnJYg6/W1GsC
	1O/J+izmcH2UMwk1ZQSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr1-00000004jNu-2WMp;
	Sun, 13 Dec 2026 11:34:59 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqZ-00000004ixg-3y1b
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:33 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c55b2b09e44so367244666b.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161670; x=1797766470; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=BCFty07xPZ2mLVJIIWiAtTsFuzADn9z+QlOIgR9CZD8kAOOl6miF/dhqQgohHiennF
         pirdYq4hJwgATdoeYBCcjJ8Pq4FyuDJQxyDg+hOYBLkSFdmoeDYriF+qHFPgm+vB1a+g
         tYQE2DCuoFz4tgTkKYPtOkBZz+ya3ue5UY33gPAlC7wjq7LrPwSK/rjx7k48+LPnPV/1
         N5Kh1Sh1GBDJ1Sf5XL4KJIO0rhb8+Pl/Py8l9wuGTa61xkGnT6WPcZqHjSwCcae62Bh5
         a7ocFX4qmxAgYpgOhZ2zlakJ/lXBZav6gdl0zcql7Vg/GF3ycLE1/wiBQEz+z+sk+rve
         kynw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161670; x=1797766470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZshtG840hQOHlVTM82nytesUIUlSRxycgNtEKNNe9KI=;
        b=enuDMv7RJ1i0CerKhkIyIsxeH/iESm6RWgHZnX9GeICVE5VWH+zucRWE99u3ioLsTn
         WkvmOMDTpw2Ut/5htQY0d3tw8lh6kLk+/vyymPW3/40PsUHoWZM5ztgI812EoQ5J2NLH
         +EV5Yuv/jM3DVjfhIVeCypDco+ktj0SdC9KkJ0rk4c3n4GE/UWRh1GlKqggnzzioH9c+
         tSBiNjt4zIXcSkXuAm9j1pchwvS2+i9iHx4KP4icCqSF+i4iwd3Hda643FWY4jVSsVsS
         0xJ7/zz0itYjr7P0Vhw+ap26iOTIK91cP7eiAzGmD+MQFmkv5kmIZgFWhHV9hXqvoD4G
         VEVw==
X-Forwarded-Encrypted: i=1; AL+hErG+XaTWIb8ElqPyz+up9TuoFSy2QxkVI03pWG2+ghIYId/Uagu08Tg5RdMNzR2MFGe5PjE4jdz3jl7qMPylJhuh@lists.infradead.org
X-Gm-Message-State: AB4q+uH1j8kUaMWm4Mh2gFIt2ZJROoOBCtoAg1pr8RANRZVxKZoJ2oKJ
	JiF+JDFEJKeQGHKXjJMZGQrfFfnzTu04bWat8slR13Uwc4o13mrGUa5g
X-Gm-Gg: AZFdTZeDXuUhSWkgGGzpmA9sANTUeS6zzD2/AQOnpLv6dAZYJOMG+EcusSrEjwh1CpI
	TOTd3SKShDSqZoH9FiVm8Gq3IVPStl43J3YGdOkEf/94FQPKuam7GEJQLAtB7AisHJhf1DcR4uc
	wdJrSwHywmjQ9pq9o+L2mpx38pdDMR5ZXjxccYoQ3DiqwU1TJLdgbxP6UpX2Qs36TMWl2+PkjoY
	rLzZmUctadgtBO7YKhvdSqquq4hphKzTG1flG9F3IUoa9XYkhPEctSpvyhzOp8AK3/JUEZWMTf8
	+tDIOh/KBph69KM/fY6X2VjaCawRbRdbPk3b5u9ICBIB+TJuwOhs0RTFcvG2/w0PofHP1kRSugI
	+zeVhxjamJ6sOW33GTpp4cKN/iTi9XNmwMcFMrEwsolkdEqFDyZIYUcON1en7RsK0rAbLr49Fx4
	vtEvVV18T8Q2Pzrn7RxFpWaTrs31Yc8pPnfYM3BnVLnxdvE6yXuBNnFQaRTS+qX9YfKJ5N/X+vr
	dWYnw8aUuENzq6JW3XCV1bA/A25MNzkv3JXVrdA8X71gUoNX103PclRMHbHsz7Naq+BBSAz14Sd
	1bkybipjxWaR/z2CVQ8N745Gj4Nn
X-Received: by 2002:a17:906:794a:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c55f3b63958mr205252366b.33.1797161669886;
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm57087566b.38.2026.12.13.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:29 -0800 (PST)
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
Subject: [RFC PATCH 07/25] bcma: Translate core addresses through the bus ranges
Date: Sun, 13 Dec 2026 12:33:42 +0100
Message-ID: <20261213113411.2139181-8-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033432_059988_486DBDC7 
X-CRM114-Status: GOOD (  21.63  )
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

On the BCM47622 WLAN bus the enumeration ROM gives addresses of the
internal bus (0x84000000), but the CPU sees the slice at 0x85000000 or
0x86000000. Read the first ranges entry for this bus and translate the
ROM, core and wrapper addresses before they are mapped. A core outside
of the window is skipped.

Other buses are not changed. Northstar also has ranges, but there the
ROM already gives CPU addresses.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c   | 35 +++++++++++++++++++++++++++++
 drivers/bcma/scan.c       | 47 +++++++++++++++++++++++++++++++++++++++
 include/linux/bcma/bcma.h |  7 ++++++
 3 files changed, 89 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index b40618a4fb43..d42777b7df8f 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -205,6 +205,33 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
+				      struct device_node *np)
+{
+	struct of_range_parser parser;
+	struct of_range range;
+	int err;
+
+	err = of_range_parser_init(&parser, np);
+	if (err)
+		return err;
+
+	/* Only the first entry maps the bus window */
+	if (!of_pci_range_parser_one(&parser, &range))
+		return -EINVAL;
+
+	if (range.cpu_addr == OF_BAD_ADDR || !range.cpu_addr ||
+	    range.bus_addr > U32_MAX || !range.size ||
+	    range.size > U32_MAX || range.cpu_addr + range.size - 1 > U32_MAX)
+		return -EINVAL;
+
+	bus->range_bus = range.bus_addr;
+	bus->range_cpu = range.cpu_addr;
+	bus->range_size = range.size;
+
+	return 0;
+}
+
 static int bcma_host_soc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -233,6 +260,14 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	if (data)
 		bus->embedded_wlan = data->embedded_wlan;
 
+	if (bus->embedded_wlan) {
+		err = bcma_host_soc_parse_ranges(bus, np);
+		if (err) {
+			dev_err(dev, "invalid ranges: %d\n", err);
+			goto err_unmap_mmio;
+		}
+	}
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..a351c808f4d0 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -153,6 +153,45 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 				       addr);
 }
 
+/* Returns the CPU address, or 0 if addr is outside the bus window */
+static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
+{
+	if (!bus->range_size)
+		return addr;
+	if (addr < bus->range_bus || addr - bus->range_bus >= bus->range_size)
+		return 0;
+	return addr - bus->range_bus + bus->range_cpu;
+}
+
+static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
+{
+	int i;
+
+	core->addr = bcma_scan_xlate(bus, core->addr);
+	if (!core->addr)
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(core->addr_s); i++) {
+		if (!core->addr_s[i])
+			continue;
+		core->addr_s[i] = bcma_scan_xlate(bus, core->addr_s[i]);
+		if (!core->addr_s[i])
+			goto out;
+	}
+
+	if (core->wrap) {
+		core->wrap = bcma_scan_xlate(bus, core->wrap);
+		if (!core->wrap)
+			goto out;
+	}
+
+	return 0;
+out:
+	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
+		  core->id.id);
+	return -ENXIO;
+}
+
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
 	u32 ent = readl(*eromptr);
@@ -419,6 +458,11 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		}
 	}
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		int err = bcma_scan_xlate_core(bus, core);
+
+		if (err)
+			return err;
+
 		core->io_addr = ioremap(core->addr, BCMA_CORE_SIZE);
 		if (!core->io_addr)
 			return -ENOMEM;
@@ -466,6 +510,9 @@ int bcma_bus_scan(struct bcma_bus *bus)
 
 	erombase = bcma_scan_read32(bus, BCMA_CC_EROM);
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		erombase = bcma_scan_xlate(bus, erombase);
+		if (!erombase)
+			return -EINVAL;
 		eromptr = ioremap(erombase, BCMA_CORE_SIZE);
 		if (!eromptr)
 			return -ENOMEM;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index f71e96b53121..b7e79176dd3b 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -348,6 +348,13 @@ struct bcma_bus {
 	 */
 	bool embedded_wlan;
 
+	/* BCMA_HOSTTYPE_SOC only: window to map EROM addresses to CPU
+	 * addresses, unused if range_size is 0.
+	 */
+	u32 range_bus;
+	u32 range_cpu;
+	u32 range_size;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1


