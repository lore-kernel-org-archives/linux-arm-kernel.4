Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D20F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fWt0tZCM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsb0+7MH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zYoGilN9BQsddpp57Sszr61N/uBZCtMPUAh5K8oUIHs=; b=fWt0tZCMLrj3UG
	IXsWBUE7wU05Daw12oMoyjBjIXIKZy3yopGpgBRmpB/GfTC10di+8gJgGmTcF/guq8A2YPi3tGERO
	+zFgTaD8BM9/hel+3H1o9AhNuk174eYKWSTLcrffFd5iU1MtB2rMzjEl1K7wg09v9rcziSbx3weqB
	1ptx6fa17BUtdDJCC7efSplG5fQRi2VcLRZauXb0iaFCoyN2MXgaicksK6NqASkRe7knF2I9kyQvf
	RrlBlDfFphzQ14Km6QfgqApn6ZuL8XrCE2gmt9j1XRJDs4nLfpxKa4eneM3/AFeu3qNdc3ZjhT9zN
	jfwr3BrawpYwLVkJuFbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgj2m-0000000FDaV-0rKe;
	Thu, 24 Dec 2026 13:39:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgj2l-0000000FDaI-17De
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:39:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B21261D4F
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 13:39:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A911F000E4
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 13:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119582;
	bh=zYoGilN9BQsddpp57Sszr61N/uBZCtMPUAh5K8oUIHs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hsb0+7MHfjb3namtUpUZwETVL28xzhUefX4Og+bQ301RZTlvUimVPuxmjPypsqzNW
	 5HkpsRJtQEUV2la6vhVznVMsIWI6a5b4Mt3eYDQ4yDNDjMfymLDqisFQd7WNTXEIyc
	 H6bY/bXRrXmF5YR5Skc0qZYxhZ/z8bPINYLqCt30VeEupMr5n2Q1DgH8mv429eH/V1
	 R3dYDHYWVDSnXzDZj/P5sfEJwxnVA+bEiku1fGxdNCuVQdha0N51oH9GvmXNFV5ua9
	 yGUe+KEg4XWzr1HbrKv76427UTtYtiJF4sdLzOz+wapMzCkhEEP+bdLNfOHbnd1SkV
	 +PlA/pyiDt9Qw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59a1620ef2so459100366b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:39:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGbRs7En72YcEcNRKMTbclev94icAtNV1BhhcB9vBrFdQgJVu7wrQPBf1teR0nL4EgHx5AYYD5Swy7HYnwndBD@lists.infradead.org
X-Gm-Message-State: AB4q+uHpiDtia+xYf8hdnOOdv1EnaHBsY+tXbpUi6Hl46+3XIFB8I8RJ
	/fVhBOoMZOQ8KZZTP3k6Cg1JrLm/jsgDVfWusnoUGgFv3134fY11LGQKolz+O0kKsJk44n9iV9N
	R22qsCD7HKAsTKAlWgc4ou1H2uDOosA==
X-Received: by 2002:a17:907:a0c9:b0:c56:c2ac:cd22 with SMTP id
 a640c23a62f3a-c59ea7f915cmr609509466b.26.1798119580757; Thu, 24 Dec 2026
 05:39:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com>
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 24 Dec 2026 07:39:29 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
X-Gm-Features: Aa3M54oyx2v4YYleaat6aIA4WxEeG1QfXohs13i_w5RMytESSHA77mNohm-Gjv8
Message-ID: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:
>
> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
>
> v5 RESEND:
> - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
>   carry the V861 context
> - add Chen-Yu's ack on 3/3
>
> v5:
> - rebased on the pinctrl for-next branch (Andre), keeping the V861
>   irq_reg_base in 1/3 and its minItems: 1 in 2/3
> - 1/3: add Fixes tags and Andre's tags
>
> v4:
> - rebased on the pinctrl fixes branch, where the A733 no longer sets
>   irq_read_needs_mux
> - 1/3: only start counting the IRQ banks at -1, comment the A523 and
>   A733 maps, and explain both in the commit message (Andre)
> - 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
> - add the review and test tags
>
> v3 RESEND:
> - rebased on v7.4-rc1, no changes
> - add Rob's ack on 2/3
>
> v3:
> - apply irq_bank_map to the A733 register layout too (Sashiko)
>
> v2:
> - give the A523 and A733 an irq_bank_map, and drop the PA interrupt
>   from the binding and the A523 DT
>
> Pablo Mazzini (3):
>   pinctrl: sunxi: dt: number the IRQ banks from the first one that has
>     IRQs
>   dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
>   arm64: dts: allwinner: a523: drop the PA GPIO interrupt
>
>  .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
>  drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
>  drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
>  drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
>  6 files changed, 21 insertions(+), 13 deletions(-)

There's warnings in linux-next related to this or something else that went =
in:

      4 (allwinner,sun55i-a523-pinctrl): interrupts:
[[0,69,4],[0,71,4],[0,73,4],[0,75,4],[0,77,4],[0,79,4],[0,81,4],[0,83,4],[0=
,85,4],[0,140,4]]
has less than 11 items
      3 (allwinner,sun60i-a733-pinctrl): interrupts:
[[0,69,4,0],[0,71,4,0],[0,73,4,0],[0,75,4,0],[0,77,4,0],[0,79,4,0],[0,81,4,=
0],[0,83,4,0],[0,85,4,0],[0,87,4,0]]
has less than 11 items

Please investigate and fix.

Rob

