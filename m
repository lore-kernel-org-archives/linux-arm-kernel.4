Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10309606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mmnIKyvr;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ca5T/3Pb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=; b=mmnIKyvrODLN1D
	0onJRB9t4scfPXXXz3EV4Bh3gPIV7Uz4TkQXUdqOLVb8nHsjlSlir4yjo67Svvv3L2/EiMPLC4bDR
	OFjU59G7y6EAeF/RCTK1/F1DRkrdcs0M+xzRHlYOadxSan9ktsesVznWetDCH02+4MxYvTi0Zf8lS
	3tDdOJhL6EF1oZtLnpv5AiS0nfPAJwVJoLySRm/v4S60UI5RQqAO+JJbyyijinZ/EF6x4TKar5c9q
	pQpqO1wJD1KQv+W+FpZTE/7FonmRELa82R3Af1SFcdB9loDzs2++ZOK1EnVlXlTvSg+XcA0FsgIoH
	9hzqftUrGHxGv2e4jxKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuMr-0000000D3zs-00eH;
	Thu, 03 Dec 2026 00:08:09 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuMn-0000000D3yW-0Bln
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:08:07 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso6110772a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256484; x=1796861284; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=Ca5T/3PbEDklOcEreLNuMgtHDMbT3WAASy5Dpn6j5F8C/nRD3nAyipTF8Hm87JKlqL
         MLjwKnNCsk1VpluZNNNsE6qJ5tkpahzSrPMHS1c8byfBjnShYwbC446EhxFKJ4pg3JgA
         fmkv3XmluOhy56HJyk/qMTgOA1JfoS9GArgF+6cVWRW3F5MzuTmTY02TmitHi6nHhrS7
         TWhr38Gcn8UZj65Fs5nax0ksSlO5SRYTovTPJ6djO19GuZDP8YY0Z4alqvVgbIpOBey9
         ymd/N+EFGmVlqOESobnkAI5hddnXy68BrLFswAuMx6WHcXE+InEeJOoqMvurF1yfm9dT
         HXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256484; x=1796861284;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=eGqP/Uh8b0+BgYF1EP1V+jdxwmiVYCNPnEOCuR09DuMFksQciMpJs/FOawY/RTqLeu
         Bvetapb0GwpMZZyjgrReugKZWUhfkhmg7ufpu9KSqTsyZZvMsYbIPtzaBfcrI8JWUVDi
         xytVFZWe6OzUswmiwbj3pJYaUWaugV2eG87XLs8ylDBWNqqi9CvJEamQv2txXTMIgXDM
         jgfo/aBThr3ypXK9dj6Co9nY3g9pvQrQF8hr5rc1wZzsx7ZelqQP5PMWBtzeVGB/aQ9T
         GJS9yGhDHf/gkcarsZqIEug1ts1rBxqVmldjYFErVzkfeTqJk/+KvSY0bbOYLEpEnXEq
         COEQ==
X-Forwarded-Encrypted: i=1; AL+hErGsk7bFgfIUWp4ZDLOMeYoXJQ9JB/YgndVlPU7533zjys7V4Ck681iRd5YVl4vE2igm/eU0GSmMu/0M8+Dx6+xC@lists.infradead.org
X-Gm-Message-State: APuU4Z8pP6PVKOFaFCAH/nff41kfeTal8iOCZcB2AgkogDDgilJlKDsR
	sUVfzH7bSzdrGzvjP2MwQ9JcNQ2m+GSqgfXTFxo9nDwx1E2dTzLYphAizsqzIx7Im3M=
X-Gm-Gg: AZFdTZcNGDqnPWE+23vCHGtdLUt2Ub61FCmS+cg8OLjgueunUZuhyRMkE/+vFJj023H
	Wy95UBwAID95JZm2od6yiOkkhpWlA6kKXI89zWDdT1OJcN+eIrMaSKU4Zr26g2MwbUAqnIROycI
	mmf23GhR9Oa+wAIVqUmJDFXlebQUhgXVS/Z6sS0uCGVQmDQN6oYiFEtrh7MSJkfgOkib8hGNgDv
	UPaR6EZ1paJdgo5Vbz5JXv32Uod0V7XAXk6fssiBVPHxDW5E9wTISy6Pj5zoCIAFu7ZT7/Wu5/v
	npwcGu7bJvAwY97w/wI7MjVu8v0/WyI1AuQ1ma+uoyQtyH8yaFLk0OnFY9ajBsBAsNgCcLaxuSd
	ouoRJB1M5/9VIGTcQ7KKE4D25AJfoKjzvdOPRWvmVbDI1R18msHJkZf/diuJYlpTSuCq26u1pVK
	/umXgFJn9c9Yp+cuQ5dcBWXQMJdUOcmg/Txd7PAJj3Tyc+QzaAu8Ebh8DahoHzyYotlKxlGFoSN
	0tJY3kFu3k9Z6EynoqjSyAcFIE7ZhYCwk097HcJd84RNOKYMYAlGKQg3bpU6ndmhqjlvyC7fxhl
	tdTTfx/SijpbffeLWJqZ8uqV+Q==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b41c8ff71dmr60337486a91.34.1796256483985;
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784e74esm1406921a91.6.2026.12.02.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Pavel Machek <pavel@ucw.cz>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124151012.333306-2-oss.patchbox@gmail.com>
References: <20261124151012.333306-2-oss.patchbox@gmail.com>
Subject: Re: [PATCH] ARM: OMAP2+: Fix CPCAP node reference leaks
Message-Id: <179625648309.815688.504241279146903775.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_160805_087064_AECC4ADC 
X-CRM114-Status: UNSURE (   9.88  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 15:10:06 +0000, Yuho Choi wrote:
> omap4_cpcap_init(), cpcap_late_init() and omap4_twl_init() call
> of_find_compatible_node() to check whether the device tree has a
> "motorola,cpcap" node. of_find_compatible_node() returns the node with
> its reference count raised, but the callers only test the returned
> pointer and never drop that reference.
> 
> Put the node right after the check.
> 
> [...]

Applied, thanks!

[1/1] ARM: OMAP2+: Fix CPCAP node reference leaks
      commit: 2e258945598d64477824ab81f510fb7e856da5fd

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>


