Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA98A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5OqHlXc;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FEHjvnHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=; b=b5OqHlXc/ZM/G7gSMsTWvUf2R4
	SIeJuH5UJIM1ZeW2fq2TO8h18E7MEraAxneEvGDKLM6peid8dUKRrc2HjBLnbK1AdOH1mJI0d9SzI
	jcvGJpHcIB1OtSDPe3ABodPznyey1qJ6KUJMtK7Ou4M/0jZ5jA2GZZMi0jcpWBw3hx1BbTFoFQUsH
	UKJ00msNZlV6+MWEUT4MOBx04gvvvgdp5CBHqakAceWxib6qAzWpzYj8SA0zKdO/ClCfU8zxthqNF
	NkAn2bFSSLajJsaJcSiMkXz8QGcxHqWslzxXUVuT6SPNojzJIBXAF2w/O+UdOu17PxHpagC+mW9uu
	DM/nvYxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdms-0000000F9Wg-1vg0;
	Thu, 10 Dec 2026 13:02:18 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdmp-0000000F9UD-2vaT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:02:17 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 726F4205C5D;
	Thu, 10 Dec 2026 14:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=;
	b=FEHjvnHsF5klOplp4abg3cMrK+K3QcUAmxjlZSHZvp1ZFH0xTPWidEDjlyGL8+pyDPxet5
	5NfDdTRN7oImEG47lSkMB+fDE0+R8VuLNDEbGKSYoq1XEyC0/SDJuP8fpLVCeeoVyXg2Qy
	JVuMB5mdGv6qRuolgriv0UipesCbRnh2cG3VIN6BQ+tPnS+ivVhC7e970cozGMtJkdDIsy
	igaoMQnpJEC6Imr5DcMDZZaKlakbd9FatOq5M8BwFjo4Y6RA6h9kyfDfWzpSErh5CIshnX
	e2oanNG12fa99MXtUOFQvNFDOCztbDcH2silgk1RQR99sFAWvx72XTa9o5+isg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796907732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HP+HsrgDAtRxSipq6COyAroEEsu8PLnYLHcmRVALQQg=;
	b=CIKHYArIhN8uWjFNR5VGHZ89dJctg2nGpzWZt1Czo/gYUNv3S5ZMDIyUfXqQWwIe/PZHFD
	3x9ancAdH3ZaUsLqSnHoYTmheF3QKcJ2c0plkZ4UnGoILpsvTe9ay9svsyi04ZP5BEo8Ht
	vyQqAUBgZkKEy/EqcLpaXF91y299MSdo3aDiptAwXjArZ897gWMSW/3t5uTYB/D2bGUI+W
	NgtY3QDYF7rZHSM2WiaVcKCkg4TGQvEqpwxjxtfBB/6IW01RJ/5GNtr42RagnDWsMTjNdD
	fOdPUF+TCblOsZuWtJhH6ZNd/kIgqlB35reg1LPxzf0jJcVXof6zQCJ4AT3Hrg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796907732; a=rsa-sha256;
	cv=none;
	b=MDKOEt+mSCL3lunVA8Dr1DiluStcJlS56UQqKsOoKB+vGUCPypEau4G46CRdi+VDewt+x0
	AzslPtjXErl/uUnUHGNUa48d31kkZfzf85CvjcaUJnqG1aEnQqJRI0BtcfRS+7IllzHyiA
	hw0FJeiZDeTgspM1Iv3vCqOMOBOsRgiHXVwTHVy5q48Z2OcUbN/0qbwMW0sksl7f6Jd3n6
	GDKkCK2PyrsHQtfqvTTSBivYm3RQQAGF6xAgDgxoo6ZyVfYwLQvvuPeve88gLXKQ7TNruw
	nK2OaBkRV5k1JbENm8/ixEkSSt9LRQNrF3Jvqf7/U6GtAwaFR6h2Cj/LP+DTPg==
Message-ID: <c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de>
Subject: Re: [PATCH net-next v13 2/3] net: cortina: Add CS7542 CPU network
 datapath
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor Dooley
 <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King	
 <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Willem de Bruijn
 <willemb@google.com>, 	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:02:12 +0100
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
	 <20261210-b4-cs7542-ethernet-v13-2-025bff965171@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050216_044544_8EBF9DE6 
X-CRM114-Status: GOOD (  17.19  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-12-10 at 14:05 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Add the Cortina CS7542 three-GMAC engine with phylink, per-port RX NAPI
> and a shared coherent TX ring. The forwarding engine directs traffic to
> the CPU by ingress port. The queue manager requires a no-map 64 MiB DDR
> reservation at 0x1c000000 for the supported memory layout.
>=20
> Copy RX data from DMA buffers belonging to each port's queue-manager
> pool. Validate the complete buffer list before changing ownership. An
> invalid descriptor stops that RX ring until rebind resets the engine.
> TX supports scatter-gather and reaps completions from NAPI and a timer.
>=20
> Accept RX PAUSE for full-duplex fixed links with an asymmetric partner.
> Let phylink handle carrier, including fixed links with a link GPIO.
> Leave generated TX PAUSE disabled because the MACs share the five-byte
> source prefix. The FE's CPU route permits independent netdev addresses.
>=20
> The driver needs the CS7542 global reset provider from global-controls
> v7 and exclusive control of the engine resets, including the DMA reset
> shared by LSO and SSP. Depend on the reset framework and allow compiler
> coverage on other architectures via COMPILE_TEST.
>=20
> Recheck the XRAM write pointer before completing NAPI at the old tail.
> Refill the QM address FIFO in bounded batches under one lock acquisition,
> with an immediate retry on budget exhaustion and a delayed retry only
> for FIFO backpressure. Keep hardware interrupt coalescing disabled.
>=20
> Link: https://patch.msgid.link/179689732872.3148.17122942525698617707@ker=
nel.org
> Link: https://patch.msgid.link/sashiko-outbox-260827@kernel.org
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/net/ethernet/cortina/Kconfig         |   15 +
>  drivers/net/ethernet/cortina/Makefile        |    3 +
>  drivers/net/ethernet/cortina/cs752x_fe.c     |  475 ++++++
>  drivers/net/ethernet/cortina/cs752x_ne.c     | 2097 ++++++++++++++++++++=
++++++
>  drivers/net/ethernet/cortina/cs752x_ne.h     |   13 +
>  drivers/net/ethernet/cortina/cs752x_sch_tm.c |  690 +++++++++
>  6 files changed, 3293 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b..3b7e9f636be9 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,19 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	depends on RESET_CONTROLLER

This is not a reset controller driver, please drop the dependency.

regards
Philipp

