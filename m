Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C3B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NklVWMEC;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=QSudNXtx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EF0CtYw0QRLRC68w0x29MqoCdoa4Y11sc5iLR8HwiSE=; b=NklVWMECAfUSKUpLr6DV15809D
	BA19Fva3g+iWsk2wM7P5O5/18QSyUp6NdtTMvVlStyuwpUzzBxCD8tU5pfzhCYojwN7aFhlMuxnW4
	QFIpd6G+b80TG0C5ahbBTGnnx0W+mYoqXK6dfLUhkhwRKkHNZUMNRtSIbYVmyE8nOjvFyhU7AhhU5
	ag7MLgZvTpJPJa3tPLOI05zsAJYGUJfE/eRCwXPtuApa6SVsdQhfte9PRE58ZUiduocsv2Yyrj+yw
	Gp6TcTy4BmxqIgtB6cqwyrs9EIKs4PIwCM8dsFP5pPsiK7AQYWxEVa/5iLcTD6w3OfARPGwAZPSrL
	8bwYY3Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGm9-00000000A13-3TeN;
	Thu, 31 Dec 2026 14:05:05 +0000
Received: from out-145.mta0.migadu.com ([2001:41d0:1004:224b::91])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGm5-000000009zr-1N2i
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:05:04 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=RIt1xgdAiFA6G8TJ0TIusk+Lme5/wovN+MemE81sbTY=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798725895; v=1; x=1799330695;
 b=QSudNXtxI56Q+iK+AS4a9WSQn/+vSrD+hAi/YBZLeRC9re7ui5Mc/UMRA2nJOrDUXqPLNkLd
 GFcsrpAhu96EzEg5X0GwTA+ZhO5PAfpCS1QAEg41qFrDsnRY0cCx5g+PTmaufuC3E+PgQAoud8I
 xbqfJxarwfFrcGM5CS9LF5hA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8e6361a914c18f83;
	Thu, 31 Dec 2026 14:04:55 +0000
X-Mizu-Trace-ID: 8e6361a914c18f83
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 15:04:53 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Nicholas Lim <niclimcy@lineageos.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] ARM: EXYNOS: Fix Exynos4210 suspend and turn off
 more supplies
Message-ID: <20261231140453.GA83897@grimfrac.localdomain>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_060502_886439_CA327230 
X-CRM114-Status: GOOD (  27.55  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ CC: Marek Szyprowski

Hi Nicholas,

This series conflicts with the the series Marek sent some weeks ago:
https://lore.kernel.org/linux-samsung-soc/20261209115304.2507207-1-m.szyprowski@samsung.com/

Please change subjects to use `ARM: exynos:` instead of `ARM: EXYNOS:`
prefix.  See commit 45984f0c70cc ("ARM: samsung: Rename Samsung and
Exynos to lowercase") for rationale.

On Sat, Dec 26, 2026 at 11:55:09PM +0800, Nicholas Lim wrote:
> Hi everyone,
> 
> LineageOS 17.0 on the Galaxy S II (GT-I9100) uses Samsung's 3.0 kernel,
> which turns off VDD_ARM and VDD_INT in sleep. When I did the same on 6.18,
> the device never woke up. Leaving them on works, but it didn't make sense to
> me that the old kernel could do this and the new one can't.
> 
> The reason I found is that the L2 cache is not invalidated on resume.
> The 3.0 kernel does that. Mainline did too, but it got lost in 2012.
> Patch 1 adds it back.
> 
> Patch 2 is a separate bug in the same file. After one suspend,
> CPU1 resumes from coupled AFTR into a corrupt context.
> 
> Patch 3 turns off VDD_ARM, VDD_INT and the GPU supply in sleep on the
> Galaxy S II. It needs patch 1, or the device won't wake up.
> 
> I tested all three on my device, with a kernel based on the Android Common
> Kernel (android17-6.18, 6.18.70). On mainline they are only build-tested.

Please test with a kernel that is at least based on up-to-date
mainline Linux as well. How can you be sure the fix is needed in
mainline if you have only tested Google's 6.18 android kernel?
6.18(.0) was release more than a year ago.

Best regards,
Henrik Grimler

> I have not tested Exynos4412, so it would help if someone can.
> 
> I used an AI assistant (Claude Code) to help debug the hang,
> to write the patches, and to script some of the tests.
> 
> Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
> ---
> Nicholas Lim (3):
>       ARM: EXYNOS: Invalidate the L2 cache when resuming from sleep
>       ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after suspend
>       ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep
> 
>  arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
>  arch/arm/mach-exynos/common.h                  |  1 +
>  arch/arm/mach-exynos/sleep.S                   |  7 +++++++
>  arch/arm/mach-exynos/suspend.c                 | 12 ++++++++++--
>  4 files changed, 30 insertions(+), 2 deletions(-)
> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261226-i9100-suspend-e3fe7c0d9520
> 
> Best regards,
> -- 
> Nicholas Lim <niclimcy@lineageos.org>
> 
> 

