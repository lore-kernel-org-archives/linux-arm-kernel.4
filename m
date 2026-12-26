Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714A9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 15:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kdrbTiFc;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=m0QpwKyR;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=XmyXLz0N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=; b=kdrbTiFcBxOG7LMLxhGKk8ZFal
	l8IaTNgZJiuqwT8Bv4BZw70M9TFiyk7UHd2748+1q3CzJIEiy5ooYqUUBaM+Huww3gJWTHds0e36j
	9+siInMdu9CqJiIIkaTnLTE5ZA9FQdQIoz9YvaIrN3CvsoQYB9DAZGmAbA2c/lhegvDsGBBCt+OIb
	4wUdigTZEipxrJl602T0zZwu1GLY+3oGJVo/UF8JErspXdAJN/pxdZ01j79queYM4dgyaeoWRuCpS
	NY6QQ5gKHY1qmGRdMBqDEm0FnnN5kaSAc2oJyZCSSPDIeyFVKu4aFCDfD480gtiNlHUaowgmirwOF
	xE2vmwpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7R-0000000HYgR-3Z4k;
	Sat, 26 Dec 2026 15:55:41 +0000
Received: from smtp.forwardemail.net ([149.28.215.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7N-0000000HYf8-2GsG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 15:55:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: Content-Transfer-Encoding: Content-Type: MIME-Version:
 Message-Id: Date: Subject: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-2eefaa527c; t=1798300534;
 bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=;
 b=m0QpwKyRbB8NOAsODYOyiJV5HLMahpa2r4pL22m7mHnTn6eJdHj/oxM5dZBksrNf+Fr9uiIJZ
 P3ceQmAX3oA5OrSkwHyhjzOMmISNmRc5o3G/k5qaRJwVm5417b15LLkeL6TJOgDOOkx/qEgIQUf
 DcpHca0o882iki0EERfXfbE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: Content-Transfer-Encoding: Content-Type: MIME-Version:
 Message-Id: Date: Subject: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1798300534;
 bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=;
 b=XmyXLz0N2M3HYdogf9uuMRNH8MXiEQL/ULo6W8yqQhT7P0g11/8PKYqtoRJ9U5PtOjHYGT2Uc
 DOTFsRLyGY37MzgipBlOybux8gzYISG/d4aaALS6u+5dTsy8n89kxqDkzaHM5K5/VlwdPR+rl9z
 glMcYYqwvJt4kLQDnGFWtZs=
CFBL-Feedback-ID: 6b2fe36e65b735d5819236b6:2e4e5e714b6ca9e5bac77a91f27f73f6
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe36e65b735d5819236b6
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Subject: [PATCH 0/3] ARM: EXYNOS: Fix Exynos4210 suspend and turn off more
 supplies
Date: Sat, 26 Dec 2026 23:55:09 +0800
Message-Id: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf21gMqWW5CqlCzGjziaVDJVC8
 O6C7wCvw7WZOjJ1ND3M7VuRKQ6EeZvqqsEKMkFYxigyBkuROfjPd60l6GPR18wlPYUxEPami/3
 v7/05zwv41e8VXwAAAA==
X-Change-ID: 20261226-i9100-suspend-e3fe7c0d9520
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_075537_740521_75781B26 
X-CRM114-Status: GOOD (  14.72  )
X-Spam-Score: -2.0 (--)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

LineageOS 17.0 on the Galaxy S II (GT-I9100) uses Samsung's 3.0 kernel,
which turns off VDD_ARM and VDD_INT in sleep. When I did the same on 6.18,
the device never woke up. Leaving them on works, but it didn't make sense to
me that the old kernel could do this and the new one can't.

The reason I found is that the L2 cache is not invalidated on resume.
The 3.0 kernel does that. Mainline did too, but it got lost in 2012.
Patch 1 adds it back.

Patch 2 is a separate bug in the same file. After one suspend,
CPU1 resumes from coupled AFTR into a corrupt context.

Patch 3 turns off VDD_ARM, VDD_INT and the GPU supply in sleep on the
Galaxy S II. It needs patch 1, or the device won't wake up.

I tested all three on my device, with a kernel based on the Android Common
Kernel (android17-6.18, 6.18.70). On mainline they are only build-tested.
I have not tested Exynos4412, so it would help if someone can.

I used an AI assistant (Claude Code) to help debug the hang,
to write the patches, and to script some of the tests.

Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Nicholas Lim (3):
      ARM: EXYNOS: Invalidate the L2 cache when resuming from sleep
      ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after suspend
      ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep

 arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
 arch/arm/mach-exynos/common.h                  |  1 +
 arch/arm/mach-exynos/sleep.S                   |  7 +++++++
 arch/arm/mach-exynos/suspend.c                 | 12 ++++++++++--
 4 files changed, 30 insertions(+), 2 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-i9100-suspend-e3fe7c0d9520

Best regards,
-- 
Nicholas Lim <niclimcy@lineageos.org>


