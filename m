Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D59D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 23:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9ZAiC+J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqPXvmQZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YmCrhBqs9LPaVD4GWBmtk2f5CU4A5sGKwmXfvlQdDsM=; b=j9ZAiC+J1BRmW7eBvupvgNnS0L
	wAK3uPf1jfTG5bihCmtP3bRaLGU5zRPX3j84I2IVN+5l8/cROwd92CcA5Bx8yLBBUlcSI00/AraSe
	zu+zTubNBcZgbqyED0gbB8m0CSeL9Bwubmv/oKfdsYxD5Np/cA3mZ4aNHP2kT0Zbbeh7Cx3McOWR/
	pde6DfS9lJb1h5CD6RfTHEmzexlG343Xk9EJKEvTCcGEdVun/NsvY7mQRTxoJXcCm8ZRLNCfJZ5rg
	ZQwO7/l5++eb4DwlLMJm30aYig6Atl/V2xIXmHb37RzksUem5tpZ+og0FhGEMHZ0uzYXxBCy2hUkA
	lECTl4yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfn5m-00000009MDE-0c0a;
	Mon, 21 Dec 2026 23:46:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfn5k-00000009MCs-0Wj3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 23:46:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BC4C6025A;
	Mon, 21 Dec 2026 23:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31AD1F000DC;
	Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896815;
	bh=YmCrhBqs9LPaVD4GWBmtk2f5CU4A5sGKwmXfvlQdDsM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UqPXvmQZbORQsBo1vme9EqX0LWHjOuCAaL+n5G/VvNIdYEJSJwLszyCmB857WQjUG
	 cItYdrugJJ9Hpll/SIHR9oGt1jt1fJQK+6d2vrP8LqxW7WJzVze2D5BaZ2y3/5Ckn5
	 M9Q7RoWdtA1vLp30OMGF4FessYebX+DA4BXMogB/KYk7N2MnMhNI3Gql+Y14309yop
	 BbfQwMdD/vcbYuTLT6U8bis/ARyUETiAQlXiqkNa0uD8fPHb5q2hQWX04As8J+FvrY
	 07Phov2hKrN6eEqDCsYyMtfnU0ubWQKuuNRbs+aPSP7H9A4GzjbhCmWutH0XtqVST5
	 Cs2pAKd0ZAYpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DF13808236;
	Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
Subject: Re: [GIT PULL] arm64 updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayUT-2EEf2NH_cwq@willie-the-truck>
References: <ayUT-2EEf2NH_cwq@willie-the-truck>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <ayUT-2EEf2NH_cwq@willie-the-truck>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git tags/arm64-upstream
X-PR-Tracked-Commit-Id: c2909bf76d28c4182bf5916bc15ff27544c5b3cb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a2d7eff89c2bf622cd6854b3a270cbac9a3064ed
Message-Id: <179789681375.461897.16436294294726974436.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:46:53 +0000
To: Will Deacon <will@kernel.org>
Cc: torvalds@linux-foundation.org, catalin.marinas@arm.com, mark.rutland@arm.com, maz@kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, kernel-team@android.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The pull request you sent on Fri, 18 Dec 2026 11:07:39 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git tags/arm64-upstream

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a2d7eff89c2bf622cd6854b3a270cbac9a3064ed

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

