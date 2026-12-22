Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABDB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M9uvi8pH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mr/7eWHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y0sZc7dk9Cr2pg41U8wtGihTpex2YW1RWIUah6nVmGs=; b=M9uvi8pHF91wDC
	fR6PEMg6rRDNGhyidVVEQ8wmuxgj9A5PYOSCpG7dxdj8dmn2WftAdZjeiAmsFuq2wSg5Lr4DfMyIO
	RmNe3Y/gGwjAhsYu1EmCaq7HdrBFq8+SfNa43ebJ3LpNr8onSMEF2E2L+T0D4BlBd+qfNk9H48DNo
	LddScbupcK8r8XRwCdsH3QoFxsSe4lv10sju55OT84bDlA6YGfG78Nv9xy6areD3P+VWTGnVyx2xA
	C/EWbRNMFDaacA2TPH6NlSEpswQzmCSPbLQ126RpE0zcK9gFO34382PmfV1bRd7YiNsGdJxqH4dST
	1xQHUI80k4lnoJysoQ/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Sp-0000000BMll-21Uo;
	Tue, 22 Dec 2026 19:23:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Sn-0000000BMlY-27Wv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:23:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED8A344034;
	Tue, 22 Dec 2026 19:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AF31F000DB;
	Tue, 22 Dec 2026 19:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967436;
	bh=y0sZc7dk9Cr2pg41U8wtGihTpex2YW1RWIUah6nVmGs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Mr/7eWHs7zP4LjLvAML1olcCHPJiDS2xCpew4HUnNlUh0DZGmaahmxu3QZPMlatAZ
	 ACRIUpUzeSUBB8R+esSTpj2qjiSplaQv/HY8qEH/+pupLfqBhyLVIbnnWxBGYq1Anh
	 LMFVgD4wk7nh0EJR11Br5WaHh1GCtpdIEPeR2dP0oQRRREeUq3oIDSFHq0KJc1GOAC
	 74/gBodj2/0udcHAag18csFjh/oouOPax1s6+AF6tigXcacPPq5Jy+cpKmvLbEEdN9
	 bkGfWB2bldHrJY6fxh09/AOTVxd2CSwCAHYZIa2krtGpR2Wm/1DxL6C6Sv/L6gtifU
	 LITYPBR1xIf5w==
Date: Tue, 22 Dec 2026 11:23:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Abinash Ray <a-ray2@ti.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Nishanth Menon <nm@ti.com>, Santosh Shilimkar
 <ssantosh@kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <s-vadapalli@ti.com>, <u-kumar1@ti.com>, <srk@ti.com>, <danishanwar@ti.com>
Subject: Re: [PATCH net-next 0/2] net: ethernet: ti: am65-cpsw: make ring
 sizes configurable
Message-ID: <20261222112355.5ec016fb@kernel.org>
In-Reply-To: <20261221083115.2203565-1-a-ray2@ti.com>
References: <20261221083115.2203565-1-a-ray2@ti.com>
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

On Mon, 21 Dec 2026 14:01:13 +0530 Abinash Ray wrote:
> The am65-cpsw driver uses a fixed number of descriptors for its TX and
> RX rings, and users have no way to change it. This series adds support
> for setting the ring sizes with "ethtool -G". The default sizes are
> unchanged.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed


