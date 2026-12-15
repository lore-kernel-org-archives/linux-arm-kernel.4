Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E94D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DppkByMZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/LBimF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yy4tkluEA7h+pf60h4rmUTuKbexdNykwWQ1Cw82W4QE=; b=DppkByMZPW9MzOptrosZKAT80V
	Ad3ZtNVOGDWj7QFvpwepYABBYxSpvF4j4zhjBdJMUD9fE1ssuM1w2tdEKMyLpc+JHAtl1x008se58
	iq9v3/k4S6lRz2mEUSMbODXfhSotZ+gCSlh9Now+fxB+AjUSUFDI1ZTHAg8oNFQcxN0F8GW74adEf
	M77ZHPwlmuVhRmorjzGj/txp9ziNbXNbY9CqJ8Gcve/ogwIyLsrbRvRgwVBkV3Hz8rC1ACeeKa4Q6
	Idqv4v+mSYCHwrhdDOzvEcul2UOKmFeVGN/SqVDSfLG3dTpTP3FCP5ZdeNJGMS1rB8TOPtCmNVSXo
	cxE09KNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQcz-0000000AJxE-03Wi;
	Tue, 15 Dec 2026 11:23:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQcx-0000000AJwo-1Zyu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:23:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0B4B451DA
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80031F0156D
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333806;
	bh=yy4tkluEA7h+pf60h4rmUTuKbexdNykwWQ1Cw82W4QE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=B/LBimF2Tm6KSq67u1Hv9o+mfzrAKf4LzSItaBqouzsyzsUnrYi2EhR1Fbsy+N+0e
	 zWdH5CchhTJ3TFCL3ngYrdz8C7CAFvO1rcjP6HLqKVpXz/0CU+ZjdvyrmjnAuMKi/y
	 JAh2r3PdOAsj+dvoxyBPCu17G6qmT3W5HHsJAghoA+f8Iq5sT+zcIB6sgSg3t7muV7
	 KNYSz4O8OmpAwFCZiN4dMjuFVfsWLQFOnziVIO+SDdG7QAe6jQfXo9xxp2zyNy5bHz
	 bfnTAmzFToiu37pV0WAKMQvgCidUn/nX2oLfn51ce+SVbsdY6l0gB48ghNACMkzJZ3
	 irTffUHBYUxUQ==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so6060721fa.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:23:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5r85YvL3noGa7ZZuGkrPdCzAY4V2EcWla3/3A614JsMzmaT+yYwiuZUy+W6GUjiEz9vPdektn7SLjqfor+y0l@lists.infradead.org
X-Gm-Message-State: AB4q+uHRYhA5R+sk0TPONJs6a6NradnV6KPgsI4QPvan6q0yGXmsl7F1
	xnLxYkCWhsPboylYOxHrLHvGB+FEGBpm97EkjIALPBIEwd0fBLvL1FBKhr+fcFuBxTV/5K9MquW
	+5HWHhfLVDFA54lNMNlaZoAg9u5tJlEM=
X-Received: by 2002:a05:651c:1468:b0:3ae:6450:ba8a with SMTP id
 38308e7fff4ca-3b4c208b6aamr23992291fa.10.1797333805081; Tue, 15 Dec 2026
 03:23:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
In-Reply-To: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:23:12 +0800
X-Gmail-Original-Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Gm-Features: Aa3M54rc_seKgWI3yTBM6FOHdrFp7D5gjOxcaI9c7sTJk5tWsxmYHZcTFjFtP0U
Message-ID: <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> Remove the DMA properties inherited from the SoC device tree
> to avoid unnecessary DMA setup for the designated serial console.
>
> UART2 is routed to the debug UART pins on the GPIO header of
> these boards and selected as the serial console via the
> stdout-path property in the chosen node.
>
> The 8250 driver deliberately disables DMA for kernel console
> ports, resulting in the following warning during boot on the
> ROCK 5T:
>
>   dw-apb-uart feb50000.serial: forbid DMA for kernel console

You are pushing the operating system's decision into the device tree.
Doesn't seem right.


ChenYu

> Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
> ---
> While UART2 is designated as the serial console in the board
> device tree, it can also be repurposed as a regular UART, in
> which case the DMA properties would need to be restored to
> make use of DMA.
>
> Is the designated use of UART2 sufficient justification for
> removing its DMA properties at board level, or should these
> resources remain described regardless of its intended use?
>
> Avoiding the warning requires the separately submitted 8250_dw
> patch [1], which is currently under review.
>
> Tested on the ROCK 5T with both patches applied.
>
> [1] https://lore.kernel.org/r/20261214-8250_dw-skip-undescribed-dma-v1-1-=
6557b6dd6617@pengutronix.de/
> ---
>  arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi b/ar=
ch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> index b8d90936fc20..44770b2b6b37 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi
> @@ -1013,6 +1013,12 @@ &u2phy3_host {
>         status =3D "okay";
>  };
>
> +&uart2 {
> +       /* Disable DMA for the default serial console */
> +       /delete-property/ dmas;
> +       /delete-property/ dma-names;
> +};
> +
>  &usbdp_phy0 {
>         mode-switch;
>         orientation-switch;
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261210-rock5x-remove-uart-from-console-87affcf4b125
>
> Best regards,
> --
> Freimut Diener <f.diener@pengutronix.de>
>
>

