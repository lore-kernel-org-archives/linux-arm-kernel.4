Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C338B606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GzF4W5bt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOdRsZ/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=; b=GzF4W5bt0shJXV
	Y0W/yjzl4TVdObmT4G/h65P9HbFhX4qxj6sUnsFym1yo1lpACA4liX8HwQVuGhoVY1hI8zubnMeix
	/WjeRS07hM0B+Ul61p/nIekx41ktsyqKaORCW7fBShHiYsYFvaR+QC8phbMVAL4GXKalj8X5uRb+E
	ci484vVIYu4bi18oIMSsncrixYE9Xomfvla/EqQaQ2LBzPSvmdjKW7K8t03BuDfOYLrcSWoCS/Cz4
	G1RcI5EM3RRwZU5mhNNEzgXCCIX0BjDGM7beHitp7x2XcHKrr2z2wwm23h4FMRLY2li0hRnQ4dpTl
	fjwSb0mH6XMaV8pElUKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0NA-00000000lsD-3ea2;
	Fri, 11 Dec 2026 13:09:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0N9-00000000lrk-2y6o
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:09:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07FFB62BEC
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:09:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3301F00A15
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994554;
	bh=e1Uc0dWnIrcuxuSQ6jQgGLvD601e31Bdj5j1EnEjJMc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hOdRsZ/xPGdOwIKFGGr9msxwiNivXfmg3tiVwKE0kdIfaO+uFs8JTU03fupMYS1PL
	 QiCJRgN6tgAwqtIStZlc5G6NX4djRzYmbscBvGVkXFhUwHWhzdEryqkNDS68F38V+3
	 85Hw8xwMztBK8jBKvJy+Z+maHfp5cEnzZu6gxFzKbMfjlKTzG4Ofx/oXT1Y/SEjeVv
	 UNM3O/IYyeQkhWkgKHCs3rLnxu4bUFrCtUIMMZ3Qo9S98AbLQqHriWMSQidPF5o0Qq
	 7D8cBmY5pLi8KMxVUXz4jKA2TkFA1xd7xzA6z2rHoBQW1TgQ8yRKwA1byeeBjPUTBj
	 DxC4ITwmOOaVQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso597245e87.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:09:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGabmGTJQUCa9LGbltJ/UIlNbIzTkLtudGU7UJnq+f0OspHhZ6sFX8s57RRj4vO2jCIWebZ7na8HnCzblC56/Lg@lists.infradead.org
X-Gm-Message-State: AB4q+uHa8PVExJ1XLgwTST3TlKvG9OGl2Oiso9l8mkVH6O0oAPNSDn5w
	p/cDO4mjxytD3Pu/zjWP8KV8rMmdcMsV1WtHBEyYgVTTT1jPk2ENkMBEZPrbjNzIfAawCtPDU24
	vqGhsGqfm5/5q+0kANMY/JrfpzXSMLwQ=
X-Received: by 2002:a05:6512:2255:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c505515e99mr662564e87.17.1796994553466; Fri, 11 Dec 2026
 05:09:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205114659.1111076-1-wens@kernel.org>
In-Reply-To: <20261205114659.1111076-1-wens@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:08:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
X-Gm-Features: Aa3M54qVfjiBWDqXjHF9dHi6xNsLVCustb6hNXRrh9aJuvcsqQWPHzMsMpxDAXA
Message-ID: <CAD++jLkYqdWS1zN2n-g-GWjCG2yzhbVdTP=jjWP=AtOCeFyJjg@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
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

On Sat, Dec 5, 2026 at 12:47=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:

> From: Paul Kocialkowski <paulk@sys-base.io>
>
> The function_is_gpio pinmux op allows the core to find out whether a
> GPIO can be safely requested from a pinctrl property and requested as a
> GPIO at the same time.
>
> This is especially useful to request a GPIO with a particular drive
> strength, which would otherwise not be possible on strict sunxi pin
> controllers.
>
> Match the "gpio_in" and "gpio_out" function names explicitly.
>
> Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
> [wens@kernel.org: Match explicit function names]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch applied for v7.5.

Yours,
Linus Walleij

