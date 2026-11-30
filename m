Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3136606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u+wMrWnK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRC8MS0Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AMtdlZ0wxrYUBJ/X+sNIqLwOWXULMmyayNzuHTWnKio=; b=u+wMrWnKbQLoHO
	ZyzSTXflJtr/Cbqt5x8BSc+jv8fjQ9UHSS5VX1jstvHMlb3SSWaOPQYRPDzJ+aLfAV8M0zQpbDp6V
	LFP3a5lT7VKXrzimOdTbOTzZCFShtG9KjYXExHMpddtb0t3DZY6QW5uXqLqB+xf/xg7TqdsiAeMii
	rT4o2VLW5WrHrkfB6iYrbKk84qjvFocXGGqEmQ0b0fqva1z8G0t0m+/L8sTQhdZCGYYNdsJJs5oKw
	8iV2//i8sAVD+VBl4YrZXEP42h6dDLQ/I5qkkAYp1V35T4bWymqYcOCclsU/FbaHnznKpc4z4Sjox
	p4ytpg47eQG+ZmCjOHbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY93Z-00000005tEH-0PdB;
	Mon, 30 Nov 2026 21:37:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY93X-00000005tDL-0N9V
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:37:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53B84622E3
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:37:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69041F0089C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074621;
	bh=AMtdlZ0wxrYUBJ/X+sNIqLwOWXULMmyayNzuHTWnKio=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gRC8MS0QQ37rnRCELyoMIXy/PSh7LEsyi8c8ZaP7l8Y50g60MlwNc0DHecms9PSXs
	 pYXHsjN9BM87Tw9NysZlqSjBnkRyp9KH5blMxPL/JCNo6fLQEGSZEMdDt76BicgVv8
	 84E3VDPKdTO14NtRT+5I0pnANtWP7iaxmPSHsuELj1UvjQK4hGrIwgEZyU+tdOqZJW
	 UbF7jlFe6dtVc7OiDac1Uixa6iiSm0fjWOckA5VziaI59UXPUXKLlncSJg4nHeS8Dz
	 kEnK3f9v1YGuBX9Ue2nqyNIjqZZ3clHHMtvwWvR7xSyIXMJeRQgfqkZVBPWUrvybYe
	 C7nn1Bax/QCUA==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so10494695e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:37:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/9zpHgN4cWJGIxhpKcPsua18r8ujWIWr2lE6bFdHd5de0vYvq59SnLDnXCSJGdjFv3y3dYMzyaYXkfGka6Jz5@lists.infradead.org
X-Gm-Message-State: APuU4Z9pQJnXeA6O2F1+iAE0MvYwutWOaMarbuf0nNvesKvoMFkA6+uk
	DszRDpwqtwnwCToicDdlypkRi+/1Xnj7yuVc42QJoeib+OsOtzHVgagSJSQeh6oby7iu6lPo2w7
	m5v608jczVsyzfVeHYj5OE80NUps1bhs=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id
 2adb3069b0e04-5c338ba9530mr4006141e87.13.1796074620489; Mon, 30 Nov 2026
 13:37:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120201540.672016-1-jonas@kwiboo.se>
In-Reply-To: <20261120201540.672016-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:36:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
X-Gm-Features: Aa3M54rkS_GK5QFtf01kTFUrcT71d2PIplnUBMiO8Hr6CFZi31zHNqDA1VZkKL8
Message-ID: <CAD++jLn4ogAGzYumD151a7sMK=bg+_x1o=Qgaq9_=4vg_s8REA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: rockchip: Fix RK3506 pinctrl support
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

On Fri, Nov 20, 2026 at 9:16=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wro=
te:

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
> Reviewed-by: Heiko Stuebner <heiko@sntech.de>

Took out v1 and put in this v2 for fixes instead.

Yours,
Linus Walleij

