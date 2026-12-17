Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611E7606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YMJ8teHe;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=A3jlRmKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Irc4u5I64bnhbq+e2BZRpBdWSWqrfg69Mq1DI5h5KMw=; b=YMJ8teHemVoZ+WIbcU4Oll9Emc
	8l8FSRCUPdkNozzkkTHm5Jc/5TcyQr3AQ6LAiFSZzhmyz2L7w2IwEX/T8prUSv0k0xTM2uKl5dBhw
	OJPOqr/vr+ANenpqLgb0vfeME9nyJ0okpQ0DvJsm93mn2DJQK37m8jyi3ekXRwgBZ/N5NwsuhisZk
	wme3FRiPe8ZdQO0Iw/Jdr59PPS26OKGmwfbC8Gm2FwXFPmnwf1j4PkVjiBIF3Tru9trOlBMtpCpEN
	xOnQf060P8Y4hukKttN19M6xupYBbYqSt/SX3Kzx8TGb9Lr2FeEBHUC4lgxKlsxOwwCNdiecidpZh
	iFtYMmCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJOC-00000000TwL-1iCE;
	Thu, 17 Dec 2026 21:51:52 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJO9-00000000Tvv-1zTw;
	Thu, 17 Dec 2026 21:51:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Irc4u5I64bnhbq+e2BZRpBdWSWqrfg69Mq1DI5h5KMw=; b=A3jlRmKq78VYtVXoYOpuAosmR7
	0dWPDcTjPM2WTDPeSQp2zGrH6i4NJDC1OH4oLgZ21IwMs7ZzgYOUQecNpo1LU2krKqPTeeCFjKNbl
	wpCPSEvNUTPCrwPoVcA8pfMKww2BVmI4J2OO/eSBxpDZXXf+MF9KrB5iKZzyHM90Jo+YaN2CG3b3j
	IvVzFRT44NMQ1TZmqcipjJ1lA45xL45r4bbFXfbfPkrJ8VUYifEbXcu65ZzMPYqGZb1JCqre8glYL
	DjVXpHVduK8+Vv39SFyplri1HFyxl3dtJ7lPrXfOkR8N6I3L6ERnUTM/HckBbnGcmsKOIiAU3LVev
	lHLBokPw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Thu, 17 Dec 2026 22:51:40 +0100
Message-ID: <iCFGN2_mQBaEzxSldAuyBg@sntech.de>
In-Reply-To: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <877bh8t9qe.fsf@pengutronix.de>
 <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_135149_633819_9344D285 
X-CRM114-Status: GOOD (  24.25  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 17. Dezember 2026, 13:32:44 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
> On Thu, Dec 17, 2026 at 7:41=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
> >
> > On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> > > On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@peng=
utronix.de> wrote:
> > >>
> > >> Would it make sense to demote the console message to info level while
> > >> retaining the warning for DMA channel acquisition failures?
> > >>
> > >> [...]
> > >
> > > I would go further and also demote the DMA channel failure message to
> > > info level. There are platforms with dw-abp-uart that should have DMA
> > > but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> > > impact actual usage so it shouldn't alarm the user.
> >
> > Regarding the second warning, if the RK3399 example refers to the
> > PL330 limitations discussed in 2021 [1], I wonder whether a change
> > along the lines of my 8250_dw patch could address this case as well.
>=20
> It is, but I think ordering is the issue. If the UARTs came up and
> hogged all the DMA channels, then the sound driver wouldn't probe.
>=20
> > With a firmware-independent way to check for named DMA mappings via
> > a DMAengine API extension, as discussed with Andy [2], we could avoid
> > the warning on systems without DMA mappings while retaining it for
> > failures to acquire described channels.
>=20
> (CC-ing DMA engine folks)
>=20
> Seems like a good idea to me. For many peripherals DMA helps lower CPU
> usage, but is otherwise not critical. UART, I2C, SPI are among these.
> On the other hand sound drivers almost must have DMA to be practical.

the pl080 (and the now removed) s3c2443 dma driver can/could multiplex
its dma channels i.e. just give a dma-request a free one.

This topic of not enough dma channels came up multiple times in the
past already, and I remember someone saying that nobody so far needed
that multiplexing on the pl330, so it wasn't implemented there.
See the comment at the top of amba-pl08x.c


Heiko



