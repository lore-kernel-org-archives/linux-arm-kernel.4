Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A820A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7K+NYR7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JTa3vl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=; b=A7K+NYR7S/veb2
	5v/drCHO/5anWkSLRB2t7WAxCl6h25pUsBoKyinVXU9i6j6gLMa5xibtm5QEbTGHt52EW7M4WX/cj
	gteA02cUlRHyyaQg8zs8xzAoY2TeMilRyUBU0YOKsjv5bl7algJMhTq+4SzTNn7oTxZoMqcijs92B
	V0H0+gYKsCu24OGB08l6KnuubOfEcQGJYW5Hob87rdMCvL1PyOcV6+joukkvd5R1LcEqC65hHzZIh
	aEVUzp57g/DItbWftZBlNv1tAL5T95CHNJzUMh2oMjlJHPJ8KU+4nGJNnpiF7pvKleFvCm+JVKI+4
	isVE5gmDsFFoVps546AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUm8-00000009R45-3aul;
	Tue, 01 Dec 2026 20:48:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUm6-00000009R3t-37dV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:48:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D81743730
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C3F1F0089B
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158110;
	bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W8JTa3vlQ3gwhztdE3xAD/GyBFy2Ax5vIcY9Si2E71nrn1AFqV8K0Rk92Fv2cvhd1
	 qSBDjwcpqeIFlQtoW6/aZL7kgFvPIGqeMlgcilyoer90uEEpOzMS7GCmQl6l4hhPl+
	 R/XQFrvoTlWA6D+f8vX54A7wlhIBOkhR1v8n2/GBxiggIWhXkmyKAmoK9hM/Cl0fgx
	 fJ6SYhogxeOUjtl8Xdhrujp2lctb8xizPFV7YczhUCNZ5NrFIqG2vet+Ezls/jSIbG
	 cT6tmqhJaQAnqph0kU/u5uuvb2jaK+RHR2mS1CYDK+vBsW3tIDmMnrxt40EuBt/DGd
	 FTYjjaQPVfvjA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c1a3374400so9924452e87.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:48:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExBDsYobrQD61dI1MpsngZ1Dwi2Dp1u8pCv4fQD7Q6zpvlyHrRwo8xg3dmULBFPUiKobe0CPNwP0B6tUdOPw9B@lists.infradead.org
X-Gm-Message-State: APuU4Z/XThmEEuW94/4qjDp85ukSSX5cYw2GwCAcqLt/uSSATtBpVch4
	kFGw4iRkFpR2x1xBWpMMlPeIFB1sf7G8j7tMfcn6tP98pYGgrpW3LOpkslkgeNqhtuew7315OQZ
	RnoYksm/D4QOOYbEyKNMYRXQ0GE8CamU=
X-Received: by 2002:a05:6512:23a0:b0:5bc:ca83:1fc0 with SMTP id
 2adb3069b0e04-5c1bc84e614mr11418341e87.60.1796158109057; Tue, 01 Dec 2026
 12:48:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn> <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
In-Reply-To: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:48:16 +0100
X-Gmail-Original-Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZWpwaZDFylaeLnBxXNTUznXNdAWdFV9kfrK-CWOWUIazFpdSGXk7ORaQ
Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on removal
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, vireshk@kernel.org, 
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:42=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
> On 28-11-26, 19:02, Tian Xuechen wrote:
> > From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> >
> > Device removal frees the PLGPIO state while its embedded GPIO chip
> > remains registered. Use managed registration so gpiolib drops the
> > chip first.
> >
> > This issue was found by our static analysis tool under development.
> >
> > Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> > Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> > ---
> >  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/s=
pear/pinctrl-plgpio.c
> > index b5fc76e114be..b17df26c82b1 100644
> > --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> > +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> > @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pde=
v)
> >               dev_info(&pdev->dev, "PLGPIO registering without IRQs\n")=
;
> >       }
> >
> > -     ret =3D gpiochip_add_data(&plgpio->chip, plgpio);
> > +     ret =3D devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio)=
;
> >       if (ret) {
> >               dev_err(&pdev->dev, "unable to add gpio chip\n");
> >               goto unprepare_clk;
>
> This driver doesn't have a remove path at all and can't be built as a mod=
ule and
> so didn't use the devm_ variant.

The AI tools have found the unbind feature in sysfs
and is now on a mission to fix that theoretical problem
in the entire kernel :/

The commit message should specify how to provoke
this problem.

Yours,
Linus Walleij

