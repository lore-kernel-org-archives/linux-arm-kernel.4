Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4035E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jXmmbfxo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2rvsg/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=; b=jXmmbfxoijbc5s
	mPJUbozmBovV/4vVZahix/UqJX9nVpEHFe2d8R+VWrhxvBO6gYPqX95T2x80PlM0KcR3VoLdXfiNb
	QCPWnPOMOqo8MMRu2UfPwgpFaARmj32K2QcroA18WzaKqJdNnltaH+RTIncBsky6tiK4NVbKtKZq3
	vrD3trYzS5iYs2vmczjwlq5TggdgwNMvkzolo4mx8PrnO/0J2V44fBco2S9eOtInLcNLnIHQAVcS/
	vSQRxjXSD/5AD2usgMR/80ZRshk0K30fncBfdsw4vSuuqW5ZWLCXmBYj4JGCiXMq38tTiVITAxShn
	MZ7d28/VlFUz3dgsk9vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwz-00000002GCD-0SDT;
	Sun, 29 Nov 2026 16:40:29 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwu-00000002GAr-1yXb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:40:28 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so56248585e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970422; x=1796575222; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=o2rvsg/RQzqH2ClgETBV+A8qc2KpOLdqbsWWr8D9RBE320hz+pHnqvtcQerf6msXok
         zaYUX2zRRsCB4ir06vL8UFbm9kWeDdGiuo6JU3i8xiMLz70uBYOrBQS9Q2VWOWuNBCss
         0IErqsVTisbI7PQEC8+wvCqeFiSAKrmWo2Wegqk7d6cnU0Y55gJyS7GXBJNg//iMcaTM
         yjVs7hAdeMiS9lkDBenEmDu6vL9ZUXh8A4n3EALnw9Un6/zFeKB2DiP5K0ECPHVpzCrL
         rfKm3u4ALvbQZS0saEhMNcWG5IctRswcgPwxNqtG4t7nUnSLPVNqH0+CrMXwCkP0+c0e
         2brg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970422; x=1796575222;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=Ik2w3MDYVgicvu4OgBuhYkZQgu1QOyLwOrgqcgmO+wJGipNIYMQSpysdy+QULl5UCq
         rwK0GJKIGteiB4Mi3bQnNyypkubbwN6E26Nk/egff0XvBxyiBmfGexkBIzzxiEB2rjAE
         gP7Bg/34YFsiTyLLTpFeWcTZ0Mn10udgjTCkqu7h0lxWQiV97ftnzkCKOBUR4QUH8kyh
         eMkGfa1vcpLc8TFE+qS58mxF1z1qLYt3Dey58JZr6QzQQPaWkkam1E6HjxMZIAZQkLw7
         UwBmhhKHA9C2a6aQx3eHcnNuSmgNgBtbTJJHBF/rLJYzVGZdPoRNsi7Slmeu3QHTlxEm
         G30Q==
X-Forwarded-Encrypted: i=1; AL+hErG3UyloUo0Iv0LHwCGMTmPta8KnQeKbrLvafbjAiDNrgePrRhwd7KGCX02efxPko6XNQnvguu15OVfogClCoZlv@lists.infradead.org
X-Gm-Message-State: APuU4Z9xxIRAU4mrtNZGmznr7fKhAI9tyyi+k6OgQxMgu0AJ0Vv+a9e/
	w3ZqHI8S4DPHTgBf+D0Mxe9MdKlSfR/06LdMi/U+O9WuqkPzePkDxJM=
X-Gm-Gg: AZFdTZe/CLOMB8SAh0+Y+tUsLR8btcc9jLiWROhNigh1j6WlFhg+jQDLRxrIMEW0Y7z
	PbmbzpELWqvU2/JpYswCR2TU0Jg+lwmfeESi7X5dGTF0Rj5Zgj7WZEebIOwZQSdeSkvhzWWMg5b
	LIGMbVZ0F/iugjIC2Rya5Us10J/F+Kv8qzFYGOsnSVtoCuZyPJr2EQwffVpoD72Y4S/EtnhIAun
	NFS0aesMZ2SyMJYXzhe71U6ItCPzcnL1d3m1j7ykxfjswWGHesk0xNgVIajusYnfy6IJaqFWEZg
	FIoz8Ud/Zdlql1wBA9+ss+TQvK5trFmJhbcmD9RRPBVUV0lMaDqgBFvdsNiGvHHzpHNUKWzJS3b
	lkEfFtuUj50Htb5CPGn5pDKYtocfQLTBR67LZcv+f4+0oumiythvdGErR6m2E6Oex9Vi95rGDnc
	269+BKN7GGOckcyGsjBLzd2mC8FMiZmhiZ8UvFd9lmZWoxdtvGSEp/PoA1VsRvi5qlb4Jhr1MGk
	5ZXUQsNnna29dowpRn6aCazW6Ws0nxu7PX1M2aD0GsN+rTbGypY3m3msaaM1rSg7MbBGSUSsaBD
	teaArnzlBdrlGswd0d8DUxEcm4RB/oniGwfLyJM2ZSu1dZGhv0K8i42KJH2MaJUlFAJPop99D/p
	W9ZleFbF3Ww==
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr610681205e9.22.1795970422394;
        Sun, 29 Nov 2026 08:40:22 -0800 (PST)
Received: from smtpclient.apple ([151.47.227.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm883526845e9.7.2026.11.29.08.40.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 08:40:21 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261129100436.290926-1-gahing@gahingwoo.com>
Date: Sun, 29 Nov 2026 17:40:09 +0100
Cc: Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: 7bit
Message-Id: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_084025_676954_F794F12A 
X-CRM114-Status: GOOD (  15.94  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiaxing,

Thanks, that fills in a lot.

> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
> none of these faults across 16 boots in September (7.3.0-rc3-next). I
> suspect clk_disable_unused gates the VOP clocks before the module gets
> a chance to load, though I haven't verified that yet.

With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
stall timeouts, long before the late initcalls that switch off unused
clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
the command line:

 (nothing added)     no rk_iommu errors
 clk_ignore_unused   no rk_iommu errors
 pd_ignore_unused    two stall timeouts and a page fault at 13 s

In all three the module binds the VOP about 0.5 s after the late
initcalls, and the bind itself is clean. So with a module it looks like
the power domain being switched off, not the clocks, is what stops the
firmware window. One boot each, and all three had
drm_client_lib.active= set; a built-in kernel with that option still
shows the timeouts at bind.

I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
plus the page fault line on plain mainline. On mainline the same pair
comes back once about 13 s into the boot, which may be your "on every
DRM enable".

Quiescing at ExitBootServices sounds like the practical fix for now,
and it is probably worth raising with the firmware project for this
board too. The identity mapping would be nicer, since it keeps the
picture, but that is the get_resv_regions work in rockchip-iommu, and I
would rather hear from Robin or Joerg whether they want it done that
way.

Francesco

