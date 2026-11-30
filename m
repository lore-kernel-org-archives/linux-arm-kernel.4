Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CF3606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vkeztWzj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DaY/7Gg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Az5yT74T3lhg2Uaw+0pJWaVz30+ky/yAQuIU9A2JOw=; b=vkeztWzjWM2erVIiMy8foVpAjm
	f0zYcYbyPO+Q/Umz3ZQ3rgmYBD4F+m/J177ErR9qurXxjl36kolsaYa6GPbRQl5OzTiookHP1uQam
	Cuzw8eEsWn6zfZYSB4FC5Mq0mUe/SNydoyFn+L3mYljdecUjdHJOB2uhAs7L2LVNpbROcLNXWyQ/A
	Yu7DGqdK5tohtln5tIR4PLnXlrNmNocyVknW+P19tTP2NLBUhWpwNFa5HSkXpTdTUawTdAzCi4F5q
	16oB33uZ1CN9AXk/2aisxX2/5h7IIe8osGMvBBXf2LkRfNRyshKzYVZLyX36sTe/MBublJLcJRVFg
	9m3ZWOYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7Qj-00000005kge-3H9F;
	Mon, 30 Nov 2026 19:52:53 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7Qg-00000005kg4-29Uj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 19:52:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=5Az5yT74T3lhg2Uaw+0pJWaVz30+ky/yAQuIU9A2JOw=; b=DaY/7Gg61s/hfHtjZ/IcdaLtqF
	WNLc19NgaX7JTG44NqR2SR81ZWxCHcfKAIRV495KoEAY8/pqa6v8XPkrv6K0OoQxPwC0pdVnpPgxq
	2+lSF9Bate2WXA86GvdZvtOIuUxZNqwa7AUZYSaeMjrbYjAUGvdKZSjNhDuJceUv8cQg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY7QE-002Qzs-0d; Mon, 30 Nov 2026 20:52:22 +0100
Date: Mon, 30 Nov 2026 20:52:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <c007f9cc-be2d-49d6-ab1b-44fc45b78d25@lunn.ch>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-3-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130165639.12839-3-jszhang@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_115250_579364_3AF8DD8A 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static int syna_dwmac_init(struct device *dev, void *priv)
> +{
> +	struct syna_dwmac *dwmac = priv;
> +	u32 mdio_sel;
> +
> +	/* Only the MAC providing the shared MDIO bus selects its master. */
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;

I think it would be good to have some sort of validation here, that if
both MACs have an available mdio node, the probe of the second one
fails with EINVAL and an error messages.

      Andrew

