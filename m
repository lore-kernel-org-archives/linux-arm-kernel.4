Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F76606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xwf16idh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVxk890t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=; b=Xwf16idhSdQmnX
	oey8lDm7Reuq+F+y2eVOUOi4ezk4nmDZ2bdlA+Su1IIrtEuwNIuJsrpl98eRqInq8HgVwG7tj7Sm+
	fWj3DJuT7hyuN+FlK3a7T57fzBOiqFnsSgRZUa/qxj16/2T5SYxVgcIjCqvq/VbbrbSL6afGd+8pK
	AM3ZhzpQxjEl7B4Iz4h4nIjwe5OLy4XticoxwIu6Qc9S8cy/MMyOPbUqaqz2b2Rd68+NV6+DEsQxI
	/H9Qx8eT1MUwWryq2EVoJZ9uaOenovNF9GOodQMQAHccOB7Vn6e2m2LaabPUNigoXrY1Am8YuoNWG
	4pYWNatPtMtQlOggbA6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe9B-0000000FEvM-2BFr;
	Thu, 10 Dec 2026 13:25:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe9A-0000000FEvF-21UL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:25:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88FE561C7D
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FCA1F00936
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909119;
	bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CVxk890tiL1YHnPKPiOM/Lam93ix7+skNhhdLzM7rhOTPwiyLqKCAHeTynkCFDJe5
	 uXfhbkb/OoC7yjjXNmMiHzrK4E0BDb/PXO3MN9fjYXkMalo3AtHGz9pe5ZcCOzor1t
	 E1FbjSemKcK9m/XdXFSdQL6jSbZRt5+pIi2SScntyr8bnEkuLLWE6cX3nr8Y4VEfCw
	 Jt4xYNTZwfyF0yVcq3SgfclONdtPrl1IC8cPf6PLBL0PG0vbYYYANsl1ctnzzqLTNP
	 INi2sermFA/iMHZAOZ3ubMpvjx7Z9FuP9mYBtNscjVeahU2ATk2NO1JTJFvjSvzmh1
	 jio5fSeC+sLgw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1386982e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:25:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHt7a/fpu3DiGf73rNnbW52AY699SPZVnvNelMWbGxn9QsSsc81rFiOQi4Wymx2MtDWi8j+h4vNHVM2qZ/Elfhg@lists.infradead.org
X-Gm-Message-State: AB4q+uHNnUtvcZGu2yhuZshP7SB6VT+OuuBTHPcknnV8GbRAcVkgDXm6
	eDbaNzZoz35jdLMxA0lSqccCilVST7iEvd2DdReAEHgBNoA/7dVclEIdGScxLz0B1wJyLvKFdYO
	MESgv4yh4VxJt033U5w1yZslWYJ8Jnws=
X-Received: by 2002:a05:6512:31ce:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c3b4b7a400mr1431091e87.47.1796909118067; Thu, 10 Dec 2026
 05:25:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:25:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
X-Gm-Features: Aa3M54qf-LQeD2oY3Z2GTD9xmqzqmQIfb3WKDOR3_Cg8xzAdO8HTFF6Oe5Z8rIU
Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linux-arm-kernel@lists.infradead.org, 
	soc@lists.linux.dev, linux-gpio@vger.kernel.org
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

On Tue, Dec 1, 2026 at 2:23=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
>
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
>
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpi=
ochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

This doesn't apply to my "devel" branch for-v7.5, please rebase and resend
unless someone else fixed the same problem already.

Yours,
Linus Walleij

