Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CF4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iI14Wtix;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbR4LGVn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IaP32PfSgDz9ylP/KYyfLsSSUZF3/opprsyo/VuGFUs=; b=iI14WtixJx4yUcJTtiFx0l8RHv
	YiwgEqBdPSMeFYWRSsBzKL6GantL6EoOuPKXh9j91acVgrhwZmWPbRnXKjz/5/FKoATqke1SUNR7m
	2vqo0YzdKxYyasN3pVaiq+77cG02iY4KH5oUt6w2uRW1l8O2+aZ15zjdDjK7/UACSaqEYaa0RYzLF
	aP5v+cQ5UOH4oaHD1p7b6bZb5WuApzvlH42ZsnsQuAaizogb9uocSPPx1KqrDMPgEgpxVZAU6weZP
	ySJyVkJg6kK4liSgcrIa4WODfRt+5gw4D1k/GrvfA0T5QWVdon/IwAG5P0Y9Oz4yKb8tit9ov92kp
	y3s2ojEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawtN-00000009M7H-0eBK;
	Tue, 08 Dec 2026 15:14:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawtK-00000009M72-2Lca
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:14:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EBB86210C
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 15:14:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589731F00A15
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 15:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742845;
	bh=IaP32PfSgDz9ylP/KYyfLsSSUZF3/opprsyo/VuGFUs=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=KbR4LGVn+hLcpum7v4/8F5iDSVrNzB2H2xGVyyVVEdMYKtqOgmWy+6I5eN0ckmnqF
	 GaUeWuyKfF+vNplzpOAqN94o9fsrk6YFR1I6exOsCQwGWeqa9oIgBZkdDsL+bph2gn
	 2yzAJE7RMfpArRSAQQJGh8EIpDp9icnCb1+gOWiDc9WhD8kXJb80Hs+qiqRuXEzfFz
	 fLG4lWQsKf57634M1QmE0aqfySTJ4xXs8AeTUtg5qe+ZCtpvVichBxUsf+fTpgiHK/
	 TwHjqimQgnju5ex8m3JebQ9/5zRHQ6pnNTO626d5fiyZ/WTE00CM0jy4JthuQ7kLaI
	 a4z+fSEg4+47g==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so4143501fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:14:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcyvh0HuMNoJ7wv/jnOymLbM3ygvPZspC7MzYftKxWwsUKsmw7bSs4CUwzRiJg3hyMgKG4tAZB95228KPHfgjV@lists.infradead.org
X-Gm-Message-State: AB4q+uGYlOhY7jBRiktdO/uztNTD53zX5GhYoYjTExuXPjbQlvlMChjF
	7p09tNVOFk1mkv4S3V5C1s0ZJ/Kau1r7QVH8QLcOyagbc6wqwV8tgchqm6il5YZ0yJvqprPvDm/
	XqDq4XYvbLLMeVHMgoQIY6hBlC3xTKhg=
X-Received: by 2002:a05:651c:a141:b0:3ae:68:d077 with SMTP id
 38308e7fff4ca-3b0044ab19amr34912761fa.18.1796742843734; Tue, 08 Dec 2026
 07:14:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208145747.2358314-1-wens@kernel.org> <179674212184.3307.15019107237852753577@kernel.org>
In-Reply-To: <179674212184.3307.15019107237852753577@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 9 Dec 2026 00:13:50 +0900
X-Gmail-Original-Message-ID: <CAGb2v65q=_ox9JjMd==KRHxQDrbUkGG=HR+J+GWR0X-veda3Lw@mail.gmail.com>
X-Gm-Features: Aa3M54oo82V_Wrr63e3vP_1tZE4C54Ns09o7yrpYWRTDxCnNKN7_VoNMYK-_KGw
Message-ID: <CAGb2v65q=_ox9JjMd==KRHxQDrbUkGG=HR+J+GWR0X-veda3Lw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: update dev->mtu before reopening
 interface on MTU change
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, Arun Iyengar <aiyengar1990@gmail.com>, 
	James Hilliard <james.hilliard1@gmail.com>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:02=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue was discovered during a code audit by my coding agent
(Antigravity) while researching jumbo frame support for
normal-descriptor stmmac cores (Rockchip RK3328 DWMAC1000 and Allwinner
dwmac-sun8i), and then verified on hardware. When raising the MTU above
1500 on a running interface, stmmac_core_init() inside __stmmac_open()
still observed the old dev->mtu value and did not enable the MAC jumbo
frame control bits (e.g. GMAC_CONTROL_2K / GMAC_CONTROL_JE on
DWMAC1000) until the interface was manually brought down and back up.

Note that James Hilliard previously addressed this as part of a much
more substantial net-next rework to retain DMA resources across MTU
changes [1]; this patch is a minimal standalone fix targeting net.

[1] https://lore.kernel.org/r/20260927-submit-stmmac-reset-fixes-v1-v5-19-f=
eec6c14dd06@gmail.com

Thanks,
ChenYu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

