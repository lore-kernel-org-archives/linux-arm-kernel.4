Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A36606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5s8BJ2p;
	dkim=pass (2048-bit key) header.d=kasad.com header.i=@kasad.com header.a=rsa-sha256 header.s=mail header.b=fdHJeunz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1gu7L0Qf4uL3qjgxNx4O6k1ZfuQWDhyS4FOd6tJNwvM=; b=o5s8BJ2pPknDrlCuM63SQgbfFl
	gIaaHY/GTbpuIE8c6K4FmVtl/t7gjlq8N4Z8unLzpEi/oQHYk6QQBsspLpq/xH2Xwz+oXuz38Sj6z
	YGIRwi8nBeDewbvTZQSg7FIxTGSZx1e6T+vV0D0z8GP6eDD9J/AU2GVEicUKuZqU5Fny+Ll45XYN5
	NolD6G276TeFh15QvYdkfLw0fFemtKTtmLVfZ2niiRom3NcbhBuaqXBMUvEqqb9uhPTyR1iUAQf+5
	8bcL8XVmQnPkosACcN+uwX2iW5b8vz6fpXx6WAM1QQHwWsUjrA5PD6MnBpU2Z+eXF3l7EfUOl9X8M
	G3GIPV4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgu8-00000004bJM-04Lw;
	Sun, 13 Dec 2026 10:34:08 +0000
Received: from mail.kasad.com ([140.82.7.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgu4-00000004bIy-3yw4;
	Sun, 13 Dec 2026 10:34:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kasad.com;
 i=@kasad.com; q=dns/txt; s=mail; t=1797158041; h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding
 : from; bh=9g48yNK4xXiuWvGkHczW3j/W3A4jtoDP347nOr1f7CA=;
 b=fdHJeunzayLEU1hXuenibCTZZxHw7CccHYO1jfjQLciQaok71SRPMcb42sx/ObTPNiciR
 sUo0UCZ8YJcNQEOXv7eQ0+ujjIQjCRVb/xMXBnUtWroLs9Dhc7JHFkuCLfDLe7LBkfpkPb9
 /X4DditFTOyjxtm14aWrcND3BH9zIaZfodAFEBmNNMe1NqHELfnappMaooKlf6hA1TKenT2
 p1qrYHiSqnxfaZo0xmhoTVYNASOxomAFEqy8K69+8gSXY2hVTVuUldQOxk/yo/HwX0WpOAw
 qFIbXxIpaoH84idDhAM1ULVHNTBQvykr88CUgMIJq+Uc+S/5EVs0acCF5BwA==
Received: from kk-optiplex.tailc45c2d.ts.net (unknown [195.252.220.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by mail.kasad.com (Postfix) with ESMTPSA id 4C1971F584;
	Sun, 13 Dec 2026 05:34:01 -0500 (EST)
From: Kian Kasad <kian@kasad.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kian Kasad <kian@kasad.com>
Subject: [PATCH] spi: bcm2835aux: Support LSB-first transfer mode
Date: Sun, 13 Dec 2026 05:33:38 -0500
Message-ID: <20261213103338.381649-1-kian@kasad.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_023406_064679_47C16275 
X-CRM114-Status: GOOD (  22.14  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM2835's auxiliary SPI controllers have hardware support for
toggling between MSB-first and LSB-first mode, but the spi-bcm2835aux
module doesn't support configuring this (it only supports MSB-first mode).

Support the SPI_IOC_WR_LSB_FIRST option in the spi-bcm2835aux driver by
changing the bit order flag on the hardware SPI controller. Byte layout
in the FIFO registers is adjusted accordingly.

Tested on a Raspberry Pi 3B+ using the SPI1 interface to control a PN532
NFC card reader via libnfc (modified to use SPI_IOC_WR_LSB_FIRST instead
of reversing bits in the library code).

Also performed a loopback test on the Pi by shorting MOSI and MISO and
using tools/spi/spidev_test in both MSB-first and LSB-first modes with
different payload lengths and clock speeds.

Signed-off-by: Kian Kasad <kian@kasad.com>
---
 drivers/spi/spi-bcm2835aux.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/spi/spi-bcm2835aux.c b/drivers/spi/spi-bcm2835aux.c
index f6847d3a76de..550518c8fc8f 100644
--- a/drivers/spi/spi-bcm2835aux.c
+++ b/drivers/spi/spi-bcm2835aux.c
@@ -155,18 +155,23 @@ static inline void bcm2835aux_rd_fifo(struct bcm2835aux_spi *bs)
 {
 	u32 data;
 	int count = min(bs->rx_len, 3);
+	bool msb_first = bs->cntl[1] & BCM2835_AUX_SPI_CNTL1_MSBF_IN;
 
 	data = bcm2835aux_rd(bs, BCM2835_AUX_SPI_IO);
 	if (bs->rx_buf) {
+		// In LSB-first mode, bits are shifted into the register from
+		// the left (MSB side), so the most recent byte is 24:31.
+		// In MSB-first mode, bits are shifted into the register from
+		// the right (LSB side), so the most recent byte is 0:7.
 		switch (count) {
 		case 3:
-			*bs->rx_buf++ = (data >> 16) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 16 : 8)) & 0xff;
 			fallthrough;
 		case 2:
-			*bs->rx_buf++ = (data >> 8) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 8 : 16)) & 0xff;
 			fallthrough;
 		case 1:
-			*bs->rx_buf++ = (data >> 0) & 0xff;
+			*bs->rx_buf++ = (data >> (msb_first ? 0 : 24)) & 0xff;
 			/* fallthrough - no default */
 		}
 	}
@@ -180,13 +185,14 @@ static inline void bcm2835aux_wr_fifo(struct bcm2835aux_spi *bs)
 	u8 byte;
 	int count;
 	int i;
+	bool msb_first = bs->cntl[0] & BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
 
 	/* gather up to 3 bytes to write to the FIFO */
 	count = min(bs->tx_len, 3);
 	data = 0;
 	for (i = 0; i < count; i++) {
 		byte = bs->tx_buf ? *bs->tx_buf++ : 0;
-		data |= byte << (8 * (2 - i));
+		data |= byte << (msb_first ? (8 * (2 - i)) : (8 * i));
 	}
 
 	/* and set the variable bit-length */
@@ -405,9 +411,8 @@ static int bcm2835aux_spi_prepare_message(struct spi_controller *host,
 	struct bcm2835aux_spi *bs = spi_controller_get_devdata(host);
 
 	bs->cntl[0] = BCM2835_AUX_SPI_CNTL0_ENABLE |
-		      BCM2835_AUX_SPI_CNTL0_VAR_WIDTH |
-		      BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
-	bs->cntl[1] = BCM2835_AUX_SPI_CNTL1_MSBF_IN;
+		      BCM2835_AUX_SPI_CNTL0_VAR_WIDTH;
+	bs->cntl[1] = 0;
 
 	/* handle all the modes */
 	if (spi->mode & SPI_CPOL) {
@@ -416,6 +421,10 @@ static int bcm2835aux_spi_prepare_message(struct spi_controller *host,
 	} else {
 		bs->cntl[0] |= BCM2835_AUX_SPI_CNTL0_IN_RISING;
 	}
+	if (!(spi->mode & SPI_LSB_FIRST)) {
+		bs->cntl[0] |= BCM2835_AUX_SPI_CNTL0_MSBF_OUT;
+		bs->cntl[1] |= BCM2835_AUX_SPI_CNTL1_MSBF_IN;
+	}
 	bcm2835aux_wr(bs, BCM2835_AUX_SPI_CNTL1, bs->cntl[1]);
 	bcm2835aux_wr(bs, BCM2835_AUX_SPI_CNTL0, bs->cntl[0]);
 
@@ -483,7 +492,7 @@ static int bcm2835aux_spi_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	platform_set_drvdata(pdev, host);
-	host->mode_bits = (SPI_CPOL | SPI_CS_HIGH | SPI_NO_CS);
+	host->mode_bits = (SPI_CPOL | SPI_CS_HIGH | SPI_NO_CS | SPI_LSB_FIRST);
 	host->bits_per_word_mask = SPI_BPW_MASK(8);
 	/* even though the driver never officially supported native CS
 	 * allow a single native CS for legacy DT support purposes when

base-commit: 53da25576c1940c80e1f3760aa2faba806f9c09f
-- 
2.52.1


