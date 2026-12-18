Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A9D606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sWd2QFQI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgUMbo8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ck0fHRm5GoQgyz4Gc8Z7S5VnZRsl35UdM2goYJvA+Z8=; b=sWd2QFQIAZmUq6gYXSRIlbr933
	+Cmu6RL3VSX/Kmj2SHrv646BHjTAcFmdSnx5x+ilyPO4ARP5wLlC6PRDVAizZjmjp9BvTUGwZPcWe
	/+ILu4+HVNz/By53vDsKONrXkR+28cS+Z9Kk69v3xx4PAK6UN6ois85LQP25eBxgS84sFxxzsNrE/
	ajiQ2bDBs8Q2+aNHJ//8aMj0mZz1zllwaCGOqfbGihsp80Tqq7ZxrEVra+VYOc1sAKj8d08egZgSK
	/LlMobM0aqMTh+2coE9apia74Zu0zS1AAfLJ5VkhVHWEDoDHasNhVHYFNNgtghTQpCuOAV4X98ibV
	qUt1lCFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSyu-00000001XMV-042F;
	Fri, 18 Dec 2026 08:06:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSye-00000001XDa-1zVg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:06:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7DC05455FF
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC1C1F00AEA
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581167;
	bh=Ck0fHRm5GoQgyz4Gc8Z7S5VnZRsl35UdM2goYJvA+Z8=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=DgUMbo8/WDsoyn6RXvTCFGe7AYS8qnNwGbIXerypXtLrTV+Skzbfv5pZE+1Zl6ocx
	 o7rtVpm88qTGH3ug19bkpdx4juNWp8WafF6945gOpZOw3CWx0/FrnK98xTVF96tvMT
	 cNFTOjCd1KQzgEEgXAatMbnmlqWzJ+AgmqrM+XvEhJmZny+PXEJEPp2iRQD02f4WKQ
	 Le1/D3ppVGWD0iZzrOKBJOZUlBeD4IRIUyzx4nBtcTkYMyh2RARSaFoJSMjigTliLz
	 JRAOoOnphOpPACcCPtjPD/IyQaQbrgHufH0jwK/nl9RE5j0TPW2hQvTVuP0z9/tNe4
	 bLyw7Z13vQuDw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso15523301fa.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:06:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGD8AAgJinKru7fYIisSIYHWmUXbRx3Jo0/vA/TPEvW8WnmcBHMqkQwQ5uwgkt14imdWIyfYUWczfZmdMKKC+oJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEejXr107/GGHJkgA+b2NvCl/UYwy/bPXQNXhIn32iBZ5fsLQyU
	wI4JXXQFvdllTRsSl5+B1HqxmJMPFHavlAFg0yvhex5CAjzk4VCa87oi4m9FmxuiaVd0o2TPo9P
	r5yv/kwVU0ZIzhMyUCyroiTNviRBgKtA=
X-Received: by 2002:a05:6512:1195:b0:5c3:7f98:6dc3 with SMTP id
 2adb3069b0e04-5c55ac86c52mr1069258e87.36.1797581165699; Fri, 18 Dec 2026
 00:06:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org> <20261218-thundering-automatic-sheep-e2ae79@quoll>
 <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com> <b9c4d3136f9e2d5e426f997c6987ec84d89ce222.camel@d-silva.org>
In-Reply-To: <b9c4d3136f9e2d5e426f997c6987ec84d89ce222.camel@d-silva.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 16:05:51 +0800
X-Gmail-Original-Message-ID: <CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com>
X-Gm-Features: Aa3M54r0PVzqBHIaEMu_A4jGZhetp9ngx0HV3mSywULhLROmW_-ztpBFheNifrY
Message-ID: <CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 3:49=E2=80=AFPM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> On Fri, 2026-12-18 at 14:52 +0800, Chen-Yu Tsai wrote:
> > On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kerne=
l.org> wrote:
> > >
> > >
> > > On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > > > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI =
host
> > > > controllers.
> > > >
> > > > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > > > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 =
MBUS
> > > > DMA) and two resets. The OHCI controller requires four clocks and o=
ne
> > > > reset.
> > > >
> > > > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > > > ---
> > > >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++=
++++
> > > >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++=
++
> > > >  2 files changed, 149 insertions(+)
> > > >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner=
,sun60i-a733-ehci.yaml
> > > >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner=
,sun60i-a733-ohci.yaml
> > > >
> > >
> > > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.co=
m>
> >
> > Rob was saying that the MSI-lite clock probably should be an interconne=
ct
> > or power domain provider. I would agree. The clock does not feed this
> > peripheral directly.
> >
> >
> > ChenYu
>
> Agreed, this will affect a number of peripherals.
>
> I asked Rob on the GMAC thread [1] how best to model the shared MSI-Lite
> blocks (affecting A733 GMAC0, USB 2.0, and USB 3.0), but have not had a
> reply yet. I also saw your note on the CCU thread [2].
>
> Which DT representation vould you recommend for MSI-Lite0 and
> MSI-Lite2?
>
> 1. A "simple-pm-bus" node wrapping the masters behind each MSI-Lite
>    block and holding its MBUS/AHB clocks.

simple-pm-bus is probably not the right one, since the bus view is only
for the AHB side. Plus we also have peripherals like the GMAC that sit
behind the MSI-Lite but have a dedicated MBUS (NSI) gate.

And then we have peripherals not behind the MSI-Lite, but whose address
is in between two peripherals that are. The whole design is just weird.

> 2. A power-domain provider node per MSI-Lite block (managing the MBUS
>    clock via pm_clk / genpd), referenced via "power-domains" from each
>    master (ehci0/1, ohci0/1, dwc3, gmac0).
>
> 3. An interconnect provider for MSI-Lite (and NSI), referenced via
>    "interconnects".

The NSI is definitely the interconnect provider. The MSI-Lite is a bit
iffy, partially because it covers both the AHB side and the MBUS side.
Also we don't have any information about the actual MSI-Lite bridge.

So a power-domain provider covering the MBUS side (with the AHB side
covered by proper clock parents) is probably the better compromise.
We'd have a small stub driver that enables the clock (since there's
no information about any other registers to poke).

> Also, following your comment on the CCU thread about AHB bus gates:
> should bus-ehci0/1, bus-ohci0/1, and bus-otg be reparented under
> ahb-usb-sys in ccu-sun60i-a733.c instead of listing ahb-usb-sys in the
> EHCI/OHCI nodes?

Yes.

I had my coding agent try to come up with a system bus diagram and fixes
for the clock parents, but I haven't reviewed it yet. You can send your
patches and I'll check them against the diagrams in the user manual and
my agent's output.


Thanks
ChenYu

> Once we agree on the structure, I will align the USB 2.0, USB 3.0, and
> GMAC series to match.
> [1] https://lore.kernel.org/r/20261211221313.1154022-1-alastair@d-silva.o=
rg
> [2] https://lore.kernel.org/r/CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukP=
LoWHeiWg@mail.gmail.com
>
> Cheers,
>
> --
> Alastair D'Silva
>

