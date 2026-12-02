Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23018606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyUElokI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpOklHmV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hk7GYO51rrEKwUlRVsYQMxpiq8YiuTxtkeXRZ+Z4EI=; b=RyUElokITwH8lX
	gtIIZeeWp3xDvjde0pnvJU4g16SgtQtBiuyx27VsqgXTjgPFIVrPxKQ0HSsSsG+3CBvSImO/oUIYq
	23oEXwOry6kRZ/ueOFJ7bz3h8fq0tLA+azcVWGiZC6zOFDOrpt7cpBq9wExb4fzoWNfAu6vsFpVZs
	ywuJJeYmoMcNKNdVDi9/bf89UaMLFD+OKEFteeDWpBHb8M/qFb+XYtBPff0p5HoPH3ebmOCV87c8d
	XQRXryosAOt/dWtBMhjHEMDCTzYPIY90XVkdW0MMEtNWfCgJGqrMp7IQ3n8TqGmIPGnnz0qiOo8iX
	jOCTILwQNCYulHu6VsMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtz7-0000000D1A2-0a2h;
	Wed, 02 Dec 2026 23:43:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtz6-0000000D19p-0maI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:43:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3E6645267
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5DB1F00919
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255015;
	bh=0hk7GYO51rrEKwUlRVsYQMxpiq8YiuTxtkeXRZ+Z4EI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QpOklHmVNvbeGI76Tr8Kvz2MabV9A1S6AqLocZ3C28UYUuG+BwvY+gMqqefFIy93v
	 Q7JjNTXJikcV8Wn4ZZnLZhziRdPSzwUy6B6BkB72vCAsdCnzoYV3qSE6JIUxZxgbLb
	 WLrPdPY2eWdffthHQ3bs7nC/sAiTSHIFKC5frz31He3S4yY60DGqmQ/DFVqhAlfiv7
	 CPJ/7UUwcHqyoYP9F7UL0VKlY1aSD6Wr+A/DzBjSoTF8j7yE7+ZaLa5E1WZd2RFX6+
	 jlBz91Z6wc7kBzEbCD0f+3kLE/Tt9KlQavIdwAB3hzdIRN05OtX+NkKevPDqHSOblt
	 Yf486DwOlRndw==
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3564593c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:43:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMrKLtsTSq9r/Qnl8gwEB1ZvYH+E8GCyCU3qSc2+cNJ8Q+zLSssZhGOZZxGfczv9kVmurEdTJj9FiB9whM1ZUQ@lists.infradead.org
X-Gm-Message-State: APuU4Z8DUt63YZU/iRToIU6D7h2ZNIQCU9cJM7qp1HJZQg8UK+Ww4HZl
	PHZNQUtiXKGAhAHQ9dcB3dYsLVRWhHrgH6zdVlAdxCISqQJd83e1CPhnOJjxJZmyJP2OI3yQta8
	alZTbtdZHwSI2D8IlGR25DL67HNJT9g==
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id
 a92af1059eb24-1b556894b6emr45050081c88.14.1796255014976; Wed, 02 Dec 2026
 15:43:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119022523.2767735-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119022523.2767735-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:43:21 +0000
X-Gmail-Original-Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
X-Gm-Features: Aa3M54pL7pcEHPIsXjY94MFlUMWAz8Hq2qoxO3nkUHEzO1cmdWn7JO-m2Taa30s
Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: dp: Unregister child devices on probe failure
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, granquet@baylibre.com, 
	dmitry.osipenko@collabora.com, rex-bc.chen@mediatek.com, 
	amergnat@baylibre.com, ck.hu@mediatek.com, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Haoxiang Li <haoxiang_li2024@163.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=882:25=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> If PHY initialization fails after the audio codec device has been
> registered, mtk_dp_probe() returns without unregistering the audio
> device. Later failures during eDP AUX bus setup, panel linking or
> bridge registration also leave the PHY device registered.
>
> Add error labels to unregister successfully registered child devices
> in reverse order before returning the probe error.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: e71a8ebbe086 ("drm/mediatek: dp: Audio support for MT8195")
> Fixes: 214a0944e664 ("drm/mediatek: dp: Use devm variant of drm_bridge_ad=
d()")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---

