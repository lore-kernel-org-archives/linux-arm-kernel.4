Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2388606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gCeOZrhL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V58B5w3x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=; b=gCeOZrhLRCL5SSWqSfT1G4Q7q3
	bVfZHQZtaItGbGOophgz3pMiV+erkeTviCoHadyUzhIUQMzctpl0cwfCHKDycFaR4+9SK2G98coeG
	XOh75u8u5+tY5oJ4zUrckHuMUStFo4mwMsI9YSBOYAr6PZyfT7NYJUV+kvWUMm11CBEgDp8s7ztaw
	2MozhLwtLLDnoU90BcRllCNiQwgJ8XOCyYI8TH8wzvRxf3ffIWCHAd59GYGIEMpik8tszJTA33W3u
	lp5Ha9KktRF6DCF1Ws+T8NvwjtzoYdLFIbn/fBrDeWip802v1dlA+g8CZ4UsGSGAw6DpAunU9H05m
	hkUSM26w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRL-00000006feg-33VF;
	Mon, 07 Dec 2026 17:23:51 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRJ-00000006fcf-1JKF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:50 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722343f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664226; x=1797269026; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=V58B5w3xg2LPUrzyhXP+C/REVpSy3aNPUwOezHUtiopP7sYAh3HCKBrUJpNFKnFhds
         Un8EpEjQQ1KqpEEwQbrcrdqOPIpWWwCtn5HFNPuht9pQiOwKvPB6BH6xW5Gss7A//PuS
         ED8zZZMIgPYo2L8yIe+yGGwOagTb+nOiNy1KcMWseXIyU+irEixCBnroQNt2nd/xxOGZ
         G6FmLXzPpkHhmLK2JHdJOZlP+r38QrKZgRB/pHxpMYlMcoZBr38Zdd5P1kYXGoqdZm9X
         DmuY5ZoRl4xost2x/Gnkay+t14czvfEFlkx0/aVE6y0Gun3qZAci6hWqpE5nxErgRyG8
         CNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664226; x=1797269026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=M3XdFF3SwFIfzgEl9bw6x5eISDQrr6TmK4Yk2TBKWZIGVrrf26kPiEE8SpkFo+2UFN
         2PQ72a2NFHRSICOn8ObROFch7TwGLsHVlvZ2Sid4tm4Qw0ufnJaZ4dhpjEbgY3qImoNN
         83/o7aAdRUWWtkDL2rGpGT9Oq+N88mIfz4fR2zEDWe/clBPudfg8sRZ7jtDI/XBU8UoU
         z0anO/wcSakVG0CVX9bhGV6gJF0SpEQ9gnzpmhUDYSjKWPqytXEkauBSkIOcq8ZIluu7
         UqzAvQKb64JeZxqt0SQzWC/SI2E+oHmYf/y1b8IVq9W8hMQgkbr3xpmRX4ZV9kFE1kjJ
         TOPA==
X-Forwarded-Encrypted: i=1; AL+hErF8Wzaj3qndtp72GlfezMBXi98q3x/jjTZLFq5fQlbv28OJMseGZ9o0ym4CByto8KbuyffUaqH/qvtTKBPnJYep@lists.infradead.org
X-Gm-Message-State: AB4q+uGen35kuJe4z8ap3lrQS9JgGi9iik5g2nxZDNHLuMzWekh7KB4h
	UnH2aEg3xsVektRbFdzAHwPVwCvI2ppcpOaT3FctmbDyTgYz5UhmLSEA
X-Gm-Gg: AZFdTZcwzyqeHBMC57nO7enmvfIJutMnwIt5GmqRrAWlTyRpodn6SrNUSRSXWZjV9D+
	xHRdu9TK3xZWD2QtZCD8NJHco6v0rvrrRhjUTUNs3/3GyZLY2Il2eTCSNp2E0nIoGz/QfUdt/wD
	+P+ZF/O9PK6EQS7X7E1181I2kDave/070E754A2iUozJf4pohEqSxotXsSoj1/jZanbKxHrtV1a
	M2/LHM2tsqePu+RxiPWVoapYr9FZNEw9AiH6Uyt1I3lf/p4tZCamyLkr+TO+6ywIesPjW2zk0ex
	COnIYnX+X03vjWLFW2XQmaldAoX0d6BCEv+XP8dlIxLMYKuX5aJ+BdWfVJm10RKik+orF/kL0P6
	+eEkZfYjkxuw90CrfLcROhKkOy1nRm3EQEZ5JyPu5MjoJI2S7EUk2Qb/p2iVR/A/+Mb0+1nzRu6
	hcddWtpp2G/Ww9qCiYtjnKSTZIjf4huZHirv8v9ghuDHNDnbkccOhPDLAr2taHoskLAVAQmDfLB
	we7hiSA+pXeqN+YgpZ6dceovQoR0umlmYkgVTh5Lmal7Xo784dbCZwpNVeKwDDojZ1ciOI7Y6Hc
	dUzQtBIhZhTpbPmIWLP0yyr6G4u/HhJ2ljA=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4dc87ee2b03mr3684562f8f.21.1796664226220;
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:45 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Mon,  7 Dec 2026 18:23:40 +0100
Message-ID: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092349_378976_B83BCD3C 
X-CRM114-Status: GOOD (  11.07  )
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

A DMA write to an address that does not answer leaves the interrupt
status behind, so that the next DMA read returns 0xff for every byte
without an error (patch 1). It also leaves its DMA buffer mapped, as
every terminated DMA transfer does (patches 2 and 3), and it blocks for
DMA_TIMEOUT before it fails with -ETIMEDOUT instead of -ENXIO (patch 4).

Tested as v2 on a Colibri VF50 (i2c0 with DMA, M41T0 RTC at 0x68), each
round a 20 byte write to an unused address and a 16 byte read of the
RTC. Without the series 124 of 200 writes timed out after up to 1.08 s
and 163 reads failed; with it every write of 500 failed with -ENXIO
within 10 ms and every read was right. v3 does not change the code.

Changes in v3:
- 2/3 split into a helper (2/4) and the unmap (3/4) (Frank)
- Reviewed-by from Frank on 1/4 and 4/4, rebased on v7.4-rc6

Changes in v2:
- 2/3: new, unmap the DMA buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last byte the DMA writes (Sashiko)

v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 52 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0


