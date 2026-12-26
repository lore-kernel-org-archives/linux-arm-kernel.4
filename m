Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38651606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ufdMv8UU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkU7h6b4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=; b=ufdMv8UU111RlNYLdKZqt/8UuF
	Y5qg4uQupEfCHQ5WrxqgMaLodvKaf0fIytOSzJjizDN4Ep1Qg5Qu4xYq39raCtQDEiKCMTPkrp5cm
	HXZ5nmZe5y7851mGN3vBNzkNrWgW8hn6ap1nZU4nXyJzDhiX7dwm8msHdn+hXXLDk57jLW/PqdrZm
	1vfwtUwvCIQu/8BzPbbTfAQW9lUjTolnx/IiAQNT/LQvVAFgquxz5Ks1h/nTiguiIbB0RZXJa76JN
	wOPKhnx1z19eJxUCEebLVXFdJeqYi1aQqPW6MUek6enpSyX5KQ17QsgkAIWG0dm/3KF8+fYxJam41
	xoWXMEUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXb-0000000HZpf-3Suk;
	Sat, 26 Dec 2026 16:22:43 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXU-0000000HZnl-1yWx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:22:42 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso40770395e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302154; x=1798906954; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=bkU7h6b4wHrC3dzf73zGvKFDYpt9Ph419lwvygizLj+0l1p6mS4WZwZjBgFOVMOlU0
         ZrO5Zlx1Rub5DNo39R0DDBKgvo2GUifPVoy44z226PyC+Y/wD4aBr1hVpzc/2qoXeHsM
         WpqdLTkR3TKgrbGxA/EWsYVuB3fxCcnO8aSayd8Q3Ztwrdn5uAn2iEO5mkTZ6SSGRYfU
         zYtjDTsF8g9zRRF5IK0JIanssZTmBrWgsv370rPv7z78b6Vewcssn/6VBquUUDt4qNBi
         tHy1cGOf1j5SLuxPolS+LzPmUXP+AyGhBXnzQGwl/QoDgkmELx4H2cljC7f3gFn0MtPc
         Up1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302154; x=1798906954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZZRNenUkpul6yftS6q456elq/aAxwrrA+Tcj+iEzu8=;
        b=z5xDRwcpf5Wwx+wUHnFRfsB0WTkrK+MW9RzFsl+RIvpQxiMoxljQTURDkkS0qn33MJ
         Xbn8txaIjv6momWvNsIPaMUEcMaHQrpQase7dGu6IqzOUFhl/ZOlQ5vUVDmp/FA+OS4E
         JC3TAJgK7KEuL+h+FAOWLELdon1alccVP+JiuoHAeB/fbaHVHIi5uVPKCIgyTx5SsgFM
         SbS7A3M9uLkkePMqKhn7OlmFa5nhRT5NHmx66jL99ah/xL92pzv7qRvmJiiEMlVIVKJG
         ut76ogdU+niB+fwPqU0d7295w7dzvd2q0qy/px+2uugbLGSqkqq3p+08V4k0Wsn5DJdh
         GoCQ==
X-Forwarded-Encrypted: i=1; AL+hErGoeB0T4ZjtMqD2s4BXM+fx6LLgxaJuqNoczfihgHQ4z01A3AAEO5eJTjcSkUqZ9hUuDqAG+5WKXvyr2VKh5aTu@lists.infradead.org
X-Gm-Message-State: AB4q+uFmtHuKhsCZPFxPLvCVzERreuS193b+CUJTHu7URyyxwhIN2fgw
	q/bbux4V4PzJcFKbAcF7Dea9v87pUBSUsbMhRjahkVWCc+iHJ83UcEPM
X-Gm-Gg: AZFdTZc/yowyUi2g5ZW8RvQrJ2Igfk9MQPBKUXifGlbbuI+H0PxV3D9TzATjza/wgkV
	raa6cQvuC8Dto6RMJGdjK8hFC8LiPhY/WBV3XLMr6l0R6qlvjXcKHQG+m5KenVuXGU+NDbfQjHX
	IjlRw59soFFWw2xL4RteT2n1vWY5txE/21laAb4sbY6w4vJvkpmUb+2v/8pa1QJCUJ5GsN1hhcw
	1eJeLxCMtluS7zQHssYZWb+J5nVKMNm60pYVyTTkQ9rIDjmidNIE0/ddoyohq+yuxCGCHVoviS3
	+jN1oD8+CAVNJ1ARIjCdipl92Ol2QsKhFxWDhr2yaYfXcj+4CVUE0zJ6YWNHsUMaH3Le01yBcWL
	DcHaRVy5tiQEwgKOa80QEPu0RhlRYJpRCghNzeXTcJw0KuUYFxlIIgj0/sYaGjugIZpgjQzxwIK
	H5fPw/wdpL99W+ZaakZTAntRlWgTOBgr3HLP/rUou6zsY06ox8MaLd8y4+3RCOgCkB2t8F+HVlm
	is14aiv/dwDS6t7GItfHEas5zojnLyuGJFyB4vOui8ln/ZfBuGvokd2xltZmFmZodDQOTZTwFyY
	Ll1EWIwyNfCVs8gS0mrhBabXr5Hs2SJ8MGX+cgH0H8G6122jCvlBN0et
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr180913675e9.7.1798302154281;
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:32 -0800 (PST)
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
Subject: [PATCH v8 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat, 26 Dec 2026 17:22:29 +0100
Message-ID: <20261226162231.1483233-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_082236_556880_BBC94E85 
X-CRM114-Status: UNSURE (   9.70  )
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


