Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295E7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKIBgxNx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/ck5Hgu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bocUwNJZCMa1JtT2Sq5oBDF1yXaug4T4AvB7YUdr/Wg=; b=LKIBgxNxLsFEWh
	dY3B2IXM2yp0RfN+sX1beHWofEsuwtB9zx6GV/u+wIYjOJ3UMtf0yMfa47VCgx9tNF9F9zsCD1w2R
	U4f+7ITsusoKpiDj1D28lWtp/hBRjlqNyPiYcjvqRhnWguhD8ZkJj0bvLHa7LgLFBPTtHno4yTuNp
	zSMFKs1MnUK7C+hMAuy7H7F5ANt0xvXX1D9jxJ5CvEG7lHMJOxRNz1EMMgVAXlqbalBamwJCCRzG7
	k6PoORUBXl3hxhy/dudgJvt3tMQjWOPmsr13BhscGxPO0Yez946ONHd33cxQfNGNyK7x08psbln1g
	WCvElXfaZAHiPsqcGuTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKYo-00000000hi7-1Ma4;
	Thu, 17 Dec 2026 23:06:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKYf-00000000hgK-30hN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:06:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2465601F7
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 23:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5111F000DB
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 23:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548804;
	bh=bocUwNJZCMa1JtT2Sq5oBDF1yXaug4T4AvB7YUdr/Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U/ck5Hgub7QJuIx7DFlH2x5jk3Ry4MvcJLCUai7Ngaci2OSYoo2qM/F8OzbZUrTsq
	 wxblg+klukUAlismxp4/hOcLsRhaTIWxMXvlnrizIYw/1K5Zg8a8ZBitc67gRBXZkL
	 ZKCKgvkuR015EuX0Q9av9B403o7s67yY9ByOQCCmheBGb3V8pXMQRHsF919wIrpKmY
	 JU1xsDyitzGaiFmaZALk7ss7Nh89lLm2HRA7YzTPG+YBTmMqAiMLGEi3hQ/lJkrtJG
	 pUY9WQ+pgeG6LfZg9ij3LiHxC+mqpVjgbTO6GuDCc/nFPCkk08B0HdOQFN0+aIGCu0
	 J2ORwfGvS1VUg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso1140821e87.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:06:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGBCtiCCupGA7q2q53mTZSkp64QH7XrPIe4cKxkJ36HExuSxu4+1N4tIf08JOl/35eZ2BAdFxea90lBIx+xgfR@lists.infradead.org
X-Gm-Message-State: AB4q+uGwUP7lAoM0zXN2xitSyHABiYC9CLrif5Sf+dFB8D9ZRY2w1Ftq
	Lu9g6L5q/JwsFAhpxRoeEajL9M7nXD2ijn3+SgxdMN98aOE5FfBBAxrzm75GsuqmMmHaq4jyuHq
	9EL+ZVXAQUD63SNrKjdkhS8xCKDfEirI=
X-Received: by 2002:a05:6512:3c8d:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c56cdbd57fmr52663e87.47.1797548803204; Thu, 17 Dec 2026
 15:06:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
In-Reply-To: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 18 Dec 2026 00:06:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLk4zFtkX0wYUqSCbGGB8fqvCYm=2f2SrgTZ9qMT8AZHnw@mail.gmail.com>
X-Gm-Features: Aa3M54q9QCB47IfbfhW3Clhrh2qqmoFpvw2B0vlJjOr9-dJJHUrqpO7-1RSLF2Y
Message-ID: <CAD++jLk4zFtkX0wYUqSCbGGB8fqvCYm=2f2SrgTZ9qMT8AZHnw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation failure
To: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <vireshk@kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"soc@lists.linux.dev" <soc@lists.linux.dev>, 
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 2:50=E2=80=AFPM Minwoo Choi <binast.c@proton.me> wr=
ote:

> plgpio_probe() prepares the controller clock before setting up its GPIO
> IRQ parent. If allocating the parent IRQ array fails, the direct
> -ENOMEM return bypasses the existing unprepare_clk cleanup label.
>
> Set the error code and use that cleanup path so the clock prepare and
> unprepare calls remain balanced.
>
> An x86_64 QEMU KUnit test forced this allocation failure in the real
> probe function. The test clock prepare count was one before the change
> and zero after it.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpi=
ochip")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Stray blankline?


> +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> @@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev=
)
>                 girq->parent_handler =3D plgpio_irq_handler;
>                 girq->num_parents =3D 1;
>                 girq->parents =3D devm_kzalloc_objs(&pdev->dev, *girq->pa=
rents, 1);
> -               if (!girq->parents)
> -                       return -ENOMEM;
> +               if (!girq->parents) {
> +                       ret =3D -ENOMEM;
> +                       goto unprepare_clk;
> +               }

What about using devm_clk_get_prepared() instead?

Yours,
Linus Walleij

