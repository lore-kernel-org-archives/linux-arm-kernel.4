Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1297606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 02:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+bNMm4y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTKg0Ft7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3tWxmTmzqW8swRD+qARHw/2xWirkAemtmAFqR2yhRg4=; b=D+bNMm4y+CyY+i
	s4ZEJ1UmWKOoN2tr51bdp53NpcTvW/8z2f0LbCrJThH62PgufnYxt7NYLPx88wHyUC3gnQs8pBqs/
	Nzhu9YHcKNXu3CIeQbO9UH8n2+Nownim/o1hjId9yDTDUelJxGExfnddQz8zhnxJyW4M8X/b/EESN
	OD/aBUnlt0TsydbNY+RDtC3HzvIB0qT6vbmUYHh00fHr2Ek7euC40jWqY/eg/OQSAHzH80qFVwf2j
	DlBRUJyuFZuCdbCtMyo3Ua6YrrgeqR78LITJEnF5/S+07uahGOWD7dXUdwwox3X1T4B/NxdfOIeBI
	1flVCw/0upwA2e19bPfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMos-00000003IpI-3DJh;
	Tue, 29 Dec 2026 02:20:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiMor-00000003IpB-2Y9t
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 02:20:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E070B435FC;
	Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13A21F000D9;
	Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510808;
	bh=3tWxmTmzqW8swRD+qARHw/2xWirkAemtmAFqR2yhRg4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cTKg0Ft70I9BOUeONcc0pCmXqkx4LIpy9vyulxdBrl7fdjv21t6G6HzKEncaTeCj5
	 +MvQucXHUy+BybrqPJ7exIcDDNQ2wZnlFrFQIeDrTEE2WUg036n4c9vmtCpPA/uwMk
	 R0q6PT9WdDkX/28KzXOgQfACffIT51EZCq6p+4xhbG7U4i+fyetMkoo0hwL82L+UWv
	 7TyoTIeJWTBDGT5/YUVIzmw7gWP9ppwHK/kudhm3UjgV5/vtcLTZWpwxU9VxsDSvZ0
	 dyxUgusurIs0xDNg0gSrSsA3QtcSea9Vzj1zd0PmuO7yBL6oH5cmjnEk3pfaT9FKf1
	 bYs15Y+CtG4pw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6DE2393106A;
	Tue, 29 Dec 2026 02:20:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/3] net: xilinx: axienet: Fix teardown after
 failed
 MDIO setup and open
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179851080754.2124538.9433615621854240939.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:07 +0000
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
To: Gupta@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Suraj <suraj.gupta2@amd.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, radhey.shyam.pandey@amd.com,
 michal.simek@amd.com, linux@armlinux.org.uk, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 17:57:01 +0530 you wrote:
> This series fixes teardown bugs in the AXI Ethernet driver when MDIO
> setup or ndo_open fails. They came up in the review of the XXV 10G/25G
> support series [1] and are split out of it so that they can go to net
> and stable.
> 
> Patch 1 guards the MDIO teardown in axienet_remove(). A failed
> axienet_mdio_setup() leaves lp->mii_bus NULL while probe carries on, so
> unbinding the device dereferences NULL in mdiobus_unregister().
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
    https://git.kernel.org/netdev/net/c/147e8a2b8845
  - [net,v2,2/3] net: xilinx: axienet: Check device reset result in ndo_open
    https://git.kernel.org/netdev/net/c/2ea8f69f3359
  - [net,v2,3/3] net: xilinx: axienet: Unwind reset state on ndo_open failure
    https://git.kernel.org/netdev/net/c/178135a27fdd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



