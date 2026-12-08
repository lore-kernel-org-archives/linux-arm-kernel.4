Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DA4606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AOBOpf4l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4udapGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ghQBOffrBFHVlQ9bGBDKu/+J7L9fIr8E0NMR9v+uz1w=; b=AOBOpf4l/amKvK
	SVq/OxrIiI5l+S4lwLyVQD7X3nUtTEFWQ8UKKTyOx1dlNa5fbFhaFrp3ltv9mMsqFbXPGTSVqHXM9
	EvzVrSGuevXjSspMju5UiaKUyfTOilWnPxp8VYXzRV/bYJKyM+Vy3t8nu6lpqEYLFFrze6Iggq3SY
	8e3mNXbghkDDLvFzfIdIWX0BUPhvTKmNtpF07gQmoBOjF/alb0K+pcUqOPv4iBcPrSPapl7g8jOny
	6t9CfI1HoABJit1P46lSgybDKrQivUCHvwAD7Z1n+rb7UTzCS8n/botNJv2mSRVe8OJxHk6PaebQH
	Gz+RQCSZDbNggKsNNU4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawCs-00000009Eda-07jc;
	Tue, 08 Dec 2026 14:30:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawCn-00000009Ecn-3AvQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:30:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3961F621B2;
	Tue,  8 Dec 2026 14:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD73F1F00936;
	Tue,  8 Dec 2026 14:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740206;
	bh=ghQBOffrBFHVlQ9bGBDKu/+J7L9fIr8E0NMR9v+uz1w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j4udapGNzjjwpaXej+eDTgu+d89qYAUsTJkhxerFAGZppKLwvnVMVMbJzU5r9XYiM
	 oye4y2ev4fBoiOwZdu3u1VhKElIH1QZcqlgjrV+caobRIEbExqeF3p0W8RU1hxd01u
	 zlij5eU4cjZo9185cO/XXAvf4hsmO+BM/qIIvaGY7a7/R8ohjTulWdZD1qWaXDW8Jm
	 1PGCJelxUxUMW6NmfQazjVIf4Sb2xlEWpzRdpGdgrht5xofwa0+MLVmpicj1X2os9t
	 aLI9051qht/w5qytLrbRT02vDR1YvOcmz6IUlUZ0/1FUYkX2YUj8zTk/Ps7r1pM5MC
	 oyLmYtrI0d7Fg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD53808236;
	Tue,  8 Dec 2026 14:30:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 0/3] net: ethernet: ti: am65-cpts: add
 PTP_SYS_OFFSET_PRECISE support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179674020565.747855.16280789310441125624.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 14:30:05 +0000
References: <cover.1796179313.git.jjc@jclark.com>
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, s-vadapalli@ti.com,
 rogerq@kernel.org, bigeasy@linutronix.de, martin.kaistra@linutronix.de,
 vadim.fedorenko@linux.dev, r-sharma3@ti.com, robertcnelson@gmail.com,
 horms@kernel.org, nm@ti.com, vigneshr@ti.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 09:42:55 +0700 you wrote:
> This series adds PTP_SYS_OFFSET_PRECISE to the CPTS driver for TI K3
> SoCs. This brings a similar hardware-supported level of precision to the
> transfer of time from the PHC to the system clock as already exists for
> the transfer of time into the PHC, whether over the network using
> hardware timestamping of packets, or from a GNSS receiver using hardware
> timestamping of its PPS signal.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
    https://git.kernel.org/netdev/net-next/c/9b7b0530b03b
  - [net-next,v3,2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
    https://git.kernel.org/netdev/net-next/c/c2a95c9fdb1f
  - [net-next,v3,3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
    https://git.kernel.org/netdev/net-next/c/e4af0e7b20a5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



