Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B70606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfkBKQQs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7cJ+rOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gyc+1jfUImrWxLPdHkyOVzQIzgOXsWilg7B1TUjF5P0=; b=kfkBKQQspllpU1
	Ht9tkI8AbV1oDaSo/q/hAPqsYLkTDL2zEbiRkVFk8kdrXnB/27TCtZznYbr61MwhHpobtDNuKPBgT
	2hH0VJ1pq98Ncykw/XRxkxCkI7OmUMU1fEO/jJbafIdkMuQwOw0wxoJqjm+MBszYhnAbyJF25wm5E
	+WNWBMyud2X/coXv7sbj/dFIiJDBsKUq5bSf8V1L3tJr35tdS1YNKyJi5uzHoWIuaElat5tzVmRry
	Bju8XMM9SEKbNT+25VsBAw1BAVXtrscH1JSmzF0MxlPo+O9RRP04VOb97aMtkS0BFMBKY3ylFboAa
	2zYPiltvCckaz9426gZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvQ-0000000Di0Q-0grO;
	Thu, 10 Dec 2026 02:30:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvJ-0000000Dhwj-44LT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4699A441B9;
	Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27CA61F00936;
	Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869821;
	bh=gyc+1jfUImrWxLPdHkyOVzQIzgOXsWilg7B1TUjF5P0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=R7cJ+rOix+LZ45xC8jvLlVXCq4akTnaOidWJXfANHSbSSbEqzUlkfx9CkGE4m972n
	 24W+mMFVYoB4q/Zs/imO7tTKejdtKDU2AYylL5xLYHdfDt6wrUU1X+UbgjGQpI2trc
	 v0OZrGja+Lknl3z8mLZyt5OawqADxwqdk2mgxBwdjGQvDVg51VcusT+GZwxL9jsEkN
	 1aQeJfebL2h4WRLyiTZEOaNco9e2gH3hDucsLnZ9rcraElvKFZLWIGQSLoauxc90M7
	 uoG4LibNgkjq5DPjYmbrsFinbhYPsB28FOvLK96r7ozc5eXqp0D21l7FFnunX9PR4X
	 zKDjlJ+KmPZ6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA8F380AA5D;
	Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: sparx5/lan969x: ignore attributes of
 other bridges
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179686981965.2773679.13097554105590319467.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:19 +0000
References: <20261207-sparx5-vlan-filtering-other-bridges-v2-1-4c34a3486ad4@microchip.com>
In-Reply-To: <20261207-sparx5-vlan-filtering-other-bridges-v2-1-4c34a3486ad4@microchip.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 jensemil.schulzostergaard@microchip.com, haoxiang_li2024@163.com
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

On Mon, 7 Dec 2026 12:38:57 +0100 you wrote:
> sparx5_port_attr_set() is called through switchdev_handle_port_attr_set(),
> which passes the attributes of a bridge and its ports down through the
> uppers of a port. It applies every attribute it handles, without
> checking which bridge or bridge port it comes from.
> 
> The port then also takes attributes from a bridge it is not offloaded
> in. They reach it through a VLAN upper of the port that is a port of
> another bridge, or through a bond with sparx5 members that the switch
> does not offload. The port takes that bridge's VLAN mode and ageing
> time, and the STP state, flood flags and multicast router state of the
> upper. For example, removing the VLAN upper from the other bridge sets
> the port to the disabled STP state, so it stops forwarding in the
> offloaded bridge.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: sparx5/lan969x: ignore attributes of other bridges
    https://git.kernel.org/netdev/net-next/c/16195d2e5e9c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



