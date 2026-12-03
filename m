Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F142E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FFKQp+q+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNeXubAV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QTfNW6PVuM1n9dVFgUH2FMIbbFnEoTyRoR6vHVRoB4c=; b=FFKQp+q+oy7zIR
	A8KBUpbMalW5UT87f7shItfxm/FMNb5H/PxJuhoYf+4VnTA/E9c6rAgFLEvg//BTMq8IdAcqHbS5b
	BvGZnsrtfFB6D/jmIm7qXW2lHNaT9rP8oKzvgSStN0GTo3ukNJm1UHsFUZehMkMUpeEOflyM1PrBe
	p67IAhX4E+J26Y+4YisaJaTntjeRhJpx8HUxhIRy2avygcw6M73JsQaBUM1iOVCrXUR0d+zGFofZu
	zsjbBKy2O4S43y6jf6di0bjZqllWaCBJpG/QXY6PLMDJmGOCynPGgzXHvl7cv0Dx/8p6lYZD65+7A
	sYAVsW8MGk1EqDF27z8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5KC-0000000ER9F-3rYL;
	Thu, 03 Dec 2026 11:50:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5KB-0000000ER8x-2qtp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:50:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C782C6020D;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE231F000C1;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298606;
	bh=QTfNW6PVuM1n9dVFgUH2FMIbbFnEoTyRoR6vHVRoB4c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iNeXubAVrf+5Uwm4ADZAj9ew4jwrKdhE+24DQD2glFLJBI3YQpbBq0YYuSuoM4ewz
	 qXah4mdgeoVZQv52SKyxApD9NvWO1HqeCZeyzbM2HResA+oWBWDIvUYOnJiKLSd/a/
	 FIG+wkIs7isK42WlNY2sE9nh+MgE3TvuvEBB+pyHCuNzMqJMUg8ROHUxdYAqdFAH4M
	 n6AlrnWlXxmh5+Eap/oR2nVMXlMDzKPzReKTGf0x2kp/Zpo4khuaHBddcDrMC6MMQs
	 Py6Vcb5jZEB5Sapv5maIO5JCQ1tFrqrBBd0/gMibSDOUgXkvGy78WMNBXF9+W9udPd
	 uQZItz0cRX3Qw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7186238068C0;
	Thu,  3 Dec 2026 11:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: stmmac: Advertise TX checksum offload only
 when
 supported
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179629860525.2558949.16644116840572287577.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 11:50:05 +0000
References: <20261124132802.2003605-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261124132802.2003605-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Lad@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Prabhakar <prabhakar.csengg@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, vinschen@redhat.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
 prabhakar.csengg+renesas@gmail.com, biju.das.jz@bp.renesas.com,
 fabrizio.castro.jz@renesas.com, prabhakar.mahadev-lad.rj@bp.renesas.com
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 13:28:02 +0000 you wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> stmmac unconditionally adds IPv4 and IPv6 TX checksum offload to
> hw_features and copies the resulting features to vlan_features. When
> tx_coe is false, for example in threshold DMA mode on hardware with a
> capability register, stmmac_fix_features() removes the flags from the
> active features at registration, but vlan_features retains them.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: stmmac: Advertise TX checksum offload only when supported
    https://git.kernel.org/netdev/net/c/1c7d06746474

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



