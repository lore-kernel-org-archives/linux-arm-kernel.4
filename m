Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305E7606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y3F7q1+y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hgh/dnQE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=53TePj2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kGsPHn8OaOcCbl/IG1t0Aq3/J1xFRQYYeHnZiCJWSlk=; b=y3F7q1+ynqsdOmBCFtHRUsEu+3
	n7Pz6Bun6v2be2Z4zxkMoAseY0aXhAhwiohgCDrvccooiZgU3zr9F8Q/2x2+lqvamLJE61mU+NLpr
	wYyzqaVYPU4UyR5freGZXUnoxrEiUssqDvAuXG/XQ9msktwelYaT0iK+UZyk4v/d23Im2yfCoUOwE
	EMLVjY7+qII8T6xHLqEdCaZNSELFERvot0etpTLZd9YRHqDWiSvu2rVk8sFLnUY/vnb1ak4+TWVES
	3YT3J69jmI9RcKiFB6dIaEGmlqMFQIsUKaMtWRw5CbM3w5QgbuckDbwfBvNo52grP1VGhxph237pd
	TwcuMPLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRaK-00000008url-10pL;
	Tue, 01 Dec 2026 17:24:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRaJ-00000008urT-3EXV
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:24:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kGsPHn8OaOcCbl/IG1t0Aq3/J1xFRQYYeHnZiCJWSlk=; b=hgh/dnQEphYvrgyjkgzvpaSYVI
	JlDVsqnOVcUxiY9DAkKj97UkSF8l9ub/vj04qQuVkHSFmF8TpTeUVmU6yIEcpzGikRKXLxcdulBnf
	WwYBZ8WNSHPdBbTOQnpWqckLX6NDRFX+5K3VUi7xCE2/MWnotU3NAudtEvNXaPd9a2hj/3IaR3o8n
	0T1TEXC/Z9y5RJV+kzjkWloQAHrsKcB+c9Cci1VBnZoSd1VDTF59Q69GPyADKLdNflki08uNKnn7c
	xW2CjaJLTiB7gfsezzdp4wYyBm8Cep9c3rBHl8GAui+G5CWYqVNHR6lB7N5AevxXjJ6d0JJb+NCb5
	Y2+sRvxw==;
Received: from vps0.lunn.ch ([156.67.10.101])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRaG-0000000BJyT-3gpj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:24:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=kGsPHn8OaOcCbl/IG1t0Aq3/J1xFRQYYeHnZiCJWSlk=; b=53TePj2x/JG+d47QNmvjY/YnVS
	un2ffpFaspPfNjFqwm7JdRtPvU/6titZwGmSnjJzECDq3j48n5nby4EiTEkv4DZXOGiV8QqD5STm1
	KGHxgNFNmXVR6H81mHSoUf0J9lk0W6dzRrfOMo2myBpt+aCk8tALFNdeDVCbmhhGmJgw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYRZu-002eoE-HS; Tue, 01 Dec 2026 18:23:42 +0100
Date: Tue, 1 Dec 2026 18:23:42 +0100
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
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <6dc032b7-5b12-4e27-a238-cf0e2b202944@lunn.ch>
References: <20261201143753.13916-1-jszhang@kernel.org>
 <20261201143753.13916-3-jszhang@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201143753.13916-3-jszhang@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172404_972679_7EF8069F 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

> +/* Protect the list of MDIO providers, keyed by their shared syscon regmap. */
> +static DEFINE_MUTEX(syna_mdio_lock);
> +static LIST_HEAD(syna_mdio_owners);

A linked list seems a bit over the top. syna_dwmac_claim_mdio() could
use test_and_set_bit(), which is atomic, no need for a mutex, and if
the bit is already set, return EINVAL. The release method can probably
use clear_bit().

    Andrew

---
pw-bot: cr
    Andrew

