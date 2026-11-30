Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD47606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kj/Em75R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WY/08pFN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bFx6h8Rjprqhgw83RX8VUV6ZsU98kgIjwybUbpJSUjM=; b=Kj/Em75RNiNfdS
	xJjEWck39XaSzJiYFw2rYbyUifhQ36eA5KZgcn1E0wZ3rLEMeu3t5HFq+EB4CANG7GDRuahKL/AR5
	nbOsPXxGNDr1qlkaMKebOF4KR9bU6jevew6etjVfGnBp8zr8sYKDZkBxlSj1Y+MEMH7x8ynxrKkDh
	cMGNZHvnWSKBSyLuVOmibxIkvjIIfX+pL0KVAglA2zISfwdfWMepxuDw02bT1Hct7SWEYKel8jXs6
	pfkRkzUMJYpeYTCTwQXIKyzoljUQcsQ+vgtZ36d/q9N4orI6Wbr16hHC2Kmk6tabQjEA7i1tBHoW+
	h7jZ2UgCwIqum/zyXz7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY94Q-00000005tOb-1slW;
	Mon, 30 Nov 2026 21:37:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY94P-00000005tOO-0IEg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:37:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 845AF62316
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280641F0089B
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074676;
	bh=bFx6h8Rjprqhgw83RX8VUV6ZsU98kgIjwybUbpJSUjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WY/08pFNk1H++mIvJNZCpX0U/4cfL+8ptCpiSt9kf9E8JhPACDz7ZzL+LQU2kThev
	 Yi0VtF8cXDQKaZdCt+tXeqb7VT80slPDccqb0H5vESwg7ObPq5Ar+/H+j90OLs/ONA
	 QYERkbFqdlHgAYl9mTePBFXY1b5Qbg7vsKq91ISiWoCpEuy5OW84pLTIg657ClsqI/
	 OAwcMN8ounyTj6YVPo5LGRM/bJS+I/2scfIBpRfXWveTQU75ZU+bjveoEkuUjymfgJ
	 GKGuNGxf2IrW2dw3Q1q70mjZBTH7mItHv+GSOm8Zkmwb109Q0P1quJX3iiPCk80efY
	 XOXDDLOXpxy+w==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso12616114e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:37:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFScbCWrVaXgVHX6mN1qMPzsSq41nFPfzsYO2YQgYsqkfXPIrsUv/EyV8zOiefRHeg5TnAIQrss1J2ZjAAO/Y87@lists.infradead.org
X-Gm-Message-State: APuU4Z9nViyUaWY6oKZMdXQ/+xQQ0+/DbCCS9U/O9Ja3rw+P4B7flXML
	Y9nAZrQLmNQb3gWq6rxadR/BfU1PD07D67TPFTHrKeRKAfMgzDcbdpRHy4tCw451igP4g/+RmwP
	MXEjVQ4EiYYM7o+UJvdvFlZ39NiV3UD8=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id
 2adb3069b0e04-5c1bc838c7emr8941556e87.7.1796074674939; Mon, 30 Nov 2026
 13:37:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121155810.706866-1-jonas@kwiboo.se>
In-Reply-To: <20261121155810.706866-1-jonas@kwiboo.se>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:37:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
X-Gm-Features: Aa3M54qKU5pLdn0WE6jp_mIvQp1NrbgF8TNIogQ09YI-zQvYiTQK5_MPrH_QJdY
Message-ID: <CAD++jLnsdqkKHBamrTctuzJoPORmPjHJ93GCR3sb065QbJQedA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Fix pull configuration readback on RK3506
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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

On Sat, Nov 21, 2026 at 4:59=E2=80=AFPM Jonas Karlman <jonas@kwiboo.se> wro=
te:

> rockchip_get_pull() is missing a RK3506 case and instead returns -EINVAL
> for all pins. As a result, the pinconf-pins debugfs file omits the pull
> configuration for all pins on RK3506:
>
>   pin 0 (gpio0-0): ..., pin output (1 level)
>   pin 1 (gpio0-1): ..., pin output (1 level)
>   pin 2 (gpio0-2): ..., pin output (1 level)
>   pin 3 (gpio0-3): ..., pin output (0 level)
>
> Add RK3506 to the case that decodes the pull configuration from the
> register value to fix pull configuration readback on RK3506.
>
> After this the pinconf-pins debugfs file includes pull configuration:
>
>   pin 0 (gpio0-0): input bias pull up (1 ohms), ..., pin output (1 level)
>   pin 1 (gpio0-1): input bias pull down (1 ohms), ..., pin output (1 leve=
l)
>   pin 2 (gpio0-2): input bias pull up (1 ohms), ..., pin output (1 level)
>   pin 3 (gpio0-3): input bias pull down (1 ohms), ..., pin output (0 leve=
l)
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>

Patch applied for fixes!

Yours,
Linus Walleij

