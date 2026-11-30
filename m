Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCwfGqG4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVwZD+nQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jm1tv6PoSdmn9yQ70InV8birvVhBjDEsq45D6VeEOQw=; b=lCwfGqG4+vjkbV
	6noivQzGupiZ+ffcM9aW/bzaXIwMJIXgoRPhF5Kfv6uXntjSHEf6FNEI5JRZLaAdAY1TYeIzRwG87
	7JFjKN4fNefhXkdpj1OLbbQ4jLELaGQmzcSXktKc3O6aQz+xXTabxwCbT8z0iRy9w7bgu1bPY0hLk
	TvyNUBcqYEr49hCAmgBMt+b+K7syIY0rjrmIZXrtMhEyWxYNCC8ijs8VMpJP/VS5HmMw3N+ydMHHU
	5Wdv1PGW9fjmhoFAlJ6+LSFLoqiVl1Qlvb0bi8x9qPhNQqicneL14AlNzFf9ZCm0o72cO8m3n/SoU
	IhC4xiRI+WJGsy1rMWVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8k8-00000005qvh-2V7S;
	Mon, 30 Nov 2026 21:17:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8k7-00000005qvQ-43QZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:17:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 123A861438
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8901F0089B
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073418;
	bh=jm1tv6PoSdmn9yQ70InV8birvVhBjDEsq45D6VeEOQw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WVwZD+nQ+68KZmY6RhDk4bEQZLUJAFk8Jh4h3T54rxhz69rIDpQeYh9o2F/f+mhZL
	 oqr6eeHraY2eOxwB281IS6RGeSpFU7a8unDtFDVprofTNnwD0Sg/6k7eNGjqBjtXpG
	 7CF02DhQ1PKtAAmzk6X/YZne4TMZvItGuJGoyV9KqIP0vifruJw2XyPD1R1HkA2zNz
	 C3WH4AtGuzicjnz++Zx1DZh7LAZi2DwLr2yT0o39ljV0ewKeDWiVSvcWMdklNFKrVD
	 do49vIMvk6iwNzZxuzndFY//5UtbC6LydIqDb4C8E6jGApb+LXZngRG0rUTQAXEE1A
	 VBXll11SALA0w==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so10718707e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:16:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjRpAcVe1OtgyQZQpGhES2M5freIXvhYd3m4OxvrKwHmfQfZ930xaV75oOhfMFYvcvBRv7PePx752r3wl+Y3aZ@lists.infradead.org
X-Gm-Message-State: APuU4Z8T77GyJuUDZtIRdoBnqDmXEOM87EdfwEtMdnlvFLdvgiY3/eXR
	HoD8QFeSc4tCGE3bsAT1NkXf+pW6v7NR727AAgl3p3Gyt66EXFGwoiTWoWFCd3X9wOYvNpEjkXS
	74rId0HJ1j5fRpg1++pCOXmvUhw0QGuo=
X-Received: by 2002:a05:6512:85c7:20b0:5c0:ca1:46c3 with SMTP id
 2adb3069b0e04-5c1bc7d205cmr6451851e87.22.1796073417527; Mon, 30 Nov 2026
 13:16:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119211739.566874-1-jonas@kwiboo.se>
In-Reply-To: <20261119211739.566874-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:16:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
X-Gm-Features: Aa3M54p5wwqOfqXXuebJd1DJbFA7v2iTksMozbfr0WFxRJyjLTy8nRae7wGYhNI
Message-ID: <CAD++jLngMkvCib80nc6VUdNFp6b44TAQNaAg_9aOWjChCNSNOQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix RK3506 pinctrl support
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, 
	linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 10:17=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wr=
ote:

> The pinctrl driver added in commit dbd2317d7b9f ("pinctrl: rockchip:
> Add rk3506 pinctrl support") depends on a rockchip,ioc1 property not
> documented in dt-bindings to work, i.e. it expects the pinctrl node to
> look something like following:
>
>   pinctrl {
>         rockchip,pmu =3D <&gpio0_ioc>;
>         rockchip,ioc1 =3D <&gpio1_ioc>;
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 { };
>         gpio1 { };
>         gpio2 { };
>   };
>
> With the commit 63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl
> support") the driver gained support for using GPIO bank referenced IO
> control register blocks using the rockchip,grf phandle of the bank node.
>
> Change the driver to work with dt-bindings documented nodes and
> properties, i.e. something like:
>
>   pinctrl {
>         rockchip,grf =3D <&gpio234_ioc>;
>
>         gpio0 {
>                 rockchip,grf =3D <&gpio0_ioc>;
>         };
>         gpio1 {
>                 rockchip,grf =3D <&gpio1_ioc>;
>         };
>         gpio2 { };
>   };
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>

Patch applied for fixes!

Thanks Jonas.

Yours,
Linus Walleij

