Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F531606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsAsh6Bt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqCOETol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5SFQMGZzYN7D2xeeiilBamcDGxgnaf09cnMXs+0apy0=; b=PsAsh6BtABAjuS9XNLfl0AoM0H
	fJCw/fauvmuLREjPUyMxB8/Xtuqkb2x5wELWfK9SQsvPxAUuENV7BzMlyZ8J4OCEJvBz/ZjMXbYjB
	M4cJIwt+8z8WjnwHwj7DFjKub5Bao+PS+4rNhrZiX/QbZ71ku79AVfXpFqOOb7nKHwbJCJc6+VMpL
	l3JB+ynJGw/cduWwGFIxUsWWe1JOcKD8VZQAyChEcldvUOJTUtMEdhJASieBzk/IVziQL5lw5sKKF
	cGAJfuatMlN/WxyumPW/md1WxU2M1rHmSoRVCw2K6cbF0avgZ1M/ynmmQJ+xbepus7uTO26K5RcsX
	kCFF5A4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Cw-0000000G86t-0YdF;
	Thu, 17 Dec 2026 08:51:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Cv-0000000G86J-0mCY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:51:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C5E345F42
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF611F01573
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497484;
	bh=5SFQMGZzYN7D2xeeiilBamcDGxgnaf09cnMXs+0apy0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=jqCOETol1Ow5n+mWY/xrE+GOksUtsK1Y3VHYjslpmrEAGR/H3gZ3VrwCckhxQdfuz
	 tsNKyWCAq/4XOCIEUUBmtPbE2ekcS1Q+Nx0Jum3H3JMEeCcbPnSAwAn2RYpK94j5Ob
	 TgutprxaONeNis8KZRLtJw01KQV1xj/GYZdALdcUNwGvxfOabc51aP0RFZVWAIcpm7
	 ELTlozyoMJPSM90aCDNA1xYmEhqBPTcY+G1VbxEJSyXENh7GEuTW04j7t0+fQ2mG1u
	 wh2m1YZV66LJ4l85A5xAMQi5QveMKNZZJjU9m0z/6tEouHvEW0qdsHRtN0pICRxSVj
	 jL1GlW76WwRXA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so5083661fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 00:51:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZY3n0mGCKpQNs0iOJgVOHfvL7dbTnT+a/qNeYL9INMXUiW+0DyHl2wt8qML3qe0HTfFDiaeMTztTnvladZHZw@lists.infradead.org
X-Gm-Message-State: AB4q+uEt3NZI9dPAd29ieLGrcMqhfrvDiNX/wW18TpVa6GwbzJprsfrw
	Lt5fexCgPiUAb39c0gPwpPlYWMrpy2K9E98AyiJxrglXk6ifXcALlnC6V3wKevgrK4rskpcmefW
	/0FX5qTVZix9U1qutyoNAbcT8h+A/RNg=
X-Received: by 2002:a2e:bd12:0:b0:3ab:4f5e:3edc with SMTP id
 38308e7fff4ca-3bba59e1707mr2892551fa.15.1797497482547; Thu, 17 Dec 2026
 00:51:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 16:51:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
X-Gm-Features: Aa3M54oLKLEgHS53DWAUx12JB4bbFrErJcM6eJ_uaCjz-QK9Zn8b4dRfVftoahg
Message-ID: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 4:40=E2=80=AFPM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
> CPR register: it reads 0. The port type is then not fixed, so
> autoconfig() runs and detects a 16550A with a 16 byte FIFO.
>
> Give a fixed CPR value for these UARTs. From the T113-S3 manual and
> from register reads on a T113-S3:
>
> - UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
>   covers all of them, so use 64.

Won't this affect FIFO trigger threshold calculation?

I think this is one case where we do want the "fifo-size" property
in the DT.

> - The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
> - USR, TFL and RFL are there.
> - There are no shadow registers.
>
> The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
> mode at a low baud rate, on all UARTs but UART3.
>
> Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
> The other UARTs have no flow control pins, so the AFCE bit is unused
> there.
>
> The port is now a 16550A with a 64 byte FIFO, auto flow control and
> IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
> also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
> with a GPIO DE line now drops DE at the end of a frame. The generic
> fix for that is in [1].
>
> With the FIFO size known at probe, the driver also sets up DMA for
> these UARTs, as their nodes have the dmas property. The burst is 16.
> The console still doesn't use DMA.
>
> Measured and tested on a T113-S3 board only.
>
> Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnuc=
ci@gmail.com [1]
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/=
8250_dw.c
> index 38130521534fb..5795ff0cfaf9b 100644
> --- a/drivers/tty/serial/8250/8250_dw.c
> +++ b/drivers/tty/serial/8250/8250_dw.c
> @@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octe=
on_3860_data =3D {
>         .quirks =3D DW_UART_QUIRK_OCTEON,
>  };
>
> +/*
> + * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
> + * 256 bytes: use 64 for all of them.
> + */
> +static const struct dw8250_platform_data dw8250_allwinner_d1_data =3D {
> +       .usr_reg =3D DW_UART_USR,
> +       .cpr_value =3D FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
> +                    DW_UART_CPR_AFCE_MODE |
> +                    DW_UART_CPR_THRE_MODE |
> +                    DW_UART_CPR_SIR_MODE |
> +                    DW_UART_CPR_ADDITIONAL_FEATURES |
> +                    DW_UART_CPR_FIFO_STAT |
> +                    DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
> +       .quirks =3D DW_UART_QUIRK_CPR_VALUE,
> +};
> +
>  static const struct dw8250_platform_data dw8250_armada_38x_data =3D {
>         .usr_reg =3D DW_UART_USR,
>         .quirks =3D DW_UART_QUIRK_ARMADA_38X,
> @@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54=
 =3D {
>
>  static const struct of_device_id dw8250_of_match[] =3D {
>         { .compatible =3D "snps,dw-apb-uart", .data =3D &dw8250_dw_apb },
> +       { .compatible =3D "allwinner,sun20i-d1-uart", .data =3D &dw8250_a=
llwinner_d1_data },
>         { .compatible =3D "ambarella,cv75-uart", .data =3D &dw8250_ambare=
lla_cv75_data },
>         { .compatible =3D "cavium,octeon-3860-uart", .data =3D &dw8250_oc=
teon_3860_data },
>         { .compatible =3D "marvell,armada-38x-uart", .data =3D &dw8250_ar=
mada_38x_data },
> --
> 2.53.0
>

