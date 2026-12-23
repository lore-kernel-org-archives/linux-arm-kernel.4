Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B343D606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KhEogob5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n92K29NN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=; b=KhEogob52x03VI
	MIglUY2K+k2RI2x3cy4j3NxkkOw1H9BmGQMjdOwPHqsB+OINuj1ItNj4Uir8Hz6KPnfcZkCj9j3hb
	XPit1cW6YqHVggpzh3t0KisDozZGcKQlAE5PZJFFp/GZlh9iDjPoiOKqEus4aR4lDvecoAErTKJaU
	ohZDGpjIFX1Jw02zGH1mcoW6n6MoShSeLqtsegosO/fnxhSFoD/P/maAH/FMgYo+om4Hbhaxyaccz
	hT7+hZaPtFcf+Wxz2Wo+FKvkSuMYYXu1IC+3v+A5u5b/3XxXjxAQRs+pNfKnC3wzOTSyx4vXZsAtr
	PDRiirpFJM/iMOxnvSRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2Y-0000000D6EK-2u5C;
	Wed, 23 Dec 2026 12:01:54 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL2V-0000000D6C3-2mNA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:01:53 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f721f49a7eso11100995ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027311; x=1798632111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=n92K29NNWGehqf1EETafLoaU9/HYoRpLZiG0rYj8bQAjYXCVAzIeg36LVtTY0LqCzL
         X0jDpTnqz9lt+IowXK1S6RmjgRsckYfwzIt3xmhoZoohA8UPul/A1+lload4a46mv0vC
         NjrKZkmmOIIckRFaZOWsNRFzo4YJ9QMo9s6HLHbQF50pOB1JTjRaewrmrq+Zz6yl86Qk
         Hr3Dx4O9vUl3M0smWGbklJNpoedeOCiZTEcqesmam4pDiasKUBq4axIoi5vgg2sb/yQW
         MSsk91rSUx7kwlw0om7u1HRF3+sDZgUGtqKep++1Q1C4PuWB4WUnrp9QM8CnAgYtb0nF
         lR5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027311; x=1798632111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=CNUWHS+jym65rfZLYsr4ICpTa+b1ve9qh/yVGL/W/C9GTjk28bgGsH22dJ5TIBkPcJ
         OBPv/yLzDfShbUUmpIf25nSNXEzhzXZKeaypQtl2EVW1ssLK7HBBeqA1A0A0SydCJODy
         8dVrEdC3Sjmwcfyy4yEXcDgsgs3RwW2imanDDkHUftENsveAQgPu/9z9Etfija5424kf
         f/20a4GayNc8r/ULPmFasELUxxuhu8UuuKjFTWf4isC67BIiIN71EvOQxOLaGGnrqUPQ
         wqTcwVO0NDx4OcLzUynrMx89/zzYHYgqMLFOE6tVrpiF+lPy76Q3+Mu1ntXtTg2KTPZP
         l3xw==
X-Forwarded-Encrypted: i=1; AL+hErGCLfgBZF/ed+aQ2UZXl0H8TAqa6sjIvzK37i3SiVkeu3Lum39kzmmi/b/AYD3o0P2STYDtgMnPiqfhGsf6tREa@lists.infradead.org
X-Gm-Message-State: AB4q+uHb5ruGx87YAyyXcUyM47m9rXpyNyfj5s+tWzWAbFnOfnke9LT0
	j6r0lWDmXfOvGl0XK7AV32XwKaujbEqTgR8ibw3FaXr9hYAhBZWXWKNJ
X-Gm-Gg: AZFdTZcsjuvoQ/L8z8Bl1zmF+zUjGYSgyJaFoIK/v6znXvmvfzPzZQRsb12zA4QkXef
	YlLIdCYZoFIEjaZYvka56umWwwQ6rsf6MtVAjZwZYHrT3HIlrts+HuXUyk+iaCn7ZWcvZqkPBJ5
	nNgWNoQ9fwu0cvzGSnq0fyrUqqHbhEbWouUCE7hqaZqgIvjncFs54UjZ2bbayP2FWEwOeoC3Mit
	RCp174faihysQc5RsFuE7cehE2pTud7ZIja24bQb3MaaR7iOJ1L+TstKSYTgDEfK30MChtPwCNm
	z8uswGHAyD6/cJWxYJ4QbtCH0xFP2kEQ9Ruy9sbh2Hk1RdayVwg1aNto3FernQrnI2d+pCZjKYG
	WjQzXLHIrkhi9CRhuqwGdslMwHyNM7HvxBkrOw744mfNaW32+TgsjixOe8XiuB4xMtk2OPIZrVw
	vQv82DVxyr+KwOFvIbSyQJWr3goOchPmQVD2nhqkbp97mjSH9UbAF3zoShuHfVynXIBwVYsMxvp
	oRrotpAJ3p2ll+6ZyqGVMAtSwEPBjQhD8YaZys47VPtiArn/3MPAFpe6ukS+N8ZMfdTlRMOHwfH
	k+7vzGrv5MPYpuI5oZ7WglorgULUARSpoHtqvyHFb9EAtlx1+WL/gsOzRkSYDO5fCXA+3dLaMM8
	QkrHX4SGV8Fdc
X-Received: by 2002:a17:902:ec86:b0:2f5:3a4b:e040 with SMTP id d9443c01a7336-2f7723da0e8mr41641765ad.58.1798027310624;
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers
Date: Wed, 23 Dec 2026 20:01:16 +0800
Message-ID: <20261223120116.607-3-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_040151_715647_069E3A95 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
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

__spi_sync_atomic() invokes ctlr->transfer_atomic() directly without
calling ->prepare_message(). rockchip_spi_transfer_atomic() currently
calls spi_set_cs(spi, true, false) before rockchip_spi_config() writes
ROCKCHIP_SPI_CTRLR0, which can toggle SCLK (or flip a native
SPI_CS_HIGH line) while chip select is active.

Call rockchip_spi_preset_mode() before asserting chip select so SCLK
and native CS are driven to their idle polarity before the target
device is selected.

Fixes: 324d55c0103c ("spi: rockchip: Add an atomic transfer function")
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 4719b8122..428314608 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -786,6 +786,8 @@ static int rockchip_spi_transfer_atomic(struct spi_device *spi, struct spi_messa
 		return -EIO;
 	}
 
+	rockchip_spi_preset_mode(rs, spi);
+
 	spi_set_cs(spi, true, false);
 
 	/* make sure all interrupts are masked and status cleared */
-- 
2.17.1


