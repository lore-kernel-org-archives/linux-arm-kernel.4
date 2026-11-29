Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDB4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRqyNF2T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEp8eTb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=; b=KRqyNF2TDJln2sjcJIskkFEyXJ
	+HgBROEypXBU0YDBtVUIZqo0+gCq6jwbrTBzPNoCKV5Q/Mlosj62yiraBsTFXhF2G4g/ujYjc8RN+
	MZx7ios/sLimnBMQovVcH8oH/egxmPdYe2vH4bCIrJSXKL+Bs29HFwyraw8+Z1qOcIA8x59YkHmj4
	rSBIrTBhWI/20xx6LlRGziv2oJUNDb5xLXVEuGlw6IhieYt882jyRvA4XV0byFqXjLxx7vY94Ywz7
	VO/u5K7xcAJoMYyc5f/Jpyux55S74RyE4nI8CFTbDHPffK6LYZNb00ceRMf5tWtSwSTroIQ/+Mb/q
	VGahqG5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoYU-00000002e11-1Gtg;
	Sun, 29 Nov 2026 23:43:38 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoXt-00000002dse-2a8H
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:43:03 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7676906f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995780; x=1796600580; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=XEp8eTb8C3pPYGHN6SCCimrTbRfXH/CD3L8vF7e62HQ3hPMyuarHNaO0Px0fAtFjHb
         U8tCTKOubKdf7+YkaaHbTMN1OG4yHcWDoS77t+UMgYvDeVDeI8d00Yvgro0y3LsknYNa
         jbTwu4mSaUBpbuece34WTpI50tcsJsHFK0uWF9EO7tLPBxVpxkUQi2YxTydy+rq7GMbM
         miCBUNjpS7kaPrVNLO0lrbrd9WNlKQ48SoepU70lDCbBYLS3SN3Xb15RtvhYvzqXbKuK
         doEpk4gX3474+CYhVkHQvWn3ifkERvTaG0k6s3hIuKxw/7TCqcyQK1xxfKOq1C49oX2o
         wo0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995780; x=1796600580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIpvHnQfFrhdoEufzLSrCVe8KWsaiqmINZl62VHREtg=;
        b=vkGzM8WmQ9ewT6So+61G0a2+CuTx0DXggAZumwwsUTt8D1k9099TTp+L8ogdFKC9dO
         iHao5TNweb8roE965m4Ymbvs/mtapMBuQ2WjsVS4RjxjPKD7PsWvjJbhcPpHn8PWYuaS
         OdNWA8NfrNuOsJhib/DWr46Ql2aRUZpXmqQwWKmVCjGdqZlmZ1ip5XUvVARC2shYmhuv
         QiXaLuETlVkSKS3SXgqdpcctTkRuCH7ncCNeqsMu0EeWD4nSlbvSLzyquPawY8naZp+W
         vtOymk7hz63E2k/2jUk74BOBgSHe8xvVj/gOoxU8erCTEEN6VQ/HON7SGinRsXjKBuPm
         BzMQ==
X-Forwarded-Encrypted: i=1; AL+hErGijEIDdEqHdjKFO8Cx7oKteAEqdoKuILv1fAUsP6SOBtyefVaevQYoMc9PbKYFMehe3wMTVgMSjLH2xX2zc5ny@lists.infradead.org
X-Gm-Message-State: APuU4Z/5k6TGtjkBMUuNoXcSAHpfP6d+GysPOoyQ5YsoKjEEJeUAdfNM
	93cGlVKeLPnEYVU9lTGzM9T35igTXq3rIGlcnxlW9d/6moCLtljJFclJ
X-Gm-Gg: AZFdTZeVZqbboAaHGWVBAOnP3K2lwZuhbY5vPf/tsmSdNgH6WeMdu8F0NaDEwC/cHYd
	iJB+Op6LGXmGTLsbPRCauZIFT+Qn8cCUYzbuK3wc7hjxiOixpZU8GGd9y2EFSu31brPK95XtQQZ
	2gppq94LT24Yp8xMSQH8rDVqhYMxqA9H6Yg38DPFD9aHRs9uPMYWDGUoSc6cCQzUZ3COKwHODtj
	RjQjVbMm0JQmlVYbbFVndVOOOHcQO3K8vFxqE1e17z21qVhL2XNGiHbmGFNCYNsz+Plbnen/bm0
	5IWKKVAgqwlTdaVIaBR4iLh1Opw+RM0qqTgYQuvGhCoeoKxRXnW6+J+YKZsa0Mq1X2IBSzMYrPA
	eLSTnC+XiBfjhCRINTgk9+QY5BBAX+4R1oeq1WLM4yYXAyHi6ca1+mLdYUStGuQNQ76WrMBFlV4
	mguhiDbPPtWdwGIF8YPNW8R6G4oEyQbk2ejVBFHzCYPMssr109DyC6ORbRi+szEdFCd07ajsHjG
	pQWSGDa0toXldc8R2ydk1Fkmj+LacFZoqET9xUZWQAVwGD8cMaLC6BlW8An5+N+PUZvr9rwyYpG
	eANQ1RxbE65vGa3rUFfNHwEqr2miFNi+Mri+LwctGg==
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id 5b1f17b1804b1-4bb887c2cb0mr687036085e9.2.1795995779618;
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:42:59 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-hwmon@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] sy7636a: power the panel only during updates
Date: Sun, 29 Nov 2026 23:42:05 +0000
Message-ID: <20261129234207.138115-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_154301_927914_B874D862 
X-CRM114-Status: GOOD (  10.75  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SY7636A hwmon driver keeps VCOM on from probe, so a display driver
can not power the panel only during updates.

Read the temperature only while the rails are on instead, and drop the
MFD option from imx_v6_v7_defconfig.

Both patches depend on 5f828ac25ef9 ("regulator: sy7636a: bind to the
I2C device directly") in regulator for-7.5, so I would like both to go
through the regulator tree.

Tested on a PocketBook Verse (B288).

v6:
- resend v5 and v4 2/2 together, based on regulator for-7.5

v5:
- patch 1 only, rebased on regulator for-7.5
- add Guenter's ack

v4:
- drop the patches applied by Mark and Guenter
- patch 1: keep the hwmon name (Guenter)

Pablo Mazzini (2):
  hwmon: sy7636a: read the temperature only while the rails are on
  ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option

 arch/arm/configs/imx_v6_v7_defconfig |  1 -
 drivers/hwmon/sy7636a-hwmon.c        | 35 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 12 deletions(-)


base-commit: d23ba232a8fefe909aeb9366e3905a95a429ebfc
-- 
2.52.1


