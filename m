Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2B3606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QnkosrZh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8SIIPC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=; b=QnkosrZhZmnFuM
	/vyKI5oBweanwVasLf5i5gC4+W5e2cAr9CPQKYK/qbxbnbZfM5sTr15qxKZw3KA01qRUo8C4P8peC
	uqUax6SoZK2AMHPDkHWfeZcxpPmVJk+Mz0g6XLBzbkHABWY3/Y1zBt2YW0Y3pXxT4JQdA59huCfHT
	Ae/N2pB2EuA0l6gorh7rJnIQm7hlJVZSf7G3b8LyHv25FsYcvfXLJR8Fa04XXJHRZRiPsk63J/M1p
	+Ih7XuVeXhiQscAKlHN3gAGoF+M4X9PgLkcnTRUrbJVcy3I82xxARI5OLBnwdTeDPm/V8MW/K1ji7
	cGCOp09QdKnhzg9EgQRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbb-0000000F6R7-2pHb;
	Thu, 10 Dec 2026 12:50:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbb-0000000F6QU-0Sbx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91E92457A6
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664811F00A10
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907038;
	bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Sq8SIIPCKjjxnkWiBhVmKL2ztB+OH1u4gJ/Xo3GienA2nHjqvLT94WpKkpqpRfxiz
	 SMkHilE60WZSPYkO5wVt3hdFBgiccW6pRTZB3cnR5tc+p23BqN1yXNCf5edoNCyKdX
	 T5pfmnyDLTPewpRtPhPJMEj5yt1NXYvKhbnH1t/OqXEkDJJr86J0aruDA6aETZi/Qr
	 qqVJpTap3BSHyKAYOY8KFGasLQejHZNdNj+nZkiRBbRRwmWpz8NtXNGDDhJoNduM3O
	 iQXkKn7QdSBPBqVDzcJNIS4NzHIrgtNR7fpxtWlxHhvXY21wAtYhLux2LZS+vy/atH
	 uVZgfeIBw6RZw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso3525081fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:50:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuHPZ6M6bPqOZYQe6ADiWu4S9RVMD1AIoiC8RwlV3tAvWZzI66jVO6YqqHnFyxZStF6qaciRWUol5CPrKbtuKH@lists.infradead.org
X-Gm-Message-State: AB4q+uHx0y1nQalgsWoS16RksBRzKnH8AIwQtdIZvV6hpKur5stWupZ+
	RR0jUKtff0A7Ps14RcrlLn27OkTTpzgPWrRn+3Ps0fRBeWihlMHe/Cc9NceNIPV2OCWgkn0D8ct
	JLJCJzyHDlvDh7sDEJTC/z6150C7GS4Y=
X-Received: by 2002:a05:6512:3a87:b0:5c3:a767:375a with SMTP id
 2adb3069b0e04-5c3b4bbf542mr1714716e87.42.1796907037176; Thu, 10 Dec 2026
 04:50:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-4-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-4-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:50:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
X-Gm-Features: Aa3M54o0JMqyUNNXhgr_0GSKI7mY_kj7A_F0hAYBaIduv4HMA235MWpCAbfKhuo
Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
Subject: Re: [PATCH v4 03/13] pinctrl: berlin: enable module build support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> For Android GKI + vendor_dlkm deployments, where vendor-specific
> drivers must be kept separate from the GKI vmlinux and loaded as
> modules from the vendor partition, we need to enable module build
> support for berlin pinctrl drivers.
>
> To acchive this goal:
>
> 1.Use devm_* APIs to alloc memory, so that we don't need to care free whe=
n
> unloading.
>
> 2.Export two symbols which will be used by SoC pinctrl drivers.
>
> 3.Add MODULE_LICENSE and MODULE_DESCRIPTION
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Okay

> diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/ber=
lin.h
> index 7e7096842eda..8ff70d682593 100644
> --- a/drivers/pinctrl/berlin/berlin.h
> +++ b/drivers/pinctrl/berlin/berlin.h
> @@ -20,6 +20,8 @@ struct berlin_desc_group {
>         u16                             offset;
>         u8                              bit_width;
>         u8                              lsb;
> +       u16                             conf_offset;
> +       u8                              conf_bits;
>         struct berlin_desc_function     *functions;
>  };
>
> @@ -28,6 +30,19 @@ struct berlin_pinctrl_desc {
>         unsigned                        ngroups;
>  };
>
> +#define BERLIN_PINCTRLCONF_GROUP(_name, _offset, _width, _lsb,         \
> +               _conf_offset, _conf_bits, ...)                          \
> +       {                                                               \
> +               .name =3D _name,                                         =
 \
> +               .offset =3D _offset,                                     =
 \
> +               .bit_width =3D _width,                                   =
 \
> +               .lsb =3D _lsb,                                           =
 \
> +               .conf_offset =3D _conf_offset,                           =
 \
> +               .conf_bits =3D _conf_bits,                               =
 \
> +               .functions =3D (struct berlin_desc_function[]){          =
 \
> +                       __VA_ARGS__, { } },                             \
> +       }

What does this change have to do with the patch topic?

It should be a separate patch or merged into another patch
I think.

Also look into Sashiko's comments but seems to me to
be fixed later in the series.

Yours,
Linus Walleij

