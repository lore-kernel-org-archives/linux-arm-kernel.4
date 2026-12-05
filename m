Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3426606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCFo8F4I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnRRLsCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NvIzIy3zO01C89ApXQe/Xz4tCZRdGegdB+XzsyPcVUs=; b=sCFo8F4IiVYTol
	SBcLXEKpgLgLyyP1OXR4uMWvISs8sI3kyauN2qOQcC3yCuAeBfDbmw7fcXOTLlu6ofgKBUjJQ5ZTM
	sqLJlHI8cuF8Ja+xgYCYgP+DmXPoKBdKFSipyKH1AeMi81h5Apbb+utIJ4Jv8DFSPh7KnHhu4l/iY
	Kx7fFq8ZrQKfz+qwxyPVyrr9iII9qPEYozKJyaxpZ2cjJXTxV05d+K56M7gdNemlinBhjy0zOMx9n
	Gcz4fN1Tn2FPfYrn9s3pqqFF3ijDTyCyzuuze9mpVIdAEsE0J4ZaGabKR2A/+xdaTLSnEiOJWyaqe
	ro/nWAypZwYg9E1L2dTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrc-00000002vQY-3DxQ;
	Sat, 05 Dec 2026 22:04:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxrb-00000002vPw-1wgp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:04:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D17DB4546A
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD2A1F00A25
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508254;
	bh=NvIzIy3zO01C89ApXQe/Xz4tCZRdGegdB+XzsyPcVUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jnRRLsCUMQV3p+cUHIBKqvBb32nqe304FPb5Y0ApIOjB5obcm2wJGfr9FH83dRLIR
	 uGVexAaxLlX84bsWbI5EI7UTMoSwQlsvKkNERyjwtbTLHLJQZ8mEnyj/W2VGLziQsL
	 xaoA4hboDmE7ijZi4Vmc3SwHhETp/QjvKw+RBqSblLqvVO+F8q5dzX/fVAFYuUiMNJ
	 x0/ZcsgXVW8v6qXW2sPrajBa33sVLnfButwB2Se4kbovQRAx2YxJyVQvuE+2KqDVva
	 5cdPQN6ZBivxXlugNxy+esWQ0LYw7xcgOX2jDyQLhmOFErljlm2hkmCbvESOzlUHpV
	 y1geEm9O1g40A==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3acef9307c7so18096091fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:04:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0Vkk7/pN+vvtSA0Pl2d9rnBk5y+HNORdSht57QDDefV0XZKTYWFrn81pgu4O4PuyN1t8jK6RzhIr70g3rMMnL@lists.infradead.org
X-Gm-Message-State: AB4q+uEYE6x1Kd1qDxH1AXXCJObT/iVeOoMUtPcYq6r1II9/aZaVFuMe
	3YNg/Sm5AoOIl/BC/3XVGNtEPn6hhOOGlS3Ye2tRDhv1+sFEBbahDwXpzSLXih5lCUDQYPKiahm
	4snHXJbLTdEc5AMIrW8kjdr76r5pa8Zg=
X-Received: by 2002:a05:6512:2352:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c3861768bbmr1568038e87.24.1796508253488; Sat, 05 Dec 2026
 14:04:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132800.4091071-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:04:00 +0100
X-Gmail-Original-Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
X-Gm-Features: Aa3M54rNdrAOARRVJAbjO0NU-ukcvmwP7hGYVJFu5PlZlWaCpy082sR2KkeiGMg
Message-ID: <CAD++jLnfsup0gLzXDrmz7xTjV6n_u2gmkRx-hj5tm=pZUvgTzw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: amlogic-a4: Fix potential use-after-free on cleanup
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: xianwei.zhao@amlogic.com, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	linux-amlogic@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> A later bank registration failure leaves the earlier GPIO chips
> registered while devres releases their backing storage. Successful
> unbind also leaves the chips registered.
>
> Use managed registration to remove the chips before releasing their
> banks on both paths.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 6e9be3abb78c ("pinctrl: Add driver support for Amlogic SoCs")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Thanks Tian! Patch applied as nonurgent fix.

Yours,
Linus Walleij

