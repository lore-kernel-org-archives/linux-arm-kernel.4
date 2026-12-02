Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC844606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18VCkuuK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeIvzdqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=; b=18VCkuuKmep6QV
	QgrQFnm86j2sI9HEyS2Z6iXdN3qNxfWxT7Hwq4fwWWIB3L5a5WJn3lc5cwDSnnpGMaXDxorzcZoab
	KS92O37JQJOIJRwba7QA7OEnbYuP1k6gRQePV1RNUZGzjFT3jkyaL31jTBzf4DH8sLsCj45EAK8o5
	s0oHnIJvyDJrbQe/XrBf2/1KkL4AylWFbiHue6bVV5Fpnc5OXZJy6/HdSA8FHZLB4A/o5r0CfFKXU
	w3sGApJ/VwiOaPjkRPiytOUPkCmUzEA0IHFsuzLGht7AiUef/N06GKX/6D96WB2F2XT1u/RS7Wk9+
	j2kzMz37nlIXVgsHjVTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu4c-0000000D1Z3-01bE;
	Wed, 02 Dec 2026 23:49:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu4a-0000000D1Yo-2oUi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:49:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EBB906155A
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01ED1F0089B
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255355;
	bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LeIvzdqLTdpuZQBGR1Vw62+k1bdM/FpDIroioYb5GbvBQjat0JVoGtugErUvQOgGS
	 2DNTeB2y+8XqwzjGwdDUSGf0MeGi+rqV0hJw11L3v9naognfNJBAMHr1qALDf9CAZL
	 evXs838/q3qsWfUj5g6d0joWmuNXRMrPDDXPHHUpIePk2MWGxXgKUQYBUyuSiW0k+v
	 SqvXUP4xx7BwWQMfS778eH2aaCrQqmxI6kSrjT+W4nXMAcofinwO9jPa/nNXeyoE86
	 O+jnSp3CP2ykn2g/Y7GO102T/BIt4JtJ8wq9Q2Y97HEq8NUw7if7yHQenenl2EQu1H
	 TtfAHCYSd3yAw==
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-170135e43c7so8000154c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNfvR0dkquc4Coj3+q8vnU+cJwTvqhlDvUbeUlu9w4iFayfpGyz2EzSJVA3zWnJig3wBqqsOssxNBkSh86uJtv@lists.infradead.org
X-Gm-Message-State: APuU4Z/tPFksW+3vfVhZuYOdEA/HYvCh3XhhmAebR/0sd8u91rJKNqFV
	D+5nLqeXmVMfv7XXkTgSxTn30RM0sq7X/g7eCnPM4XtXqf/Rar2OGeiLrr/C+xgFO++rGlW/v8a
	DEN9bv5NywjS9fwHvmTPSJtQSUFewXA==
X-Received: by 2002:a05:701b:4513:10b0:1b5:56d8:d596 with SMTP id
 a92af1059eb24-1b556d8d6fdmr40741185c88.12.1796255355071; Wed, 02 Dec 2026
 15:49:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119031734.2797802-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119031734.2797802-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:49:02 +0000
X-Gmail-Original-Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
X-Gm-Features: Aa3M54qxjp9a_dOmSuksdL0LCW0FJSz3uloNqX-0_Kj41ZQ-KgKn7dYw2_kixLA
Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, junzhi.zhao@mediatek.com, 
	jie.qiu@mediatek.com, dri-devel@lists.freedesktop.org, 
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
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=883:17=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> mtk_hdmi_get_all_clk() acquires clock references using
> of_clk_get_by_name(), but these references are never released.
> They leak when a later clock lookup or subsequent probe step
> fails, as well as on driver unbind.
>
> Use devm_clk_get() to automatically release each successfully acquired
> clock reference on probe failure or driver unbind. Remove the now
> unused device-node parameter from mtk_hdmi_get_all_clk() and update
> its caller.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---

