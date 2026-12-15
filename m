Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D09606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LLG56JaZ;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wvytTm4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mKnTGqcUFZtGc1h56HnIKkFU3M0wmJ0ch4E+wrbq8XE=; b=LLG56JaZhEkXQZoLBAvvSaLWW+
	2DOPrJ1CZwdtoHq0tJAVV0sFqyKgwJYTc4Hvwfuwly6Lx+0cgbozK8UU8jVstR4aW7dOQz1XSuOaj
	tiSDiNT3NjgS3dEc+G/1N6iLWIIVXqR/GXmHCv0NkLfm58XqnrQSGwCSRqHlxRpuCjrp+/zH+BYBo
	sE6Gzo2xmhaNu21KBwtfNFFcyvCVCgyYtcqYjh9gnzB8gXmQ7DT1lQOHdpo5AsGGipoJDKKPww0T6
	JTWZsl9wh856ig4DicACwJsYzTGtsRVVhMFmPGuINRQE6Kcs+eBH0aJO19Q9hgFToOacsVlEvCVhi
	6CECSMHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR0d-0000000AM1O-2ORs;
	Tue, 15 Dec 2026 11:47:55 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR0a-0000000AM0M-2RLk;
	Tue, 15 Dec 2026 11:47:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=mKnTGqcUFZtGc1h56HnIKkFU3M0wmJ0ch4E+wrbq8XE=; b=wvytTm4sBc6Y/uzuehnW4FuRfs
	g45VI9opLJOloC/2NdjBlxqMvQQJ1zYLVaAOo2jDetZNiRwwVenjaU9E29WknM7OHxOd7di1l+967
	yVY1e/P5JEp4S6AbBcG/HYrrGnocpM/sw8FcRKUw1/yny1AXTmQ0RRuzr7FPBjOq2TaBRKovdoYH8
	Lf0TTZRcUTIhQ/mefDyJU3dQ4lK575OVt+a1ROwsF7XYcJapcCFJMtmFNmzU2YWIJQuDddKJariso
	J/TghPOawFE17WZH1Rlh66b1JBXotK12jFZoeWmjJy2EduzlaLON2M/U5GacJAC22dHuATAD0x03q
	DA5uzVng==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Tue, 15 Dec 2026 12:47:43 +0100
Message-ID: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_034753_258742_246C6426 
X-CRM114-Status: GOOD (  14.80  )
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
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzeit =
schrieb Chen-Yu Tsai:
> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
> >
> > Remove the DMA properties inherited from the SoC device tree
> > to avoid unnecessary DMA setup for the designated serial console.
> >
> > UART2 is routed to the debug UART pins on the GPIO header of
> > these boards and selected as the serial console via the
> > stdout-path property in the chosen node.
> >
> > The 8250 driver deliberately disables DMA for kernel console
> > ports, resulting in the following warning during boot on the
> > ROCK 5T:
> >
> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>=20
> You are pushing the operating system's decision into the device tree.
> Doesn't seem right.

Yeah, the description is about a kernel-issue that is not hardware
related.

Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
for the RK3588, so it seems they also fixed that nowadays?


Heiko

[0] https://lore.kernel.org/linux-arm-kernel/CAMdYzYpXtMocCtCpZLU_xuWmOp2Ja=
_v0Aj0e6YFNRA-yV7u14g@mail.gmail.com/



