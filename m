Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7E4606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 02:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tqm20tfg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8N/tABz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cYSk00tOgYgQTfC2f2zCc/iM9um/rNHNAa56qcUfmy8=; b=Tqm20tfgpgZFpy
	otW4qN+2ZPVfCCl2ONfnHtx8PSk0g7oCx0aEniTdzkuOH4K/G9wmotOt8O83Ik4UlMcvUGm2JHaux
	HPgZ6vSw09ChIbY1Q8A8UuaJWrG2UfMtIr1ye9VFS144f+PMZ6DmgFLqcBB0DXQ7hdnSyIiMeikg1
	q6Hg5SmcdKEFj1zJUzn6jYtTalaCJsq4Y3te5ClwlT4w75jZY8aOFByhDxZSWofzmCEj0uVLisp7E
	PYcY8AJXWsbS24t3s6Phok+ZhFk3ipY5b+RXWmWS2K8LYDiNho66paXRlcI0o1DUBTRq9v5RZNrVU
	CbH8KGi9WCUfKz8/5hrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZLo-00000003tCB-3S03;
	Sun, 13 Dec 2026 02:30:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZLn-00000003tBk-0fw6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 02:30:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87CEA4488A;
	Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688391F01562;
	Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129010;
	bh=cYSk00tOgYgQTfC2f2zCc/iM9um/rNHNAa56qcUfmy8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y8N/tABzSTYE7rX1RzQ7X4xyB7VMK1eZ+ogAQUJ1f12dTL6Y08ul2YsIlOGxR8q37
	 7Cnb/6gJpEsCt52ZyBvp25Rqy5dk5Qu0PHChec9+sYGCmcIfZEmP1uEUbgD+lJT7xz
	 jJKAq6eBGJqjVtzByzy/F8ShNDN5fTXZ76H2Ozka8bUFH5lm14xqlURBzxIoTXa+wM
	 MgkHClhBCb3eppJv6uSQ4IL0pXZ5LD8YPcKSFu2uYx1s5Iw2ept5/x4stEGsoXd5kz
	 bcTqGWuUe5cwN1DxEYWXN5NOcuitCQWxZP4T2agmOVdKNHNQVx+6tVxlNqRNLZLeuz
	 9njkJgL319Y8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C093808236;
	Sun, 13 Dec 2026 02:30:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179712900914.1592911.2220139850601437810.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:09 +0000
References: <20261207080058.1529334-1-zxyan0222@gmail.com>
In-Reply-To: <20261207080058.1529334-1-zxyan0222@gmail.com>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 16:00:58 +0800 you wrote:
> DWC_xgmac protects the safety-relevant control registers with parity:
> parity is generated for each write to the protected CSRs and validated
> on application reads and on a periodic safety read.  A mismatch is
> reported through the CPI bit of MAC_DPP_FSM_Interrupt_Status, which
> the driver already logs when it handles MAC safety interrupts.
> 
> The feature is selected by DWCXG_ASP_ALL, so it is present in every
> ASP configuration that reaches this point (0x1/0x2/0x3); the EASP-only
> configuration (ASP 0x4) has already returned above.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stmmac: enable the XGMAC CSR parity checker
    https://git.kernel.org/netdev/net-next/c/e944fe7062b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



