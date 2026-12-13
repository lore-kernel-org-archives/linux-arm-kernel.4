Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA33606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MjUAiQD1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/ZkL5Gd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=diH08UdsH/tKoGNE7ru3lef1i3ExiAJTcJUMYNoxSCI=; b=MjUAiQD1sgW9fATswYtmytk3y9
	my/SpGhIRW/Q8XC4RoPRsmBov5JPqwvnauhXSTT3bK4jx/8QaOtV9r+DO6QKIEs7iT4DS5a/d/z6S
	DmxPcvh1roPkruugGa8XPZovTPuq0XagdjGCUh72/aTHdYTQte/WmzjE2p9Hi1JbNXBACTpDmvTR9
	wgTjlRGV3gVEdFFJ1+yN4bOgDrgsfZtWZDfz3+a2GmDYdUznveBJsUvjkg4Bt2vcdmZOH4+ZnEUf1
	yXlLMBku4kXnmYE/CPBL9etnAMCBLu7cnG3q1NVfITUAmJwChpl3X1F/hvn4hnOo9Kbd8iYkkAldc
	6fw1DHtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcheN-00000004fyp-0xue;
	Sun, 13 Dec 2026 11:21:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcheL-00000004fyV-198d
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:21:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 605DB44E6A
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 11:21:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E7A1F01563
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 11:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160912;
	bh=diH08UdsH/tKoGNE7ru3lef1i3ExiAJTcJUMYNoxSCI=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=i/ZkL5GdYUYKscbPX/YFhXtFTmZiu/yKuIv/3aEtHhfHwX+57U6I2jh9SXVlxD6Mn
	 yvHoqHny2ZsSSsGVVjHl+FdnUWY4jIg7Yvj44lLyoGihntbrUA9WzgBFiNdD5OTUpJ
	 1gvWiokqsXEbF17QKb1HVPlJnda1bKfIvxR0797SOFJ9DiXwowfnbw+6ETFHoLBNg1
	 cSwjsqGCKvN8pvnHvFdExzaUIeWd4UtCeXcnpGmyDv+ZVyH79iCsUbHpgbvPKOxURL
	 CDGP6UmCM2ZKKv8KpgP87w1RG6FjvYAYz/l1fKUg2ADN4U94uLgQVeoTf8Pw2sd5Yc
	 SkxOChHj7IuVw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so19211871fa.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:21:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZJtdUGIofrQ17fqB8+OCT5tYlSQS5cvalAtN242gqjcz/MHMoarekTonz+aRtTcIm+Uv7OYF81K3USpWW8MA3@lists.infradead.org
X-Gm-Message-State: AB4q+uF3WPlEIlf78KWxe+T8xZpVh3YVWgoIyiEP7ZdYsBDQSmtCGOv/
	yL0BCg8NNgwW397R66PdwbECuROjKZOTWQeBrH8Cl9UHzKwv/MNWwwpKPxYbgz8V9ZxRay1wxgq
	9igY6JuLiyrlZOuNigdlyzO/P9Bat/Mo=
X-Received: by 2002:a05:651c:1549:b0:3ae:2975:a195 with SMTP id
 38308e7fff4ca-3b417f8f194mr9737611fa.23.1797160910244; Sun, 13 Dec 2026
 03:21:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-a733-clk-v7-0-db7c5451ffa2@pigmoral.tech>
 <20261112-a733-clk-v7-7-db7c5451ffa2@pigmoral.tech> <20261125115320.3692954-1-alastair@d-silva.org>
 <awroPiqKWB6Wl7yE@makrotopia.org>
In-Reply-To: <awroPiqKWB6Wl7yE@makrotopia.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 19:21:34 +0800
X-Gmail-Original-Message-ID: <CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukPLoWHeiWg@mail.gmail.com>
X-Gm-Features: Aa3M54r69IF2vEpJQzsSt_v_SaZP66_hPbTbQ_vnRVBX55TobvEawdOnXZYn_rY
Message-ID: <CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukPLoWHeiWg@mail.gmail.com>
Subject: Re: [PATCH v7 7/8] clk: sunxi-ng: a733: Add bus clock gates
To: Daniel Golle <daniel@makrotopia.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>, linux-clk@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Enzo Adriano <enzo.adriano.code@gmail.com>, Norman Herms <dockseed@proton.me>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 10:42=E2=80=AFPM Daniel Golle <daniel@makrotopia.or=
g> wrote:
>
> Hi Alastair,
>
> On Wed, Nov 25, 2026 at 10:53:20PM +1100, Alastair D'Silva wrote:
> > While bringing up GMAC0 on the OrangePi 4 Pro with this v7 CCU series,
> > link-up and DMA broke as soon as clk_disable_unused() ran.
> >
> > ahb-msi-lite0 (0x5c0, BIT(16)) and mbus-msi-lite0 (0x5e0, BIT(29)) gate
> > the shared MSI-Lite0 bus fabric used by GMAC0 and other masters, wherea=
s
> > bus-msi-lite0 is only its register configuration clock. Referencing
> > ahb-msi-lite0 and mbus-msi-lite0 only in gmac0 does not model the
> > shared fabric, and gating them off breaks GMAC0 DMA.
> >
> > Could you please mark ahb_msi_lite0_clk and mbus_msi_lite0_clk with
> > CLK_IS_CRITICAL, matching ahb_store_clk and mbus_store_clk in this
> > driver?
>
> I see the same on the Orange Pi 4 Pro, but I would rather not make
> these two gates critical.
>
> A gate in front of a shared fabric is still a gate that each master
> behind it depends on, and the clock framework already handles sharing:
> every master that needs the fabric lists the gates, and they stay
> enabled as long as one of them is in use. The A733 USB hosts are in the
> same position with mbus-msi-lite2, which both EHCI/OHCI pairs and the
> DWC3 controller need, and listing it in those nodes is enough there.
>
> Which masters other than GMAC0 sit behind MSI-Lite0 is not documented.
> The vendor CCU marks both gates CLK_IGNORE_UNUSED, and no node in the
> vendor device tree names them, so the BSP does not tell us either.
> CLK_IS_CRITICAL would keep the fabric clocked on every A733 system,
> including those without Ethernet, and the next master that turns out
> to need it would work by accident, with nothing in its node saying so.

As Norman mentioned, the user manual does have a diagram showing how
things are organized.

For the AHB clocks, it would make sense to change the parents of the
individual peripheral bus gates to match the diagram.

For the MBUS clocks, if the peripheral doesn't have an individual mbus
gate, we might have to model the MSI-LITEx block as a clock (power)
domain provider, or as an interconnect? But then we'd also need the NSI.


ChenYu

> So I would suggest letting the A733 GMAC binding take ahb-msi-lite0 and
> mbus-msi-lite0 as two additional clocks, with GMAC0 in the dtsi
> referencing them and the glue driver enabling them, in place of a CCU
> change. Any other master found to depend on MSI-Lite0 can then list
> the same gates. As you plan to rebase the Orange Pi 4 Pro Ethernet
> support on Jerome's GMAC210 series, I will raise the binding side in
> that thread.
>
> For transparency: an LLM coding assistant helped with the analysis and
> with drafting this reply.
>
> Cheers,
> Daniel

