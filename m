Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A62606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkljcQfx;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BhCQww9l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=; b=GkljcQfxZfeSJw
	Xv2+4c4Kcxz8FnOmxgVXyICiPpTNOt9KR642p03L2KIg5nNIiA8MAKudMijlOapar2clOEhn2v9tP
	wicPkJKYbkZDsRucPspgYR2hm7vyc6el9W2Zn3HuNQQZ/ZHgUvydBjuU8s35wrFDvSVdLnhlf5zKI
	89Ghe+V8TUq+DM9wVVRE17QQXJZG6wegjsxIkn1k18HGsl9YQF9lcTk+KTpbSYvp0p48EeISu9aSc
	IBZzemFdr13M3b7DHWKVXWNcWzI3tjrEpD1JTHk4R3mOKFFRoNVligzZ0lYsYS9Tg/1Moi1IgmCkK
	BKN2ugHjXNllvDaHhz+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9un-0000000Gdaw-3sDH;
	Thu, 17 Dec 2026 11:44:53 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9uh-0000000GdWh-32kA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:44:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AD264C072A0;
	Thu, 17 Dec 2026 11:45:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E52A604ED;
	Thu, 17 Dec 2026 11:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB53A103C1197;
	Thu, 17 Dec 2026 12:44:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jYt4JT/E1acnMenWk0xz47qPWobnAJcPgpa1pPC16ZA=;
	b=BhCQww9laiyVtv11UbDC/Qe8fsUvq8bDe8YJi+xuTNBlQoa+5Lz8zl6zKARbh/+b0yYKQG
	Evt/D2HzpkRQEQq1giaVY+q/4XVSzwL67bvXZpfY1J7r8uKqDeAw6veZanpo0mXrMkF+RW
	SMGs3QDJrticru+oczcZ2LwfGKxqigY/SzPb57ln28C6qLy/vPztae8RuQo/Ho7ANLZa3/
	srallSfLTLhXWD4BgTzX1bz4+yy6c8FalIDB7zw86BPD1fnExHmQbmJ15MWQJjwmbjieYQ
	tMDZPHU4gJtZjMY/ippiXjmqaYcmGafpOUFnArJdXLxAVxbTA32lyXPhFqKgBg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 17 Dec 2026 12:44:31 +0100
Subject: [PATCH v2 2/3] spi: ma35d1-qspi: Reschedule during long PIO
 transfers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-2-49a7b573eb40@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034447_918151_2D5CAD9A 
X-CRM114-Status: GOOD (  12.00  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver performs every transfer byte by byte in PIO mode, polling the
FIFO status between each byte. Transfers can be long: spi-mem operations
may span an entire block, and regular SPI messages larger than 4 KiB are
split into 4 KiB chunks that are handled back to back without yielding
until the whole message completes (eg. a firmware upload).

On kernels without involuntary preemption, nothing would yield in
between. Add a reschedule point every 4 KiB in the data loop for long
spi-mem transfers, and one at the end of each full-size regular
transfer.

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/spi/spi-ma35d1-qspi.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
index 1ec631afa403..fcbd18163d22 100644
--- a/drivers/spi/spi-ma35d1-qspi.c
+++ b/drivers/spi/spi-ma35d1-qspi.c
@@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
 		val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
 		if (rxbuf)
 			nuvoton_qspi_rx_byte(rxbuf, i, val);
+
+		if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
+			cond_resched();
 	}
 
 	ret = nuvoton_qspi_wait_ready(qspi);
@@ -598,8 +601,13 @@ static int nuvoton_qspi_transfer_one(struct spi_controller *ctlr,
 
 	ret = nuvoton_qspi_txrx(qspi, xfer->tx_buf, xfer->rx_buf,
 				xfer->len);
+	if (ret)
+		return ret;
 
-	return ret;
+	if (xfer->len == NUVOTON_QSPI_MAX_TRANSFER_SIZE)
+		cond_resched();
+
+	return 0;
 }
 
 static int nuvoton_qspi_probe(struct platform_device *pdev)

-- 
2.56.1


