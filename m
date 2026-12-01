Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C4D606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXYRvN+K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoCmFlVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=93kgkvF0TgGgwrqT53fw5ErVtX35FvtX6b81QMxXWiU=; b=OXYRvN+KKbjPOW
	SU/6H1TGceARbjIejW1yHu7z0R5GmyZ4nLcvf+JUZBMYRUrsYe9u4NMQ/rzOdNBGREzuDAaXZ2xjO
	ho2w+3h0Tay+rEuw+1/mKQb8TUu7PDkef1nWKzB+dbUj+oJbYV/FUJ7nJoho3bfplhS8sUF/8tGEj
	8ja4GNcqHFF+AFsBg58et8ipvPC/lYOwK/xTb2DsjYCWYKjYteBnUQCGu6enY7V8tI8wWK1ZNqBL/
	PMrRCfupDX23cSWGdmUJlmwvN15l3y+/ZosGSy58tyBAENoWew53ULwi17WUC0lbK2TVe+xQroH3z
	7fywm9I9Fee17JhRcBww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMuM-00000007l7W-1JpD;
	Tue, 01 Dec 2026 12:24:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMuL-00000007l76-1s1A
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:24:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C20FF41FD8;
	Tue,  1 Dec 2026 12:24:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD3E1F00A02;
	Tue,  1 Dec 2026 12:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127868;
	bh=93kgkvF0TgGgwrqT53fw5ErVtX35FvtX6b81QMxXWiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IoCmFlVlDk11hH4anCCN9Geo0hLomYgN7AGGzUt9AzBCnhfJSYgkeEZmW2fOp1ErG
	 qYPhsXzJPzkKpVAohcSf9b4RtfoHql2OmJoUG3UcXY87Niw2v86RVZrBAOCTIcYIh2
	 2JNhrT0LcMDVXvjIeXGJxYUcYVIPJnhhy4SmSgwnjvfcgP396WITxrH/N0UOFqbEhS
	 qHWW2nkHyfheWDMzYCb3IFmf673JGtv7hQQed88JbjiNUi9HtE7RrCp08wtRa85ZAk
	 SYcj7nS35v8g6PsteG35OnKhBhyVwq6tczwW8aV2fFI/ki5/iHEjVOWPCuHN8URda7
	 dYQJ9h4iHA/Kg==
From: Will Deacon <will@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clocksource/drivers/arm_arch_timer: Make the read_sched_clock_is_arch_counter() stub inline
Date: Tue,  1 Dec 2026 12:24:20 +0000
Message-ID: <179612660184.2133296.4585279591883425707.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130012925.921019-1-sashal@kernel.org>
References: <20261130012925.921019-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 20:29:25 -0500, Sasha Levin wrote:
> The !CONFIG_ARM_ARCH_TIMER stub of read_sched_clock_is_arch_counter() is
> a plain static function in a header. A file that includes
> <clocksource/arm_arch_timer.h> without the arch timer enabled and does
> not call it gets an unused function, which breaks x86_64 allmodconfig
> (COMPILE_TEST builds of rpmh-rsc.c and qcom_stats.c with CONFIG_WERROR):
> 
>   In file included from drivers/soc/qcom/rpmh-rsc.c:30:
>   include/clocksource/arm_arch_timer.h:113:13: error: 'read_sched_clock_is_arch_counter' defined but not used [-Werror=unused-function]
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] clocksource/drivers/arm_arch_timer: Make the read_sched_clock_is_arch_counter() stub inline
      https://git.kernel.org/arm64/c/f7d880a40325

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

