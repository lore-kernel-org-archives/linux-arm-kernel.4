Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75073606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2gSWB06r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7ZAlYQL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=erWFhU1TxXOmV6+aoxuC9qc1z6HFqCd2B20XiZVsAdA=; b=2gSWB06rLSGUhX
	fY22SwqVAka2eaq/601nEse8Bg8oGkPH6bmCV5ILM6tB4yyjcpSYhi2Y1zP7AeAmD67Gyu/9GUpLY
	ZL+nEkVmZA8TZXgGfNtaQlA2Dnnaca01bQp4uzwdAyUGUYSCHqu5kDfKcAwb4DTLg1nFXn99YxjKB
	tr4k9D+g7JSSqSFErsCFA8DPQitAZXu2Fcm5FTbegIUfcu2IHqtmvCkr4crJBXYmQcdqtbaUePQ2u
	5vVne+PCuQN7ifboD6B6SvA8u96s6mAExbgiyWpUT1f7e3PvMqmZxKxSdriJrWcJOU2NC1AXd6rY/
	JgO4rE1k3sOYL1uyUx6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJwP-00000006Z4o-0ZUZ;
	Sun, 20 Dec 2026 16:39:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJwO-00000006Z4i-264J
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:39:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3745409F6;
	Sun, 20 Dec 2026 16:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444911F000D9;
	Sun, 20 Dec 2026 16:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784759;
	bh=erWFhU1TxXOmV6+aoxuC9qc1z6HFqCd2B20XiZVsAdA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=m7ZAlYQLnMZRa6xzCjUbY2ndvbxJqOEkMjHIeBaw1H6wG4CMeWJHphySOhFRwYH4i
	 N3gcwele39B+V6Rt8QKpkgWmOH4R+VEn0N9teHbbHpvjh1eKpwmFa099p58iuz6UsR
	 p0ebkcjVLciESey9DcfwS9WvRghPVmcP4NIT4C6B+ZstHo76sK9A/cto5k7TWT7hNv
	 lxoHsC9qmFBa9MldvstXawuARNIJsNceq/RqpEm99jgXj6RkTKDPYijFlwej+QwRGY
	 F/yOAUIkjF/Nl/HnZ8oAQEzrpj9oK4xCL+30i/YhT+ML61QAk5Vad2mInY9gDso25B
	 qidvR6XLaacvQ==
Date: Sun, 20 Dec 2026 08:39:18 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Florian Fainelli
 <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jie
 Feng <hjf3108@gmail.com>, Rajashekar Hudumula
 <rajashekar.hudumula@broadcom.com>, William Zhang
 <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, Kursad
 Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Russell King <linux@armlinux.org.uk>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Message-ID: <20261220083918.409c8d44@kernel.org>
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 22:40:10 +0100 Wadim Mueller wrote:
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> (BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
> engine is different, so it is a new driver.

We're wrapping up the 7.5 PR and this series didn't make it (other than
the AI feedback it'd be great to get Florian's ack). Please try again
after net-next reopens
-- 
pw-bot: defer

