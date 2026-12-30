Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC9B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 17:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2MaYG2so;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnH4126K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Utd3NyGbEDcta584FgNsBNrpzSE5A9suJOu5d4lTgBM=; b=2MaYG2so1Ixy4f
	W+k5uvN5bbvC7RBwwZHaVOLBT3Bdgdlhgyhafn4PcZpmWjUe1YrScQFjgoZJFXYJx9YSb9SlK/8If
	pQiEiYX1xFQJNd7Y3LQgr67elqfQRxihRTgJK1BsZiPZHFRJNLrFEHnBfzJKYPVogooBYEwezCTdA
	XBFbRclEMnIekj3wsPGZ1mWpi+MoAw//rJpg0KImYIoLdTCuKIHJM/VRgi73jPSt2WRM3faUmJkyY
	4XXB5Ps1ssfgEbYaf0EAFGZsaAI0s6XJKGU/MA2Ux3c8Ls680ugCKKtp8H6Yfhzd6DLACYG97WoQb
	wFI8qJYCDTx1f2I0g4gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixC0-000000066lC-3RUr;
	Wed, 30 Dec 2026 17:10:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixBz-000000066l6-1xVF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 17:10:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96FE060EFB;
	Wed, 30 Dec 2026 17:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D077E1F000C2;
	Wed, 30 Dec 2026 17:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650626;
	bh=Utd3NyGbEDcta584FgNsBNrpzSE5A9suJOu5d4lTgBM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LnH4126KvXI/SsBl8Ih0kpGQSglU2fdQknlYhPt0KWu8VBKYNFufBgXzcGf2T8b7b
	 iVbKCTQ3ogJ3GAhdEStUuFZcmF4qjA3Q+DDqFHdtXWfVyuT6zpoI2PZH4C6GZfRpf4
	 S2d5TW7URT1AIIDSkP60YuJz13yndhfEZAgptnqX/Ztkw6geMWvLXBEEyDa1nHIZNC
	 siq7il86Sn+I5zYvPXaTlxgW0Rq02EV4HAhS3bvrgkk/3UpcMmhnTCfBlheyzkEFKL
	 aK/vz/88c515OCjX9VC8ouAZimID8PSR7WX4i5zNJBFmRyA2CGwHrHQ9zhaS1Kz6cc
	 doCY26xlefJJg==
Date: Wed, 30 Dec 2026 09:10:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, LABBE
 Corentin <clabbe.montjoie@gmail.com>, Arun Iyengar
 <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>,
 Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net v2 0/4] net: stmmac: Fix DMA threshold mode and TX
 underflow handling
Message-ID: <20261230091025.3a2c00bc@kernel.org>
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 01:08:30 +0800 Chen-Yu Tsai wrote:
> This v2 series fixes four DMA threshold-mode and TX underflow handling
> bugs in stmmac and dwmac-sun8i found while developing and testing jumbo
> frame and cut-through / threshold DMA support.
> 
> Per Maxime's review on v1, Patches 5-6 (the irq_ctrl_lock -> reg_lock
> rename, dwmac-sun8i DMA control serialization, and dwmac-sun8i TX
> underflow threshold bumping, which depends on the serialization) have
> been moved out to a separate net-next series with the lock rename split
> into its own patch.

The last one that has the most AI comments looks moderately
independent of the rest, so let me take the first 3 patches
and please respin the last one (and reply to the AI comments
if they are incorrect).

