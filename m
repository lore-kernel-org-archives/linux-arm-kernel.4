Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA42606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 23:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E27Kd0gE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB05KCv2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hIUjCZyENhkA+wcqqi3ytfre8NYodgJsLBNdRqFH++k=; b=E27Kd0gEs/+693
	ocg0ZHyZfEGzAPLMzKOb/Bj37bX07m2nEp8dQtnXZR2EjdPUGxR5fkvyRfYMHIQlPKzz9bZQfCqj2
	K/KcWGkXIB2FIos0ushbpJCYojw8uMlyHGE/EoaLXDBah0xPDSm4aiPDOlt0nuX5+fg44FtroiW9K
	4k/C3qftEtKAC4B9Ys3BrQIhBPMR/5e5VK7ZqhTawotJ/KJ0S1XvNRM1VzbD4RoN1Kymdol5smiKq
	dQwkOu4HyEcCysu6UQu8oADDLg9SGyaL0ypHouMxQqGdk1VOk3RdDGKIy1I50XtRet6PJ4DXFFQ3e
	U1ErlaxIeXEDDypm16RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4Bv-00000005S8V-1Xle;
	Sat, 19 Dec 2026 23:50:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4Bt-00000005S8P-12uQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 23:50:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F4D860A05;
	Sat, 19 Dec 2026 23:50:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027571F000D9;
	Sat, 19 Dec 2026 23:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724216;
	bh=hIUjCZyENhkA+wcqqi3ytfre8NYodgJsLBNdRqFH++k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fB05KCv2Ed5hQPdHW43awIDxhuUiHN+otO7UjijkXsyZUTRdFKwzBUbe2kEYKuSGU
	 lW2+0GUK1K6nr9ltY6ZNVOsJU7R7kIuvw4kjmGPHRl0VjsEg4Up/+32OF3IiezH44+
	 4HgqSfZqX3wyE41fgIjLliEh8irRISjepNxY0kfROQQgVtx6rZEHTHch/o1h3l1g53
	 hLqhsWy3SFYiXNTmjUti2q6TIWUP8wj/RpLgz2ihjDo1dP8eNnRiZkqivZAEor62CM
	 24In70UeK+Wq1SW6zElFL22etvPcCnj5GRdWiJ+JHfzrhkMuK2Jg5edzYvZt0MbMZY
	 Q7ji82kzEf/nw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E7839D5FD8;
	Sat, 19 Dec 2026 23:50:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length
 from
 residue in dmaengine path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179772421459.2525140.14341074062215189788.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 23:50:14 +0000
References: <20261214144754.501532-1-srinivas.neeli@amd.com>
In-Reply-To: <20261214144754.501532-1-srinivas.neeli@amd.com>
To: Srinivas Neeli <srinivas.neeli@amd.com>
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 michal.simek@amd.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 20:17:54 +0530 you wrote:
> The dmaengine RX path derived the received frame length from the descriptor
> APP metadata. That only works when the optional AXI4-Stream status/control
> interface is present, because the hardware populates the APP fields solely
> when that interface is enabled. On designs without it the length read back
> is invalid.
> 
> The AXI DMA engine already reports how many bytes it wrote into the buffer
> through the standard dmaengine residue mechanism. Compute the RX frame
> length as the posted buffer length minus result->residue, which is
> independent of the status/control interface.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: xilinx: axienet: Derive RX frame length from residue in dmaengine path
    https://git.kernel.org/netdev/net-next/c/22d9893974cc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



