Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF712606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wsUUsdX7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKhpEf1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=; b=wsUUsdX7CIV2k3
	3JDQLR0k8YmBaEK7rEfjIW6E64QupoipGAgrCJ8Dzjv/Ew+5xMlbBWYHnnROH1AUKrQe4xPUrf2NC
	+xQrKKqZjp7+ZzKD0Cfb+NVU9ly0mFHNFNJ96ZZPP0MzU2c3K0amyPInjUz1zsltoX4bOyf+0ZGjo
	fKCWRBDADJUN0jk4a7sVjRIAMKwUdIm6000p0DqRrnO1CMI0DuyU9eDs6kh9IawUrmIl92odB/cSG
	kHNtDcXEvKoDxorbpUfYa3zLUGArBrr3vQQahzyB/Z3rZzucIKRlLN6l+b45UcmN514gUS5CzY9K1
	VJw+lL+VOT0h8TFcUd6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuDP-0000000D39P-2n5V;
	Wed, 02 Dec 2026 23:58:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuDM-0000000D38t-2m1v
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:58:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3030C4546F
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068B81F00919
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255900;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lKhpEf1tV2BvQcIA7GARFFmlWqTM8lacb+YHFNQlJ1KTv19/z3P4Exl9PeXaybs2P
	 yaHJI5AfxAqkU6o+SL1wA7Y+Q7tPRSY8Ne7fDhK8zwAsAfN4GK8HYXnTWCJWhFRJq7
	 o3AQwwfnR+pLwNHAdFfnG2b/5gLODHiYM29r3fn4bQUp+mtrIVlcPUKv1AKuPKGBQ5
	 UJxSsDmPQK1/S4r7sjv6qOueQg1S1lIGsJIBU7ylprN4EyFH2INocN6ESnp+Y//K/c
	 od6GyN9Hfu8hzJFy4Oh0oxIpxH8230bO35lCXyMveqwoBVG34uOQjQoIaoo4GwMSUE
	 QjaSgb43y2tdA==
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9303840c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:58:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmmBqMpPw4hgzoxVr+gMi2oxw+hQu0FGvPRbx43v1G/eOPWlLdxrcYZaTI8bInkayX8dMZu87yXlhQ3mE+6Ckb@lists.infradead.org
X-Gm-Message-State: APuU4Z9I+76CWpC8jCTyTJN+jKioUoVnre9SWDxCsWnoahySaW4/nOGZ
	JHQ2KRJIDgjlQIDrn6f/eDHd/rAj60tn4IxmNbyXPTgVywQb2EUrnlSp+qG6zIXozs2uSblE4wr
	kA+pvE/IHiFV5VzO/R8YT+qhfGCC4zw==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id
 a92af1059eb24-1b556898c1bmr42042608c88.15.1796255899401; Wed, 02 Dec 2026
 15:58:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119171053.1537233-1-irogers@google.com>
In-Reply-To: <20261119171053.1537233-1-irogers@google.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:57:51 +0000
X-Gmail-Original-Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
X-Gm-Features: Aa3M54oGpVJjq_FhI_909e4W8rQYCQ1Gbv1B6Tt-YytXq7STHZvNbW_JQOXzZt4
Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
To: Ian Rogers <irogers@google.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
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

Ian Rogers <irogers@google.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=E6=97=
=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:10=E5=AF=AB=E9=81=93=EF=BC=9A
>
> of_graph_is_present() returns true when a port or ports node exists in
> Device Tree even if it has zero enabled endpoint children. In that
> case, for_each_endpoint_of_node() in mtk_drm_of_ddp_path_build()
> executes zero iterations and 'if (ret)' evaluates an uninitialized
> stack variable, aborting probe with stack garbage.
>
> Initialize ret to 0.
>
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building drivers/gpu/drm/mediatek/mtk_drm_drv.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on MediaTek SoC hardware.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 4c932840db1d ("drm/mediatek: Implement OF graphs support for displ=
ay paths")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

