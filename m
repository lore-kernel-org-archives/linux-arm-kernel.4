Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF396606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dcX1esI1;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bmJSn14M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=; b=dcX1esI1GGdytW1k1AqiPHO28B
	vf269otgcY1e7dPTczysQTlFC+h8AraC9gXNlzve4nvgiGE1fgPFYgsQjNwuXHTPQk34m1MdvIKoh
	fLFRcUSWHUjqW8q7qpNUHhvlJYsslv4m4fIOYZyb9M+N371I1OgaeoVK1csD2mXhX2eapmvnCoCX7
	mAtSkDt68RXv0iTd3YCol6qIzYHMzCa3tixn3cCPcxLv1FUarjwGGLbEFnOl+nykUQN6Zpg//bzCB
	dIRpMAOVzPwjcui+MUOXYmVy6dztiXijqzx+ffr7TOmoOmE0v6Yr2MCEy3ZoaBYikEgN6oCeGYYYP
	rgh2l4+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHIl-0000000C4Oj-1Waj;
	Wed, 09 Dec 2026 13:01:43 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHIh-0000000C4Nf-08p8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:01:41 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 93FF42016CA;
	Wed, 09 Dec 2026 14:01:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=;
	b=bmJSn14M8IVcP2/RWS3ryTFHgctyKYUjVK1ZSolotKbYO81Bv5ezIwb3CAaKC741JMhYJO
	en/0sXz9KkqqXyXypVCX5ICwHfHvkXTVMLQi8TO0HqwVZzZrLzZpi2PooSpnOgRtNqan0N
	bI9HZy2kCNXeX6uGZM7k2skLBB86aUFVhLOZTzaZqwEdFlyoVg6pdrL3vokn8GgF8xRiw4
	tnhTVjV9Qr8+9VnBy6BxAG+5zakWrJbvvvNW01OG12ZsQDNNd//DGamFzdAnJ3Q8QeTlfi
	pnvIgrDxRjl8ShRC+XXw5pVtfyaaaHXxls5R8lPeas35U7nienJdxRyRy+Vhlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821296;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBjm/aGEMOseseIUNMPT2KvVmpukeeDYjdXIn8DA0MU=;
	b=dbx2imXKNJqzwoe49eprE//yN9UdYlCfmludsT7zaw7+jTo19QuW/KUxwr0z19eiawOg0i
	/3h/b59GHYiVC45qiBytDt4G8XUbC11mF21sy9UsB2j4C2KtfJAcyAJ37S8yhTnXBpbO7b
	aoOtRl1oXS9P/MEaKp2f9ySHCjFX6RNCtduaGPuSexZjn8GF4Zb4sVmdb98eOVft4FgXB3
	E763xRHV36VVrMrB6l30kGcbSepJPE5Rg3Tl6CEZ+7hRq4pETyR1xG6SxdMnzh1bta/yhp
	Mr+0AjEfZ7AZflXcY6znY4jwjVnFXLT84k5VPh/uwhzihUG1dq2KBklwvFHRrw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796821296; a=rsa-sha256;
	cv=none;
	b=ge8zoH6Jvxv+1slanoFHu7FgKjjWw626b7N3yoGnR8UZYjib/AtMVHUnO/iSVFv5ovPOLc
	WIISbaf+I4hxYU5lvD1swGRWhRjTdYWwP76D55zFBDmxo0hsAVkrn5kY+gyYuSEn2axy3P
	9fu7U/yo4DDzm1wYcD4sipZzhDthMaWlAIZR2gm2WOlnOOj/bM11kOSvv25pxg3bQ3B9fG
	QwrI17z9WeYf/QulSRr1EKCPtjJ1mzOuR31VGABApnsyeJ+p6NXJ/24GDZis0aMAxf28pK
	/lzbCXlJQ9G7HaNw8EDlynPwgcGEZt8pMSgx1Ak5g50SmRAYPoCn3zZ+I/isqg==
Message-ID: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network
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
Date: Wed, 09 Dec 2026 14:01:36 +0100
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
	 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_050139_359846_686B1579 
X-CRM114-Status: GOOD (  13.41  )
X-Spam-Score: -2.8 (--)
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

On Mi, 2026-12-09 at 13:40 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> This commit adds the Cortina CS7542 three-GMAC network engine driver with
> phylink, per-port NAPI RX, and a shared coherent TX ring.
>=20
> The RX path bounds XRAM descriptors to their configured slices, keeps
> the DMA buffers in their assigned pools and uses ordinary pages for
> jumbo payload. Serialize the interrupt latch and mask per port. After
> releasing NAPI, only the most recent poll may rearm the interrupt or
> retry a descriptor still owned by the device.
>=20
> The transmit path maps buffers before taking the shared lock and
> frees completed SKBs after dropping it. Let phylink resolve RX-only
> PAUSE for fixed links with an asymmetric partner.
>=20
> The driver requires DMA mappings and the shared reset framework.
>=20
> Link: https://lore.kernel.org/all/sashiko-outbox-251080@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-257300@kernel.org/
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/net/ethernet/cortina/Kconfig         |   14 +
>  drivers/net/ethernet/cortina/Makefile        |    3 +
>  drivers/net/ethernet/cortina/cs752x_fe.c     |  475 ++++++
>  drivers/net/ethernet/cortina/cs752x_ne.c     | 2080 ++++++++++++++++++++=
++++++
>  drivers/net/ethernet/cortina/cs752x_ne.h     |   13 +
>  drivers/net/ethernet/cortina/cs752x_sch_tm.c |  689 +++++++++
>  6 files changed, 3274 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/cortina/Kconfig b/drivers/net/ethernet/=
cortina/Kconfig
> index aaf9e294b70b..11ffc84f2324 100644
> --- a/drivers/net/ethernet/cortina/Kconfig
> +++ b/drivers/net/ethernet/cortina/Kconfig
> @@ -20,4 +20,18 @@ config GEMINI_ETHERNET
>  	help
>  	  This driver supports StorLink SL351x (Gemini) dual Gigabit Ethernet.
> =20
> +config CS7542_ETHERNET
> +	tristate "Cortina CS7542 network engine"
> +	depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> +	depends on RESET_CONTROLLER

What is going on here?

regards
Philipp

