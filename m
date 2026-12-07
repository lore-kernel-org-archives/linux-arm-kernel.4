Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CE3606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gI798LEZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=nTa4EF8w;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mnu8sURE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=; b=gI798LEZqvLD8ApWuTnDDGQNqx
	LyilhflRZdJZga+tnsvsDlLmHbzSG/DH3RT7jib4/4F8i5I8qPHTSEBuQ2flNArb+9Hq/1sLxkijx
	4TvixM6KFuJc7RiKrzf0N5Tb6ccRmbVEETvAbIzeRsda3unnTSM+cKYMCSX+DLZa4DAHZrcCPAEH9
	nqG/NzGnBoG2xDFFzI6p23Ft523lE5j1tBmJIWRYjl8ZDPO8BagavT3DAAHowFmDxdgFvpJOarO7W
	jmxQqc4ilyholJaZl2dLFifHGaMkEzbDdRFomGV3V8eRLAs0gxXtwrUC+mfPvgW6egVlm8aTNOyRQ
	LDKXzKgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5T-00000007BPN-0SiC;
	Mon, 07 Dec 2026 20:13:27 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5K-00000007BLy-1O74
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 20:13:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=; b=nTa4EF8wB59Elftf6p+UW4rSD2
	AlDIzzz4L4tLa/v2j23sg4Y3rbrcf5ff1r4++Eg3orqKinxVaTFm8Oi/dYpWBVIxd8NkD4gdvZVUP
	JUecIUm4PgL07FC/wkQZYzoK9I0p7NO2a/Gf/D6WPCXgSi4A2BRLuphTufL3f0La1OihedI9luTbx
	Ojez5mhrQ0SVgYwFPpWoFluVkM0knQ3FYwayPgyNV7/eCnhYEw55orxWTBWkxbijhTbmJAwZTLRHV
	r/d8ioOWRW2FCYHuQFHZEODaUC8hfsI9LR6i+wQo+K99oCvt/eG3h/rcIZqAvh/mdpxwF8xi3dSOf
	IxprYhwQ==;
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5G-00000009qMG-42oH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:13:17 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f020d0169eso18512085ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674391; x=1797279191; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=mnu8sURE9B0iVzyB+y4XDv0ODNFH/zl7LZyzsO2vF5FIGvJO5irKFzWVUfb2CaxNii
         7lY7Oc/cZjrtqkCW0qdgp1c401sC1V7LUMFzq49HYoiCc8t/H5YoNoMyaigkhiGZHaXt
         L0RtvPttd1EMH0jJ6pY9CYh38O7qfWESMC5zgOZJc3ZbAKeL81ZZCLFne0AN/atcWYdG
         PGr0/jumKT88q8FKmE3hImsTnlnSuB6PNwQTq+u990UAP509I6kcnHBZ9u5KdFoNSDcO
         sMY9/f9VuRha/KQdZ94Z8xuSx+Y5CfJS+7PdqHL0/fZhJNKORyCktmytEiWIIdEKSF1d
         p9tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674391; x=1797279191;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=G7zcEuL5f5pXtV/Mr+gK78fbeMIlBViD69hK+/G+k51qKUQ3L9bHQ5Vt9qYJ84t/mF
         rzXnhSdwTHciTnmoa6nXQL1BOWJ5zMefRMwUsa1kFYoKFOx9XjLvvwLUideue/xjhKso
         NjDd9UpWEUHky7jzjt9PRsuSu4x051UQJO4Nh+hA14iHcBBwP1yJHTfRj+cF0Q6p5FaJ
         NyEStnvkfFyo4gCxlm5SbPTi2YzkwRwNf/5fNGKj1O8bTBB5iUNRWX2eqYLDzJhjq694
         ZkxOUz5ahXhHoR2BL2IRH4VuyMvEqOtA5xE6CveQmCCIn6LukMwY24y39PqTrxFTNsQz
         mxzQ==
X-Forwarded-Encrypted: i=1; AL+hErFi7RKiVdpyTHPNYbd0eiDvgOQXs0+scLrEQteEfLBPiult9lX94WfJMeqk+TFtIFTm4AkS5r2JmiBP1NG2vMkd@lists.infradead.org
X-Gm-Message-State: AB4q+uHHv7/MAgBaqmKTCK7EJAOsA4CULP3eKv7d9PZdVVKWzAdOHYSL
	Lh5CYeivmmPn5Ll6JsHyVk8mbK/ngLwPB0q1A4GWBTXmJ2p3JP8fqUkKP2siRQPYCwY=
X-Gm-Gg: AZFdTZfPZ3F/lMbvmMEu4dwN5EMaJfvgFMPIMEbjnxaWd7Ir7xOvEvPIQj5mcgWWeWs
	0RPZ0RNREMkkhcNp1qhIE5BwTHdc+EY+ZN1eDXDYrvB/BjsgPhY3nBVeB511Gi0c8Ggoacg94Ar
	HJykpr/JOW/MMJzvMUCpfCEk29CKathRqO653UF+3cdp2S1OGrKvZfdRUTwEOC8hhJDI/92jv3A
	oP6/Yk0HlWCvt3uaShu/fkDi0LsXKoYNMD3w1/Mi0qjjqynTvvYO0NMYaUi8JsPYQZEYvQVJ7H4
	kgopKuGdr8kgbC+jQRM2dHfqzL1qZaK4UaD37h/t9kzb1YJG5DIA/qlo/jW3K/bdaEDZq51KWsO
	yfNMMgA80/q3Z7pcxShDo1MxhAbx7UNCCoGU8CUHV6QK2vPtiEPUewivrBxBL3yw6PXlsidceOb
	0eAzL0A259BC+v/p1090+Lj6ECUqlNOk2LnYtxYqO0GRiIWQEXk0cJIc/opMjXIAjGAnTm6ktC6
	nNw+ew19rctg4oPF+cDA3+AzWHifRvhK8zbiY3wQJD1xWn1P+DUFnLEkrrhjiJdSZn3GziCDEHR
	M5KG0E0u7ccjTk7+Lvv7LcsLwQ==
X-Received: by 2002:a17:903:11c8:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f1b9d1509bmr113953705ad.0.1796674390681;
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b78fab9fsm55375985ad.15.2026.12.07.12.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: soc: omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:09 -0800
Message-ID: <7h1p7sonmy.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201315_028129_96923ED8 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/soc-signed

for you to fetch changes up to 7b5fc58bf4305c7d01cfcf559deeba07614f2696:

  ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2) (2026-12-04 10:37:50 -0800)

----------------------------------------------------------------
ARM: omap: soc updates for v7.5
- fix reference leaks
- suspend/resume fixes
- misc fixes and cleanups

----------------------------------------------------------------
Andreas Kemnade (4):
      ARM: omap: cpuidle34xx: balance cpu_pm_enter/exit()
      ARM: omap: cpuidle34xx: Constify state info
      ARM: omap: omap_hwmod: do not WARN() on missing nodes for hwmods
      ARM: OMAP2+: fix omap_device with noirq_suspend

Ettore Chimenti (1):
      ARM: OMAP2+: ti81xx: use non-scalable voltage domains

Haoxiang Li (1):
      ARM: OMAP2+: Fix a reference leak bug in omap_hwmod_fix_mpu_rt_idx()

Kevin Hilman (TI) (1):
      ARM: OMAP2+: pm34xx: add NEON wakeup dependency before clockdomain idle

Pengpeng Hou (1):
      ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)

Thomas Fourier (1):
      ARM: omap1: Fix request_irq() leak

Yuho Choi (1):
      ARM: OMAP2+: Fix CPCAP node reference leaks

 arch/arm/mach-omap1/omap-dma.c                | 17 +++--------------
 arch/arm/mach-omap2/cpuidle34xx.c             | 11 +++++------
 arch/arm/mach-omap2/display.c                 |  2 +-
 arch/arm/mach-omap2/omap_device.c             |  2 +-
 arch/arm/mach-omap2/omap_hwmod.c              |  7 +++++--
 arch/arm/mach-omap2/omap_twl.c                | 10 ++++++++--
 arch/arm/mach-omap2/pm34xx.c                  | 20 ++++++++++++++------
 arch/arm/mach-omap2/pmic-cpcap.c              | 11 +++++++++--
 arch/arm/mach-omap2/voltagedomains3xxx_data.c |  2 +-
 9 files changed, 47 insertions(+), 35 deletions(-)

