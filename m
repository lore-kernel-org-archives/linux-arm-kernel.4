Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B505D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F0rmXfkZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwN2/U0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pn5PjOlr3ZZUidU1kBmZZy5UsvgHRkS1XkFyg+H1K3Q=; b=F0rmXfkZZ3SV98
	8anDTXCTt/8NThv3NLMnT/nnHDUE8M7ByVw8vaPNYM6lpNOdr2+EPsKdApvzPu4xFluGTw+/c26ji
	z2+eW59MzkIHCckh5Rah7LblLBPKBEgDKIvvj03TmpBEFY2Z8Dv0EtCfoE8N77Rci16bItklFhSVG
	kUr6h8VDwK9/6HWjJA9mqrEcKKU0X68ii4v83KjAVVtYXAK84bLwjpJzVMM0/UwQfyYpnIXGdv2n7
	WbShD6stPwUzVLEiOZzGx9BFj8ehMP6ZaR1TpDjPsnYl9MTcLPOiYdb3ydoHd35977Dvd7XQBG3Bs
	lKwnz5LVqlFKM2zqAynw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Kt-00000000lbq-236W;
	Fri, 11 Dec 2026 13:06:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Ks-00000000lbj-3jaz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:06:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F087D629A8
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D481F00A1C
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994413;
	bh=pn5PjOlr3ZZUidU1kBmZZy5UsvgHRkS1XkFyg+H1K3Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fwN2/U0QEZmwV8A+65oE7BXVYPKINQes2lRGZFFwt4qWCCkPWfBnMEA9+cPEu6S43
	 rgFWa5tSD5mLAPzU9tT4+KXhws+bLgEwiF8gf/Vhi7KUPsk5c71OG73dkkaBB4RUhE
	 Hz5DY5AeiSQKfMk9aOng3YH/8ktixm2Yyoc3Q89WZ5vzLdasZONpmIjKRWD8IMrJ5J
	 CVnGzniQvlNIK+qEjRRA2aPVhwrT6IsogLo1gwfwEXRoKwvqfRUr2sbjVJtEbvpWE4
	 Xk6haZnwHVqZKr4nnBSI76eyo86AWQR8u5AvNHjtJltfU5Yr1uCwM59VoWidjnZ6Cm
	 0X0T8tAX7FwkQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c344258d79so449807e87.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE235o2mMtiqDNugcbRT8bVmGZ9Uc/h5jk58JdRqJxRG/s5VSrR6p0Jx0k8XrPQko4JKKMljX29Y276l4yzI9k9@lists.infradead.org
X-Gm-Message-State: AB4q+uHKuqfbTw/kPipsxlCa+wK2JkuHkqQgOwzwgHl0TgurnYRe5zSP
	kyE52R3xc2t8R1Lykr4dBUSzGg72Ue9O7EPQcbdSUXCm0LhO2iLDOYjZwBtK/zMLUKAdLo/FkW4
	F+gdVIPU5wFeSkHSL6/8WjpCix9zp+Uo=
X-Received: by 2002:a05:6512:3d26:b0:5c3:98ac:329f with SMTP id
 2adb3069b0e04-5c50a84ad1bmr336660e87.0.1796994412466; Fri, 11 Dec 2026
 05:06:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211090257.3110337-1-alastair@d-silva.org>
In-Reply-To: <20261211090257.3110337-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:06:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLkxmt-S3oaZA9dY=WeAm6wrhe0pBD67xHg9Pwio5tQchQ@mail.gmail.com>
X-Gm-Features: Aa3M54oCBitlwbiPjXHsXWuxIQQDufbzUdLpiSbhJt_LhhgggSPpug-6ScFb57c
Message-ID: <CAD++jLkxmt-S3oaZA9dY=WeAm6wrhe0pBD67xHg9Pwio5tQchQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: use new disabled mux value on NCAT3 controllers
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> NCAT3 pin controllers (such as Allwinner A733) use 0xf
> (SUN4I_FUNC_DISABLED_NEW) as the reset pin mux value, matching NCAT2.
>
> sunxi_pinctrl_irq_request_resources() only checks
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT when selecting disabled_mux. On NCAT3,
> it compares against SUN4I_FUNC_DISABLED_OLD (0x7), leaves reset pins
> disabled, and fails gpiochip_lock_as_irq() with -ENODEV.
>
> Check SUNXI_PINCTRL_NCAT3_REG_LAYOUT alongside
> SUNXI_PINCTRL_NCAT2_REG_LAYOUT so reset pins switch to GPIO input
> before locking as IRQs.
>
> Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO regist=
er layout")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied for fixes.

Yours,
Linus Walleij

