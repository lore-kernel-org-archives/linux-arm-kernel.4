Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9750A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ug0p+irR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILb914hE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=; b=Ug0p+irRBjJYr2onapFUwo3QQL
	axHueBQZpyJD66Ihz3hS3WTysRHBv+A5j4f+tlFUPvIjvw34QEiUnRoulZcGTOZ9Thjj/12UrYAmK
	7mbv7HkL4KocTa+jYhi+tSbKT6t7pFGPV5O81HALKdZwjq5UJrzS8qIxVI8uzE+2bO8NbiPP+T5lW
	ae0rd8ZUEY3QASkkbACJkZ8dJMIphqN7ekrK8zM/YSnDug4wTBpM2GYoW4EKmo+oU0Ijj8Wupl+oG
	y0HN4wZOiqGkmyd9EUJOKoVSVSugxYsFUiVGNL7Hr1HfQA/7swPHkBdTuEYSNUSlgQ+LEdqlly0lz
	44MrEomw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm7d-00000005Hiv-1Vh5;
	Sun, 13 Dec 2026 16:08:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm7b-00000005Hio-37ym
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:08:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD13C6010F
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8629F1F00936
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178102;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ILb914hEbvddodEBgnjyFSEzWMTX5OsMIOuiqb5RwDZ52vu3XBUPk+w9ZdUrhYJdm
	 8m8yU/gUG878vs9wiuMDX0VOeVPZ65LIsqz7U4p8H70UWouPSRLbbFb74ZF4qQiDYG
	 imauKgB10R2Qbp28L/9LcH4Di8CmfvUXUFSURnmYltfzIUbAg524EOR+y7fO/3nvC/
	 Kk/HzRK7RT4xMmCS1LVeRlz8Hg5XNhvFXzSt07ve9b4MDfHdYO+79NPcV6LKJ5Ntxx
	 ckf5jRvmKMPxf1JYGZA6JHmZ6fT+KLJcXzqgTuR6NfIbShdCw1M7H6yadzM4RcENjZ
	 Tf0+GL7DXQwXg==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so24465451fa.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 08:08:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJd5TCxyXzYfHKp9pYp3q/g3LPZDV+25md/wph+S1bZXi8Ft8YvXL6yRuGjvb6MZyyQIcoJtCfHJr5GLNjWZ6K@lists.infradead.org
X-Gm-Message-State: AB4q+uE9u8UDz5y4b6GhS9SKKVY9r/+Q122gfbLvh1r7DMO9nKM/Frqx
	67T27A/agq3oA5O2HImLdb+L/oiJAf1v4mvT90NerYsC/k5Y+7f4Nadi+Udhx1vNxeFu4Ay3g4+
	a7k3ZV7VmQCbUvRqKOMfDm1id8DHjIws=
X-Received: by 2002:a2e:a917:0:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b4c265f563mr7938261fa.16.1797178101006; Sun, 13 Dec 2026
 08:08:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-7-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-7-lee@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:08:06 +0800
X-Gmail-Original-Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
X-Gm-Features: Aa3M54pg2eh07SBK2KrSDnNiNGIO1yILc4g74n717QeERXu3f-uooQ5cPxYTRro
Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
Subject: Re: [PATCH v3 6/9] mailbox: sun6i-msgbox: Use devm for clock and
 controller registration
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
>
> Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
> retrieve the IRQ with platform_get_irq() and register it with
> devm_request_irq() after initialising mbox->controller and mbox->lock,
> and drop sun6i_msgbox_remove().  Devres LIFO teardown then unregisters
> the controller, frees the IRQ, unmaps MMIO, and disables the clock in
> the proper order.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0=
611
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

> ---
>
> v2 =3D> v3:
>  - Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
>    and drop sun6i_msgbox_remove() as suggested by Chen-Yu Tsai

Paul suggested it, not me. :)

>  - Drop Chen-Yu Tsai's v1 Reviewed-by following the rework

