Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFE2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8PJGODv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWwM1Hvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=; b=t8PJGODvff9vo0g4w/nQhZzbAg
	D94ko5PNzm40ivPW5aHT02vnEFUB579d3lhepMHzibf5BoqaYi9BLYEE2N/0tu4xZu/gJH8GN6lsq
	VmLO4MAlr75SFauCNFZby3QcJk9Bbdqhxh3zngT2bEDV6V46QwKE48gG22IK7SbEapItl/7b3evMA
	LFO31VagaSkb/+hckd+O4I7bt94Fwr6Gk55e9uGX4drQfBu/Trge7pbnYfGmqu7pkLWluEKZgVRYn
	Ng0JMpIAa+va+PH4Igt4H94bNYJW5pVVVvAiHJaV8ng5SA/osYQ8kxGnx0xmDaGF2XVynpsTSsr7j
	Ev3xlWIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZ0-00000001Aea-0noM;
	Sun, 27 Dec 2026 18:01:46 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsYx-00000001Ad6-1peR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:01:45 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1432612f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394501; x=1798999301; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=qWwM1HvjC8GUvxyKBxli5IzlSbfaPClj8Dc4oZYAFTROkr3ai/SiFP9ERdr8dsmm27
         f7MBkCIgW7UuNiLeUR416xDU4XhQBfiOrNyymY1ljtQ9BWuINUOIPSVKIPZA0wYea3ek
         S2K1pQ9WhTB+GJRi+3cWBUoJfdP0uqv4MN6dXXo6wuCT+grmsEqjiZBEEgUpMBxTSy0V
         sn6jYkJJuFnnd02PrCty1L5DFU9igG17x5bLo+ATB61L+tYeQzLbsysJgICmY+aq3lkf
         53yVK0QkkC0vmteThthEgsKLxR8sYwSDQnxfAjXRZVZU338PGQMKi7hshuiHSwwxsdPQ
         Opmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394501; x=1798999301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=WuWSSj+Prnx3KlMmn8Xn44XTKeyvOVRdJ8Dk1xwfUxloyRNxLtAwjeJsE4gV6UFlpJ
         S+Daaq7wRKGWVHQife0KXlwOePWu2Wt5dxIgtkxLoLtHdbBO115hxuiQpWe8sopx18Wo
         NvV7yCK+t6Jwf71vHV3Q7qTQMCGK1MGXuQUcrePukmnYqQFKMrBixmx0MuP56WZc0kzk
         PVZPxByBWcP+l9XHvps8+Yss1bP9502duw82bRLlHT5EqJZmQ+NiMzqEqHkmJtsUN4Wn
         pbmYZfLNGv4DPJll7ZilENwsGgeuglVdrzXJzNoz/l1t/VHcutjwgQrm7SqJdCORL7pP
         +0wQ==
X-Forwarded-Encrypted: i=1; AL+hErGw1DxTWoJlvfHf4gVCN17ypoafxf+/aB1MhKiTcEExl1Ogyq2sdMw7v8lmVdlMN43s3oIAjssxWfHn2W1o0jF0@lists.infradead.org
X-Gm-Message-State: AB4q+uEnYQxznLcqfWPAbZ22Br2p10SCsYKiZQLaH17WsVHkbsH/I6Jk
	BXvTdWUf+hu/lpILq/XjHyIz1+f6u7TQH4UCEFkmmidzQYuoWTAkCCuO
X-Gm-Gg: AZFdTZfuN8CKjzkcd9lvd2PhePfN8PTi5zIPLzs/KOWKWCNIyiucVdXSQb3EgOJa1y2
	tRBl058AyWsHiDmXghMRx9iW3meRTnHrc/Xh606ifpG0W4yLNA6StJtYcKCUG4x5ZQ0gGHjgdvt
	sBzjM/x35zxoDmJpBORcTYACwSGueKNHJxybwRCmYmo4telM/lxCdjtzBFOqmjaYNWuB644E5Ov
	Ug0SPlnyNOjBrN8qiHU4sQocicX/1eglFEkxkKIR9cJ2NCAcYPTz7N0byuWJ26RyrZEq0xVxes2
	S7Qns4txrfNJRukmi8WZtxE9bh+s2y249++MbBonjyGBC0jcrmwOkrYz7ZJcIGcz4X4yYicj5y1
	ntOr6Qqu3Y2al39QE582FA5lidOnGWaMy2Wh4ujRFpmk4QGcUqKhe82AqOzEA8cA36+GP1r0mX6
	eq4eF1V6VYgvQamM7amX3NDbdjJdeejUy72k0+KS5mr68xKk1kdRK03irnGzDRMB5FQDvk92vV1
	KlQSQqLUQYNeCu4Aezs0j74c8O810KIlLHcVeObAQcKntffIEnWHHcsGQTVYmTGaDqSbi9kota6
	qjSBG8Dj6nPBm4Pf+J+lwpSfOBQTmRvBPvA1joqyIOUIyu2BMm513owMgcvmx7wKuMDrjJ3dylc
	3hg==
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id ffacd0b85a97d-4eff7c29bdfmr22724875f8f.23.1798394501159;
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:40 -0800 (PST)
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
Subject: [PATCH v9 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sun, 27 Dec 2026 19:01:37 +0100
Message-ID: <20261227180139.1786983-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100143_642636_342BB080 
X-CRM114-Status: UNSURE (   9.63  )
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

Changes in v9:
- 2/2: test I2CR_MTX instead of the DMA direction in the interrupt
  handler (Sashiko)

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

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

v8: https://lore.kernel.org/linux-i2c/20261226162231.1483233-1-mehmet.fide@gmail.com/
v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0


