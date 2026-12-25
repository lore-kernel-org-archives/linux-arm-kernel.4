Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7DD606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1u9rq/Tw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBZnjgq8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=; b=1u9rq/Tw1aMAA8orVIwhdlwzxd
	EJsW6BdWao/JkNqYwxopryfcf9Wa8TMjGv3R5UkXurqpM5Kf7FiCwXrk0wPxC1leuAxhvDQ2ThYOS
	fUkjcyvaG0rgiFXwJH8gRBJWk2lwWCNBEMCtZlFXaZl3KEBnYX2z/w9s3qH5MJoZCbKQZ4KOXubNy
	My+xjciIbElM9J5fwp9j986SXVHvSJuGVL+UwJNI5HEY2blB4MAo6cUezoC9mx8IdLk5jz4Sqnvx8
	jt7dZGeJGyHAE7nsojOwvTaxMWYXpFpIXn6VGmqPcXH61otGwt563IhQqHjgyyPtXH0wkqYNBy4yH
	CU+iK/nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2k1-0000000GFKW-1xVA;
	Fri, 25 Dec 2026 10:41:41 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2jx-0000000GFJK-2U4J
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 10:41:39 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so23591065e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195295; x=1798800095; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=BBZnjgq8geHOxsxNYVZFOrYU8RUBQsQkA7rxvKkvrlFCtmxgB8EQGBR+MwE5b26cNB
         myrJUsk1fQGJJLHAYOkRgLjLi15/nt2BYSNgLsnpEYiMT5nJi5QGWQBomX/Gd4F1Yv77
         wiAg7Nn43BNGv+M8XM/CcNYZ6xmzA6CteCQo+Dj4dJCEdvvXT1NOJDZhZWdNQHtmja9m
         MSV7rousKY6GROlvjQdHhmVJk3bWS5x8N2jvtLjbiL7jBCv8C14qm2g5qxhhRN8TyAkP
         qPZYZ5SddRAPABDb/p+PIzuFHFPMmYXwXBYfiEP0Jkea0rT2k5cQ8VrMKltw5HCfhFno
         eZjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195295; x=1798800095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OixJmzInzLoui4p847skzVU/xAEYaUIzGK1LAIN5fQc=;
        b=ErnCoi3lwGtIfgZAynEW68HXhOLim85pepu9XyFMmqHVc9wbe/Wmth0OoPi9LeAbg8
         uBi+WnkHAypNIzYtOgwZYA5TG5EecxWdpWR+81HrUN40CyyuIVJERuRUNm3+yPc/IsSx
         CKuMWjr1AJXZzTBDtcHZqAUACRSsPfWNKiAr9Vl9Pb4sY96v1qyCnLP7xTrkcDbhaPca
         wbuNQ8PZsLvEivsL2CKlaLuUhoaew21ShX7Nq5IA5TpwHbAMgMlCUYM1y5iAsf3knydq
         7uasNhdqQqQBM1lVWC6+fsMp87zQWBF7u7VhomiP1I6WxH+3ASyIMHbLYckbDbjiCWzY
         SE5w==
X-Forwarded-Encrypted: i=1; AL+hErF0eojWt5pQCt60kn4GJFRYihAVqnOT4uQR2VEqZ4VJwO4lTgRZzoyhCGv7OdYI9utgB6upNKWdHQxf8HF8HeaR@lists.infradead.org
X-Gm-Message-State: AB4q+uHr/P7NpvZ8AXQMZTpWTPLOCLlb6oFPSVsxRmCNZxe5+fUyfObE
	036i27f+TM4/2V8RpnxOort4M/XzLWIkH5qG+DNgFRI4ugXqmcGi6ZuK
X-Gm-Gg: AZFdTZcT7Kd2Z07NV+5Kq4s/osJNGxImJRizGv0x9HrskPhxqxmH+UT6RCEyVM6jNp9
	ALfwLPNUxgk/ZPoAnKaHFBn8YF1PcIbsDcq7GsU2oDrtmxZSeCjmFTohwAdunnXbI8SHopn9sxF
	nBI/JyblIS1TXXZ4GciBgWII3yEyT+3O2kt+0ACP5ryqhMv2dEpzHOg+Nn/Q73A83yc9dDtp/bW
	OCzAduoPFVagteIZX3eroIgAPg0jySK+WSU/Vd+gbvqAG8K2KE7tGqcmVSmmR5ylg1ubZPw/5xU
	Af3ykQgQuSJG5P5f4beX2i3DxHRID2DwNZ5Lg2ve6cg0kk8dg1oVZ6zIkLBvvR4q/igvxeOYHz7
	HB3B/ZsMGbDcgU15NP4w54ikydLtG8bMAhuZ44mFDrHtqYoso9w8rV1WE2A31VTXniRA8gMK9+F
	jkhf8KpmYRFWYS9W5TQDjVI0wuekh+jQ907s37zTH82oFge9DjJ3By618JFA+Vltsp7Bs/Q82bN
	EbI+exgLRc36xVCdKRw3px+fLKI6cypnlaGnZmTerRTfSlTUFODRoAohpSeaxwCh87xqDBhTwqV
	fCLNprJotolHqUuiei9oCwQkv56jLmLaeF9WdqKhPDxPjBPiUC3kqp4NJq+vSga5Et2qdT+zifh
	/vg==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr200767375e9.24.1798195295167;
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v7 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Fri, 25 Dec 2026 11:41:31 +0100
Message-ID: <20261225104133.1249134-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_024137_674546_159B3E8F 
X-CRM114-Status: UNSURE (   9.40  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 75 +++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 18 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0


