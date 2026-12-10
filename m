Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96F7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QxQDAROi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUa18Uvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a5PRgijYxzt9ojguE19WrCppzuEgy/zY9zDgk9ZJDIg=; b=QxQDAROi8Ltzml
	A6/R8+apDiFSfI7ClDeTFpfbuheMlwrNcgZ22JhIs1GeVKU8pMn5lhZU8kNobumh8XjrFOeekd+Ix
	5q/5z/4E8ftFP7mK9/qTx8e18/rGaYAC2ABQBSjR0QxfNT2bgJAeTJxu6BAoBLa6Bnr3BL2n1MiM+
	3C7ra0wYIRUwL/OjtoeYA+r68uQEjNbZJYYSn4S0zfFbcm3x4osN6uBO9YdbGhOms3WBv+5tYApJc
	J6oUYP8FgepZkxiqmnnCfgpxpS5AbuDZjCBeyHuoCYBw7snuAjca/ICBeiT/aKzZexlIZMgOX1YiS
	GvB02yhzPUhMR2kA8PTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbck2-0000000Erjq-1r3s;
	Thu, 10 Dec 2026 11:55:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbck1-0000000ErjG-0hRG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:55:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B8F562739;
	Thu, 10 Dec 2026 11:55:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB2E1F0092B;
	Thu, 10 Dec 2026 11:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903715;
	bh=a5PRgijYxzt9ojguE19WrCppzuEgy/zY9zDgk9ZJDIg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GUa18UvvjUkm568bDrpQMleR5U9zUm81MsFxwH79CjqjIdbBYTdkasGOHeVzsZSqw
	 LS0La52GRJyrLdIeriV6czlSSDfzj3c/OnRBwAOAIgJFcHjfSp7ErmIFArp7cmaB7M
	 BGA5slEHAfKw/IOu9zXnhT9C/h2kjLGHM0+RvZNNBseYJKt0aEA2CSmO3tv024woK4
	 dvXQ7dqu3yrRsVp9UPxQ1hqJdZZt4S3lGH0oh1xe1otyyAr7ezKZSSWXf1oEtmhqaK
	 Z8IcmmN+wK63RHL6220JNJ+TOpX5BA/7gt/NzfZnDPfHq/FhjkYKidVtSC6CW+KgcZ
	 p+YIEdjAGG4vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C693811966;
	Thu, 10 Dec 2026 11:55:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] net: ethernet: replace GPLv2 license headers with
 SPDX-License-Identifier
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179690371431.3049574.9823131710781017639.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:55:14 +0000
References: <20261206222830.341855-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206222830.341855-1-enelsonmoore@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: pabeni@redhat.com, phucduc.bui@gmail.com, liyouhong@kylinos.cn,
 Frank.Li@nxp.com, andrew@lunn.ch, bigeasy@linutronix.de, kuba@kernel.org,
 rosenp@gmail.com, marex@nabladev.com, bhelgaas@google.com,
 o-takashi@sakamocchi.jp, dakr@kernel.org, u.kleine-koenig@baylibre.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 marcin.s.wojtas@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, vz@mleia.com,
 horms@kernel.org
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
by Paolo Abeni <pabeni@redhat.com>:

On Sun,  6 Dec 2026 14:27:49 -0800 you wrote:
> Many Ethernet-related files in contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file path from the
> header of one file, which is bad form, and fix a small formatting issue.
> 
> These changes were largely scripted.
> 
> [...]

Here is the summary with links:
  - net: ethernet: replace GPLv2 license headers with SPDX-License-Identifier
    https://git.kernel.org/netdev/net-next/c/5985a2e69cba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



