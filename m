Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761DE606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1BZ87fT3;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XyQUIQ6i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=; b=1BZ87fT3vFzUVm
	Cns+7sb3eGS6NW5NsB7KYYh0kRSt6Xs+KUaqBGcJNeR1VDzEQgwWL5mNI+2NqC/NzdZVhnD4ukdrj
	uE4a+g6i2M5Yj5uJ1fx94DOwYHUbFUGJQ916Rqr847nwETsWIyXZpeYODBFPgQ6a/gOVXNs1DYBek
	Ry74Vo00RDYtOqJ1+8LMwe0C2F9AfcnpSNb7wLiYh9bGpE9pT7CnNkDOdgF5Hz6TLlIqVQ3ofcUax
	bCByX4ebK3pl/6025xLX0JuIOVS2udQ+mJui8KVGCsLEupBk0lc9o06VtpV0rqpcxrddz6vDOn4Ps
	mibbdRIalPtVXRAc4ZCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadH3-00000006rCd-1wmx;
	Mon, 07 Dec 2026 18:17:17 +0000
Received: from mail-pf1-x461.google.com ([2607:f8b0:4864:20::461])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadH0-00000006rBb-3TOY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:17:16 +0000
Received: by mail-pf1-x461.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso61398b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667434; x=1797272234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=Z3hgAV0Z/Ckscxzb9h/BYIf6DfjdOIEcD47n4QfvQpzCOzKqIde+AWZnqLZGkFiyf1
         pk1Ol5mbbkVgD1jB1LTYjunEgcFg3a00RdAX28SPrAFbVDbwmeaXZAmhhu3cJQUxeqdQ
         4Q5Uv4uLM1oAPkZIDx2BxirBBa9PM5sBra0zp1zl1m93NI857AdrxrVH/GWgpuZZrBU1
         q1UrZNqun2M/qYodQ0fW415jrCqsttBmKZph1bX+vtTvnBcbUgpwbnxX+pI8HW8jwuIO
         cZJDL7R7eTJck77k2nsgWewCNOUzWM5wt+NLhn75XxPVboTWsLpxSLVakVLXpDMF1+lz
         Nwnw==
X-Forwarded-Encrypted: i=1; AL+hErFKQHP1bH5I4yKkQE37vqo5WWPMn0Rsb6I1JNppObfpENCFtW4HOGoan3fnYtjACM8B04RgkCi7Uy+uFX5Nau9V@lists.infradead.org
X-Gm-Message-State: AB4q+uHO3M17F7ZzgcoUiRau/VODUdcqCrdyiJtLD/C5srjFqyCZkNqT
	+pgowN8vW+A/crzlk4OAQ99lssRNzqS2JWRpAaIUYnOYuuFrEB/QN016/CcxGokwzfIJi95LYT8
	2argrxW6xLwbqVzECtmLbWhVSaUl+QtLRp8ZcTCgDiOhAjOQmrDoD4W06z99eskNE2J85fSU2c4
	BLqF3dqoxBQaZMPWzkLVcEkPtv3DtHqA1ieA9Vot+a9cCiJMd/v4zKJUa/QSht8kVgxOTWpfFjA
	HgQaCeOZ05JW3iLL+qz7CeYVJ2HMy8ieMI=
X-Gm-Gg: AZFdTZeVkAovlQ2/ccBTmZmRNkadHRuL2er/Tbjc9F+kjiF40hWiKUzbwUcKqQJNflx
	HtOD1dakT55NaLF/DT507dKBmA7tdi149/bjIpUTkKVvo9zwVOLfw5cS7W7h9tFtGPE7DTfX9Ln
	JH2CP1NTTcXz2WuD4ROXOqcqxXu6zu4MF3I1qp7CdpXZ0tb9ES4zdZvC5/p+A+zwXtcQOqjGDek
	J+Ivg2QzZrmcOJDF5saFnnLUoIRZoyMrXdqFc7nwIrfSXrwmKeO1hOzcbV/QI9/kpVDhWpOl6FV
	wTkGxkqD30f5eSjLcZe1uxf5CW4PI0tjNqWmICinSB+venZyMA4TX7xTsErn0EUW5PvKvL9ESD4
	cY9dhyQ80LfLt9UQFeZH0aMpbWvcrrhQw0V0aOukf4JeSB/DZ4gN6MfQYsMIWYz4KXn0dhDlLxi
	UaaEpN45/fwPQgkIhe1hu8PvLm8vF8yEudoz95yhjL
X-Received: by 2002:a17:90b:1d04:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b84bd8c312mr168306a91.39.1796667433724;
        Mon, 07 Dec 2026 10:17:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e396106sm8127a91.1.2026.12.07.10.17.12
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so86584a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667431; x=1797272231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lmbTzzAg5ZCKznL8AY/yFQoK8adTQL3sLuhCVJA2fzk=;
        b=XyQUIQ6in2JPvXpLuVRUcoTdbtiguEU1GSBLXusQe0UZIGxDGo3ldFCoeLoF/uFU07
         FXvcoiSLhoHdkPVn/XnBARV+PqDShGaIaKiBxM8olfHMwhOotGt2w+E+yTrpekVXC/Q0
         KSOYj7oNPHM+meLtbxgR+JKINe5pDEL/1piys=
X-Forwarded-Encrypted: i=1; AL+hErGMiLHp8WRJ7xASbgOrE6nQB3UhiP5s1yQRqIcCVsu/INoB4zxEEH5nojDSBbcgYQq5qOTM+2iz0Q4O8AzZcBFw@lists.infradead.org
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186504a91.7.1796667431567;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b84bd0d612mr186481a91.7.1796667431096;
        Mon, 07 Dec 2026 10:17:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm350139a91.15.2026.12.07.10.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:10 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
Date: Mon,  7 Dec 2026 10:17:08 -0800
Message-ID: <20261207181708.768789-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101714_869841_0474CC72 
X-CRM114-Status: GOOD (  15.18  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:07 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> to bcm2835-common.dtsi") moved them together with the DMA controller.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> then added the BCM2711 DMA controller without any of its users, so on
> BCM2711 spi0 falls back to PIO and logs an error:
> 
>   spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration found - not using dma mode
> 
> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> can address. Add the same dmas as on BCM2835/6/7.
> 
> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

