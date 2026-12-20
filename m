Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E919A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTAqJcZE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXXCuA/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=; b=mTAqJcZEikx/7didhCtkT7M+ej
	T2Z2qsB7Wyax11to8Sm7W+R/MxX9JF+1do0l1XYF/gyKI6ZvTZpiHH0HBT0D4J6/iHDXKybheeBRP
	6JcU4RND9XDLUqJs1dWc57nZkClgymGwnfyawOzSJkPdzZ1oUST4hnSNOCF3Oo3LY5/Zq19nbzVwg
	3k5jLh3UNtNaAhLCMJfFdRS/24hr4avmftrOaxSLeMt4nGQBLZkQ5DJUdTAYX3+iCXsvNpuGiJL6M
	FcNAcXKT1lsdLcAwV/8Cm+LsMKlAgTw8obLrMDwQMYro5xiMcDc9M0wsex91P2/ensbBN5wMqxoxB
	ZMqEQG/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDey-00000005y35-1ktg;
	Sun, 20 Dec 2026 09:56:56 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDev-00000005y26-3mod
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:56:55 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so14550505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 01:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797760611; x=1798365411; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=QXXCuA/8JtRYQneRmj0qBS5SLSESRuv4liSW+c++rBcFbzudP1J10K0stRb0UrSOLn
         XIWrCwJ/XBlDuH1GzwNTZ8ctyCIH6qTEoD9boBeD1WV1rVT0Z8BLYL6I/Epl91ywdLAV
         ndZJTHfRTHmz4UCGNbcgMrHA8SoEPhS7Ke/EeQxBeogjoonyMhcV16jeJMKqBYta5DTo
         5smnj351xTww3PyqdQNop/84Ybskc3S2+yTNOxed8EwFe0Jvf0i17bAoH1k5BgkqkVmy
         gJXbMkapWRT2lzS+cfntOHxwZuqEy/jGwHqZ0wApGNFCHT2C/fIIDNVa76KZiHOyrYxn
         SvnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760611; x=1798365411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=tvFsFnvXuwwbc3GmT+vqL6rud1vg7VCGD4XxE9Bh1gSdDvJF8faMxKtXJpmJemZ9F4
         gA2KY6umxWC/9CicRME2QoqVSkMo2rKzC849ai91P31UHctZfh+XdgyWBlgCPuYfQ0VM
         xc5yC/z0/UzUCBIiEUvjGCnxQsrLL+Hu9VmL1jxAz8Wuo9qxI+10IpCldTd/LSCyKzjc
         rPG6Ch6uQzme4ZaTX7NhPrpmyXK6aONAuYmnOXbLwAXraJmSBaS4qgzvLCnxPvLpM3aS
         qgrQt9HsXkYhNtdPDUCmFJen7QpBFqDxKcqmS+A396ASd1bWDSn867udRHUb7eUOxuTP
         ahtg==
X-Forwarded-Encrypted: i=1; AL+hErHMsHXL8TkLKP2mZzA9CdDn6+0qG2FmN2RfZwJnxWzkUnSoCZ/cKrhHhQyWNNr/CeOWlOy7us6utVjMYzonKZp7@lists.infradead.org
X-Gm-Message-State: AB4q+uFmiT6N6ghsRwkahxA4rNdwWUS+tFyjEQQP/ToT6X4gy8sLmS3k
	YMpFQcpj63IkT3ErU4g2mukmc5azY0b/v2R0hfcmJxoxkjwobGiWm+0V
X-Gm-Gg: AZFdTZcyCcFkk6lGHbd/zA5KKjLshw/k0EqFhjPgY2k/DhTp6UqULuzDfqx9kdgKEXg
	BmeUznCinwpIEDGARk0td6dDOP057FlulPaJRa4IBM/B+XT7c6qXsjZivQyLbcgZFuyzZ5sEbqT
	2L72k8KginhJZBChIq0QMblMB/D56MkCpewyJDS/KFhh4WmIM3jeqalS16+WGDm7aKiequMUHxl
	czkKoo1T8xVtTxY93vjAm0mrN2WGCPDEELqfXo/VtGgODkiB4R80tpzY/057Hf7iBozToaX35AL
	BGgwMkZ7pJYqFoKWAR/D44G/rLawvOHCBu3gx/A5VDHUG5rzswwJWFYhCHICO4H+PFIsWJOQxno
	2iEOzRxlJqmRK0tIqcQz74fZ+zIpteUCTwqfWLTK79nXKi58e76xnkMIUvZCB2BBWomBDOcU/8h
	TxCq2v7pjneqHxqe8LkySCOzIeg8nFkskhxaFAcv/tVlqDlYfTS/uqElttYYVTVqSFMI5GFGBZN
	syXDRXYzsA4Saj9vwrXCiyqCCkgbFUeJsx5/CTkemlMAgu2rs/muaPgdGdmQEdD588vvb0gq3Ks
	YO356xwwGdjDcJhgoB5CDADgU6SJpwV6vfQMqitiE52u31lq2UhyfWbLbgpFhAbt0iJl9GiM/Vi
	Ln6UKgrdWSVmn8GbinIX2oPhKV67w4TnNliPw96ghRaZAPROcoqSiHbadrUJnZ4IcY0QwwF957W
	o3KL3EmAxSo90AgvIWBWjJyfhYEc0+wjr3lBpG6z/zrUTkHknZA5Do9CGTLt423KO2h/g=
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr16520895e9.3.1797760611224;
        Sun, 20 Dec 2026 01:56:51 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm127329315e9.13.2026.12.20.01.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:56:50 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v3] spi: pxa2xx: Load idma64 before the controller drivers
Date: Sun, 20 Dec 2026 10:56:47 +0100
Message-ID: <20261220095647.660606-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_015653_962910_74EDB576 
X-CRM114-Status: GOOD (  21.22  )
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

On Intel LPSS, the DMA channels of the SPI controller come from idma64.
If both drivers are modules, spi-pxa2xx-platform may probe the controller
before idma64 is loaded. As it requests the DMA channels only when it
probes, the controller then stays in PIO mode:

  pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO

This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
idma64 about three seconds later from the root file system.

In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.

The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
mode: it drops the end of a reply that is read with pauses or at less
than about 4 MHz.

intel-lpss has a soft dependency on idma64, but this has no effect if
intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
with an LPSS SPI controller are probably affected, too.

Add idma64 to the soft dependencies, so that it is loaded first and gets
added to the initramfs, too. Move them from spi-pxa2xx-platform to the
core module, so that they also apply to the PCI driver.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v3:
- Use LPSS_IDMA64_DRIVER_NAME for the name of the module (Andy)
- Drop the Suggested-by tag (Andy)

Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

v2: https://lore.kernel.org/r/20261217194157.10786-1-christophm30@gmail.com/
v1: https://lore.kernel.org/r/20261215232227.2415847-1-christophm30@gmail.com/

Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: idma64 is in
the initramfs now, the controller probes with DMA, there is no PIO message
any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 1 -
 drivers/spi/spi-pxa2xx.c          | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..b8aef1cd50ab 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,3 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index 6291d7c2e06f..3dea8ce87b08 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -10,6 +10,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/dma/idma64.h>
 #include <linux/dmaengine.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -1537,3 +1538,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac " LPSS_IDMA64_DRIVER_NAME);
-- 
2.56.1


