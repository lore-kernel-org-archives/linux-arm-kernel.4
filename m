Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB45606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f7xxQZHf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9x4kEMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=; b=f7xxQZHfR72gCIJ/UMB9ErCz2w
	KIm4ylOfuyiEaCE1T0coBTmhdPWpFWKVeSRCWcQSbEr2hHZ2Q45bT6e2j/eoo/dHfhWa3exKUi/C+
	sFh/soxTFUyjtHt/rQW5jPpZMs86AL3nvVAjSv6y44wqDVDrKKmQqGqdxE909N9bl3Cg/FaiFUuQB
	C1eQS7HGCZSn5nUX8YZ3HuAM3B3B79uUjcguQUvV6+/gNdc8JQRXjhCz6jcUdBuBdgQJJiztYVzir
	zWhhJ86+NxVAXQfGqBiFv2MdQvnwo0POVgEp/juy+p59HiP5ZA/kfsHgjam9IPy82Si7Oj5qRM9X8
	+1WgtmmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHMc-00000000Hg7-3mxD;
	Thu, 17 Dec 2026 19:42:06 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHMa-00000000Hfc-2JBS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:42:06 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ec860521d9so786095f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536522; x=1798141322; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=L9x4kEMCu7Do+vGiOwwek2alOGgtwLSBBbq4IdVF2stZDI5HHnMZ+wJBKX9a18WSKR
         7BeSCC2bEe7yujUkLegqzlBrQhyjPQU05+yRDphk1kenScB7yf1iSTlyGdVZbde1KmLz
         B5HTYA5aJ+Ur52iVC1BR7YE/GNSAy4wvAKvOEfqs9VaVSNNAcm8Uek9rLj4F6zjWVjke
         4WuC7eSLyLVKPkjMohQY/DGRBRW05YimEJkJRC1Y1yvTLUme1nXSlEVTvCWMFDIGTHuX
         SGrJ3+vtRrGJ1A1pYTbjBEA2wXzXlsYqxuYWXEMllATUVZIed7yQ/32i1RrSHvFOYkGz
         R1cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536522; x=1798141322;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=RK7COIXRx9q3Cja0op/WW4cWwSn9qblxHgJL0PW0j/NUNscQv/fE6i0LBo4NS6EUrL
         LQ4fuGy23WTYaulmz4HpQKljE/lFaabO5piW2tNJd8JmzuU84A8k2ZArGJN09BGScWOk
         TIjT46UDLrITQvi/LcFIPqUCvLYHtLXV64tSs2NQsoKH0v7AeQpLcnR3HOwLvFIGpLXX
         RkT70XL3kzssVRILK7JXjgbDThRLJp4hDPTt2QZzirfIhrd1PExG6JxZIfRMaQEj53MA
         RRxOBzDcMoXq69gKiQ4ZmR/WOoYkYB/dTRrm8FJOEdAHbaYnfSVMRaE9BttekNmeR8/9
         W6ow==
X-Forwarded-Encrypted: i=1; AL+hErGk8oXyiRmLJjnV19WDJOVeYCCFj0odzzBGM3OThcmUeR2nQonhawSa6ci086ST+EVWHL27u+OytMi1ZSlDlrtS@lists.infradead.org
X-Gm-Message-State: AB4q+uE6WrcFQ6ytvXB0HrO6FJJaoU6+rQdf6VHJ/7TN7rO+jMn5fw0y
	hO6hmG+vrbYytW0OwwP1ADTLe7hdjMiTLyh4bvjs8F22P0NKPTifyNh2
X-Gm-Gg: AZFdTZfhtDcjEZ7ih1KBWUMpz84zD7m1iGo3AjHrggsJ8f3w+4AzAuEWhtm/Ye0e+fB
	zPbai3RgPTattvARvlcrMZkrGqnOwsKMcBldPqoKXqSLkcy2puiBczQ/fn7c2gKbLGID7RnWw2j
	j/MTkuIZvVfUpu8+ujPFeuf++IPkVOAqr5fzQuT/ADhax+SNKYVll3ji3RiMuwv/5GtJf4yXz/r
	vNaeBTuf5VP3EUGmLvjVuM0S4LiVFHetqUt15Pnw4ntZOU6P+Udrv8wqj6hVduqr1zkkIfwM+6G
	J+JNq9hyySzZaKI8vsZiysy/PhNrJ7HbHXcrSbbyvwbs9EAtdFWU1dpc3l4zjRNYwqhIizYzmgA
	sCnC3DwqWjU8vdxSpuXBKW3GkhtbUnyZZEuWkgWpD29KMwRhySjkOXqwX+GAzxEKVWV+wbu3Xau
	OWnRi22YQGkFzHNCMZdybxcoM1kV2GOMcOFCQPUi/OqlGOqTQAJFCx1XiFpUytWfQYNEsOItfwD
	3mGiGCQ5gUkknBGk8DmFUWeAxTPPVnNfhiLhNNXQEgtKhfy2reL03h0Uknhu4hkQhUReAIe6q6q
	yuwGEYaytccneGOyk3ROUMN3DQYLOMBpAc+nXoAbbTEyavVxgpwtwui3n+BPsxICorGO7p8B0M7
	H440V2r82a1WSmmfPxi7whVdnprMJTV2+qAM9a7bW9JztJipiU3LgXhNGa5TQl/c9IpjWj+/9v+
	AYPSpbzf9t6dAe4olvPnbeaNVtF5LwFvI0oXnKZGvysPIRUA==
X-Received: by 2002:a05:6000:4201:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ec1f679f74mr4763969f8f.55.1797536521930;
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm16226305f8f.19.2026.12.17.11.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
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
Subject: [PATCH v2] spi: pxa2xx: Load idma64 before the controller drivers
Date: Thu, 17 Dec 2026 20:41:57 +0100
Message-ID: <20261217194157.10786-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114204_746062_27366E78 
X-CRM114-Status: GOOD (  19.73  )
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

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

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
 drivers/spi/spi-pxa2xx.c          | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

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
index 6291d7c2e06f..568cb0cb5275 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -1537,3 +1537,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac idma64");
-- 
2.56.1


