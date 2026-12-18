Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21190606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oD31b3Lb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CDPA/I5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dGSnJDtv0mw09BXMD+e4noBkSBBZ1nDryLx2VUnhBeI=; b=oD31b3LblKN/xnqhqRFSPPUHNI
	nixfjtabWbMaGcKcG/YJTUHr75i+PhGsBVyWUnDhRz02m/3uNIN84BNIj6otcmjyZ4xdgOxR1+dyS
	Ovc+t7qk87Ahe248HDUJsxt+dUPNAu2ZQkylSebamPTlR7qf69VUQWlQrcGU8NVamiMoanfBInD1R
	NW/4mAFYCN0c5De3p8AWuvYOdyiuHc12AaC6Y1MHSSpgLNTHq5nF2EW3cTBY3YfjzDG34YDtcQ7z9
	RIysxswzxO2zfqIw3jcmtro4tSOVWSmsZJUAKlz0CNlqLaKcPrqblFv94fWXitV89WWp1m3IoCu84
	lrhxm6zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVhc-000000026O2-3UFB;
	Fri, 18 Dec 2026 11:00:45 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVfc-0000000267D-0NTn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:00:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dGSnJDtv0mw09BXMD+e4noBkSBBZ1nDryLx2VUnhBeI=; b=CDPA/I5+mquVCbAFDItrwuWw1e
	g8u2fIv+TSscoSgMDE1Uhbo0eKRLvX/HUw6tGMdEfz5C7pbuQF/WnT/4ZoDH1PilwAf7+NyWIcHQe
	Z8V5l2/3kl4p1UQzbRIzc6ayTcocm2YqoFjcRPyWpyGNIffQP5uo9+YUURt4DLh1Jk9Y=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeVfH-005sO4-TF; Fri, 18 Dec 2026 11:58:19 +0100
Date: Fri, 18 Dec 2026 11:58:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alex Elder <elder@riscstar.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, hkallweit1@gmail.com,
	linux@armlinux.org.uk, richardcochran@gmail.com,
	p.zabel@pengutronix.de, peppe.cavallaro@st.com,
	joabreu@synopsys.com, mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com, daniel@riscstar.com,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
Message-ID: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_025846_937322_ABDB4AE1 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Anyway, should I simply omit specifying what's supported in *our*
> binding and just inherit phy-mode from "snps,dwmac.yaml"?

Seems reasonable. Make the C code fail the probe if an unsupported
value is found.
 
> Otherwise, I think something more like this:
> 
>     phy-mode:
>       enum:
>         - 10gbase-r
>         - usxgmii
>         - 2500base-x
>         - sgmii
>         - rgmii
> 
> (Should the rgmii option be constrained somehow?)

Can your support all four rgmii modes? Or does this MAC have hard
coded delays you cannot turn off?

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

      Andrew

