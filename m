Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E1B606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wo4HZhEt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=; b=Wo4HZhEtJwjKOv
	hfLWXR2CO7EyzlDsSeF9zxqZpyjYYmzKj/w9DTtwLpatiKnd6moZBjqfizhKJa5DyyyoU3hcHMjkr
	LGyHlrlBwP6UGm1csg0QwtO74hDgjFCGr7qYLc89xBXKspsl4r9u10BnrclSOGYJF1qHAokNk6XpK
	Pa3hsycAteBphbj9/Oj+ZyXxXK/fTsKvbrHghch6LYgQw+BfFRdM/FjQ8xxjL91jP9xDH/qjcXw4i
	dU/+FP8turS2jnnNoVEUBR1fJFf+hq1yrRJvtD5E2k05ID4/n38vA6xhAP3Y7hKKmWxhp0bEPMajh
	vPzeKP3iSD/9NNVBA+cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblXc-0000000GfrF-1mHq;
	Thu, 10 Dec 2026 21:19:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblXa-0000000Gfqw-45XK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:19:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D216414EC
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510BD1F00A06
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937542;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nNFsn4XzrqYj7OLZwTiVn5QBNrrQqSHorZiFGr1Qg6gr/pgTNFm1FakAlJ5+hBGrA
	 4dmfeEqPaAcNj9gnMdZoGyMflCOC/FmAb/0A/UXbZhv8zizUiYaRkjB5upAyv9xW4V
	 v4JBEWfAm8kbWnK7Zz3io1w0ZJcvIfZ7eVbx1S7KgS2m4xWRoPcqaiSF/HT4vuOjmt
	 TMhgfouhECg/cNJCSavUvfCASihtWo8+ers1MOomAtxghUhoQCE72dGYFWfkXCpXSI
	 rSBM+XO8Jo0/3jX2YU/ynF7dXRrbBxpuVrtpLn4H0twK310nFq9cSWPDv+UFs77Dr4
	 2U9uDFBVtgETw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so2797821fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFCso2sqG3IHELWzymUb3LKt1qwdLPn0T4NbMhlcHqL/eZZkJiw1/6if1/mnv08esUNdnjNer9PiR65E2GaLG7d@lists.infradead.org
X-Gm-Message-State: AB4q+uGa0GdspdzRsYrtaqXQhvGeWusJQdWj4urOzp25CgKiEXnWOXml
	6GoVviZvH0UW+SsNGZ9PH4scgo4v/L0lKCkR74k5+VpMM29ATCQZOgjMco0lQ5l1Lr9o/+z/TFK
	w5t4SZcmNHmVJvx/6A9ZChP4fpnq6rZM=
X-Received: by 2002:a05:6512:3f14:b0:5c1:c192:8f0 with SMTP id
 2adb3069b0e04-5c5054ad111mr125282e87.4.1796937541058; Thu, 10 Dec 2026
 13:19:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-5-lee@kernel.org>
In-Reply-To: <20261208143729.732005-5-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:18:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
X-Gm-Features: Aa3M54onWH-PJmYA3BF_fIBN02skdbYshcwDTxtaOv7H2eBZDpvmEjnSUG1YoMM
Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] gpio: rockchip: Unregister gpiochip on pin-range
 lookup errors
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Jianqun Xu <jay.xu@rock-chips.com>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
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

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
> fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
> directly when the parent pinctrl node or device cannot be found,
> skipping the fail label that calls gpiochip_remove().
>
> Jump to the fail label on both error paths so the GPIO chip is properly
> unregistered on probe failure.
>
> Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
> Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c2=
7a1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

