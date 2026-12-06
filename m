Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1866606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 14:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNKfHGpf;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NrKhbG+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YTl0xqtPtmbXH3dlBCM6djAXO4Cvm4XnRMbAYVyZzxo=; b=nNKfHGpfafrxr0
	c9LZuPoL11YqUOP/4EMp1HwBBmyT4zl3ebIIji67vEGvx8XaMbZlm+z5/LZKLNVoG8qv/QdHy02T3
	D1WNOYKFpjDuG4gyVDza+tvtchyVkSTvnBmTo3dRovhs8ntTaoQgeuo5hrJWmd0mJ3XSS9q1zP7MQ
	mMq5fHpUHANONIx+VoNlIosR4xqrf+rjloEHNAArVxRk3C0NAC68gSaJtSgTpSOAnThXeyL0sb8r3
	C+D07dfqJj2P8tCV1aKogYPiqIFv26bl3e8Gzpirf/ki8lemzxXGhYGZ4gmuLgKRMjlrf+m5XStYp
	Ptg9ap9ZxjliVWnEjP/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDGv-00000003fVQ-40wS;
	Sun, 06 Dec 2026 14:31:26 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDGs-00000003fUs-0hAw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 14:31:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 98FCEC026D8;
	Sun,  6 Dec 2026 14:31:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B56C3604C0;
	Sun,  6 Dec 2026 14:31:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60D2F11EA1788;
	Sun, 06 Dec 2026 15:30:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796567477; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=YTl0xqtPtmbXH3dlBCM6djAXO4Cvm4XnRMbAYVyZzxo=;
	b=NrKhbG+BnJAtBBiLGz6p/NspnJEAsOztUy3oz26wxOXTZMXh8U+V/tlLbWHfyNGbDcMgyo
	A4Bg7FegLr7LP/W1EysCnhHjP8dWnVCEv5WTj+8FLUMWvgO9DK0NID6+zbNf5yBdeo1gBc
	W3n61bCcpM7cXQ3PAuZYN+h7Rv/mdvN8+HeLmn+/oUyuDiuuLYCIjkHJp7F1zfWsWycG8H
	mqLMr8K8QHIeJeBWxsHe++fCi6hwny6ME2j6dtsY6SN18OJyGxNlfh1xOrClUjfolgprE1
	ht5QyInR9Il5yeT5q/Dsoo36sRI+F6XDJhoyE7c51pXr+D+d8umSmeUa+ps8/A==
Message-ID: <762d81b0-6f2b-4568-b500-9ad06a9d5b04@bootlin.com>
Date: Sun, 6 Dec 2026 15:30:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 03/12] net: phy: Don't create the sysfs links for
 PHYs behind a mux
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, andrew+netdev@lunn.ch, kuba@kernel.org,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, kabel@kernel.org, sebastian.hesselbarth@gmail.com,
 gregory.clement@bootlin.com, hkallweit1@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 christophe.leroy@csgroup.eu, herve.codina@bootlin.com, f.fainelli@gmail.com,
 vladimir.oltean@nxp.com, kory.maincent@bootlin.com, o.rempel@pengutronix.de,
 nicveronese@gmail.com, horms@kernel.org, marcin.s.wojtas@gmail.com,
 daniel@makrotopia.org, dimitri.fedrau@liebherr.com,
 frank.wunderlich@linux.dev, p.ameruoso@live.it, f@lex.la
References: <20261204110622.1106492-4-maxime.chevallier@bootlin.com>
 <179647310509.3146.4826722371590579464@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <179647310509.3146.4826722371590579464@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_063122_409672_26984E18 
X-CRM114-Status: GOOD (  12.94  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 13:18, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.

[...]

> [Severity: Medium]
> Does skipping the whole helper also drop the attached_dev link for mux
> PHYs? phy_sysfs_create_links() creates two links:
> 
>     err = sysfs_create_link(&phydev->mdio.dev.kobj, &dev->dev.kobj,
>                             "attached_dev");
>     ...
>     err = sysfs_create_link_nowarn(&dev->dev.kobj,
>                                    &phydev->mdio.dev.kobj,
>                                    "phydev");
> 
> The attached_dev link is created under each PHY's own mdio device kobject.
> Several PHYs behind the same mux therefore can't collide on it. Only the
> netdev side "phydev" link can conflict.
> 
> Later in the series, phy_mux_attach() calls phy_mux_port_bind_phy(), which
> sets phydev->mux_port, and then calls phy_attach_direct():
> 
>     ret = phy_mux_port_bind_phy(port);
>     ...
>     ret = phy_attach_direct(dev, port->phydev, phy_flags,
>                             port->interface);
> 
> phy_attach_direct() still sets phydev->attached_dev = dev and adds the PHY
> to the link topology. Every mux PHY is attached to the netdev, but
> /sys/class/mdio_bus/<bus>/<device>/attached_dev is never created for any
> of them.
> 
> Documentation/ABI/testing/sysfs-class-net-phydev describes attached_dev as
> a symbolic link to the network device this PHY device is attached to. It
> makes no exception for muxes. The phydev entry in
> Documentation/ABI/testing/sysfs-class-net doesn't mention the mux case
> either.
> 
> Skipping the netdev side phydev link seems fine, because phy_mux_attach()
> sets dev->phydev = NULL anyway.
> 
> Would it make sense to keep creating attached_dev for mux PHYs and only
> skip the netdev side link? If not, could the exception be documented in
> the ABI files?

True yeah, I can adddress that, so in sysfs :

 - phydev's attached_dev stays
 - netdev's phydev disapears.

Maxime

