Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAEA606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b+UMhL+W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqGy8otE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lx2DPF3iLOHFbug2yZveoJWHK0XF/DwvVfy9DL80YsU=; b=b+UMhL+WPuT9Bc
	uhQv2iCO1+HjZf6GBA9Fk733CespWICajz5D/AdWY8k3BUnHGFoPrXqbgqRyP5GziIkZU83Vp7zlC
	bMu1oW7X/a8Husleegw6gSeT3edzSB41KC/gfnPwUK0jieAn9fD1+lcSEEPHCihUU9y3zpU8KANsz
	x21wB541mXX+/bYxsmWWW6fGvVJSWEJTn2elBGrfHB882J0/fQ07y1GzD8ITD+yu9sRjrJu5+DKSd
	wT6dWZS+8irhUmA8nc6t+bHYB08wghi1Fi3Zhlq8k1Vea1Qvet4c7GuQxEvk3HY5aZKwu7IBHbEKi
	v4xkvdYswAS7LoPDzizw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkh-00000009QAr-3zOq;
	Tue, 01 Dec 2026 20:47:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUkT-00000009Psu-12O5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:46:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7207C61303
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 20:46:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5621F0089A
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 20:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158008;
	bh=Lx2DPF3iLOHFbug2yZveoJWHK0XF/DwvVfy9DL80YsU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SqGy8otEFOKDurRGALACQ8fRPKtczMaxr5pbj73I7wad+T2rcRTmZ6V72Z7pyKetk
	 Z9ZWsbZ04aq7rU4aKpmYwhmf+sc2fbzNNSkuag94PHC+vDgiSruJJpLyN8XxMGWhuW
	 SH9ZXOD7jGqbDVIzS0ZNX472QLQsmBNUQdgGReWOEEEtBcPIJEN+WMLd48p73SEkwW
	 0FjxlE1PRlTHng5og7kyk9dvBJ0yzO6a+sg5Cj9gkwC7t3yncoqV3wgGoIjIiRcV5G
	 AcJoM3QwGE7KcwT5Nyljm+Uv2pZpJ/dxq9cTFqr5bvC7zoIbl3W8IwN52SUE1+3M3G
	 6+l7FJnnPbtTQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso10042531e87.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:46:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0EyXO+tR78sic85y4+5l9xc1WqqgZOwIMmc5NCtlwRoMQpMNArSy0EJ7yvwkKTtjRVvqKFBvXDZv+HAURNG+L@lists.infradead.org
X-Gm-Message-State: APuU4Z+67ZEOFzJ1GkJ52QaE+cBz26pfQV7kJ4XY7DNN9vMFqvR7ZhYo
	FLpnYgJSoE3hhyhzV607F5OVQkOq/ZfLL5xmSIE4EG8twHlAulQEeGaRWYsE/sxv4X3ZPwHoEuh
	9uoSP+Hksb1aYm2gaYaT0wlE9luR6JUI=
X-Received: by 2002:a05:6512:3f18:b0:5bf:c9c6:b079 with SMTP id
 2adb3069b0e04-5c1bc8f0b49mr11579332e87.60.1796158006978; Tue, 01 Dec 2026
 12:46:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261129094738.1691730-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:46:33 +0100
X-Gmail-Original-Message-ID: <CAD++jLmpcQ4XXSLW6tS0e5vvOZkPAp_HfYNcRMoiEhyEykSSFw@mail.gmail.com>
X-Gm-Features: Aa3M54q_0QZhpWvluUynsynNQgLM9mZ3ajDHq62AjLZGdTwffET5zuuDK2WDSYo
Message-ID: <CAD++jLmpcQ4XXSLW6tS0e5vvOZkPAp_HfYNcRMoiEhyEykSSFw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: st: Remove the GPIO banks on teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: patrice.chotard@foss.st.com, srini@kernel.org, broonie@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	liguangshuo@mail.sdu.edu.cn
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

On Sun, Nov 29, 2026 at 10:47=E2=80=AFAM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Each bank publishes a GPIO chip backed by managed storage. A later
> probe failure or driver removal frees that storage with the chip
> still registered. Manage each GPIO registration with the device.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 701016c0cba5 ("pinctrl: st: Add pinctrl and pinconf support.")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Patch applied as nonurgent fix.

Yours,
Linus Walleij

