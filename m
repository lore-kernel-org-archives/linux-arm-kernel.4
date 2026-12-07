Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B88F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZyM97ebC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMuJpeox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=; b=ZyM97ebC2X66AZ19W2v80EwN/j
	YXpuehTXLzklJ2rFtQytm1UTmCM+blCqF9AtCONFumoOpMQVVPsiujW1slPYIp1I4WrKwHfoCEgbr
	eV14ExHvEboZdPpFUpmweJhW0sFAbxc3NnkeYcbzJMK2mZHTPBHWV6NhbFeJ+i/2VrD4AMhlN9w1K
	Ul/e5NbwhJRkA+69bqWGOqv2a7sCOTbHyxKisC645jLExN+pxGRng2D9pKt6BygcUd7gqbd8/92c8
	xUI+gvqqN2KTWP//2z3KQjL4TkM+RCXsRvVITsSEhPtMviwyuucnKvDZmuIHaUTSi4KSdF2GT0jPY
	BVoLkHMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiSu-00000007lzc-3QMM;
	Mon, 07 Dec 2026 23:49:52 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiSs-00000007lyz-1ssC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:49:51 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71ad5f20016so2436798eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 15:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687389; cv=none;
        d=google.com; s=arc-20260327;
        b=R0impfIAi1Pmf+IEXaU0QvjcpyCQ2p0jXtkklPhgw9lMnyfvnJwfg6GOmsJOYMl1lc
         U3KkSKEVBV/9wQ4Ywl3CxEpTAJiuxYxPNnIVkueMQAjDDzx+DZJPeud/2tL6pdy4164l
         Jc1N4CVtB2a9z/aFc9/EP/MVMwCylHqB6kfk3WHr/vbjMBbLpRMZpuXxgjTh5FUzJucF
         ahGMHXNolHye/gQqguuyl0ceroDNV80n2WI5EXqMBZ6PJAlYcKN5Flz3f6RrCpgsPCw+
         FCNB+8pxnM8nCQ7bN8RCkHKGwSVl9xnWKw+BqVCIbeak+5aUgIDSYN2dfa51bFlYXwDE
         tAOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        fh=JSZpggNClprC5AvK/81Pqp3xbamlFfN9i/tofW4I8fU=;
        b=CXNFJe1JD5jsJ7fdnb3ZnsGX4/3iXUZFZOMwD60iqfItVaGzMB0qJNWd2tOMZco0su
         TbG2Aq5PaFCLbK6kKsO9PRqkslUq1TL+YlLQo0CtcpK2qlV5Kx5qOZZ3iudHjflRaOXz
         pMzYAM8tTmOpMHbzWDBnZYpkn4NNPL1sB2x6qg/vT4PPbniLkq3AzIYoxoZaTEZmlxbN
         oirKeE/lN/lOLG/OIUoJHnIhqKdIf6m/Hli20Yv1Yjz7C6GNyuaiBV/ZVjI25ZMTvk1V
         IXB6A351k1cMQE1627Pp5c7AoPErU0xQX/BKO/3e7TxvqwHGw3JKocVGp3KwTYJ2D63f
         LCtA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687389; x=1797292189; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=kMuJpeoxFLVA6kwTO+6Bf84nBzQe/PbloFkpRflCqETOPKLg5om7H4Jr1FnL5dnt3t
         lyaXRAfhYoj5bnTMI4CBCQlLXmLRH1vR7CuVEDx5ntcmCbwMWbtNXwr2CKrkqEqHpY30
         /dCgAKJJYoiVfEBXQ/V8kIW7vmUdz5LjdcOleanaudRewz4k/aKmugBliR9yUxySFP5e
         DNd5vtR/SvO75nzo85/iVV7YOOJk0XpJiHRlrwLMgS99iHgeM2bscuyrA184w8+LSULr
         CFgsQkjVGLFzKlvHtK0FSa+721DLfFw+LpN1dbfT25aORqefB9lLEKSjchwPyUfUEJB9
         dhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687389; x=1797292189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJAC6PsnwfNAn4FVhRZrKE2QxgpRQs0m8P9yUzv59Hk=;
        b=VNYme8FOYlgzCjpPKSy9YC74Awhmw7ttqnTlJ9sh1ZecLa4YmPjXp7Funnpi4aBPmH
         nBOl83PNLW0SFKF3sIWIURa73zSEHoDpSveTIusEMYRab0+y3BXDM56Xs2kqX7NxqCv6
         rNVAXGrRxsOLlqQ38w3/vHlU28XNTMg8cIl1uZLwdZ/sIa2hhn4VClIZ65CSmbpkDN3Z
         /DbcohMMgXUH3Q6Cn7hWp9qbVQwNLHYnwA/rFLBU2bLyMDLM2qK3LlXoDo5rMK1nVCm+
         RYddo4bHBq9YN1eoOJk+JzI0r+fyHXVEz0eGO25yhQvkhkMQhfnb4jW1MhPN57EcK1F7
         YFiQ==
X-Forwarded-Encrypted: i=1; AL+hErGV3WF78gHP3ioIwKcQmya8aOV8z2DiVpmzTC//y9gccvUJNMiD7B8kolcv0ZzraEF/ESGZgELQ6XYZG8atRubb@lists.infradead.org
X-Gm-Message-State: APuU4Z8AOogM6kuV5n2uSjJNjOZhuRfymkM0f+cigJri7aOKq3eTK/Uq
	v3etoH8Mm8ESkLY7dJbsegVv6o8qC4i4KoXnnoM/5Lfs+F1ecVOMKwDp2REbZuIspWwPVmKuHXP
	awLoN3E0AdUzufOQU+VWl3hpjbasWkw==
X-Gm-Gg: AZFdTZdW+4kRbm9fhC6mYnWjP2WCNlwrSO7La54nlhC2OW3kK562afdlGsPcKOR68Sc
	g/0t0Vghk50cqY0mGxTA2y540PPo/GWwEF4dIV6sSczQ33eL15DaTOKYw0vM472R25jzn/AXSz6
	WBirIHZSrKFlV5wFPtmdgBi3Bk/5v4zD5Hg0F8HInmu949UgktEl6lVJaXSvmkGJboaFCjNBfMb
	ERvSsiAaPlXsGDekeNoONHQQ2v6rdGirr+hc0DXdO3bSMCcr5gGc6Z1Kcy3QfHIkWeAtsYMOcAt
	XcesYo5zj9q75gy5P543Et14jvwxWzV8mOvfw7Dvpez0tSVf0H85NO9Ei6DRvNL3SZTAWiaEBTg
	EE+AfpVDMazuI+gOQ9AQLwfbPY1jC4/DaUFY=
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id
 006d021491bc7-71bf2071dd9mr9535099eaf.15.1796687388624; Mon, 07 Dec 2026
 15:49:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:49:48 +0000
X-Gm-Features: Aa3M54qvCkLO5ICIE9SjWQPvYyGdk8UBQbrRnu0_iBvm9SlDHjdyoR7iCDKIgIE
Message-ID: <CAHgqfrWJvhApTHzckpRNXHzJ=6wJjWDK3aGrFRydrfbh8YSXbQ@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS GPU INIT02 results clamp all OPPs to
 600 mV
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154950_488156_8B547240 
X-CRM114-Status: UNSURE (   7.95  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We observed a GPU SVS calibration problem on a Lenovo Magneton
Chromebook (MediaTek MT8186) running TillyOS with Linux 7.3.4.

After correcting a separate thermal-zone naming mismatch in the SVS
driver, the GPU bank's INIT02 results were all 0x20 (600 mV), including
the 850 MHz OPP whose device-tree voltage is 800 mV.

As a downstream workaround, we disable the GPU SVS bank so the GPU
continues to use its original device-tree voltages. All 16 GPU OPP
voltages were unchanged after a clean boot with this workaround.

This is an observation from one device using a locally modified
driver. We have not established the cause of the GPU calibration
behaviour or whether other MT8186 devices are affected.

Tracking issue and supporting notes:
https://github.com/macg4dave/TillyOS/issues/31
https://github.com/macg4dave/TillyOS/issues/31#issuecomment-7469618276

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Is this a known limitation of the MT8186 GPU SVS implementation, or
are there specific calibration registers or diagnostics that would
help investigate it?

Thanks,
Dave
TillyOS

