Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E8A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QAEuZRDJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTrK9r8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7coXRuiAwtT1KA7tnsv9nyRYqcaGkhhAZZ5FVEKdvE4=; b=QAEuZRDJkTSxem
	wqysNMTHev+YcX0ddpff/2InZMuzhdNbVTzdrb4EUDUwwDKH7gZVrT4e3uJAxuXIwkbLh40z/Q2jh
	CtWA4NU4m+wVc8UtdfAA2qP6+NCbThEeBSDkR0bFplBCQc9d6nkSW3CWiPMHJP8n427HoYX3ngeUG
	ijqTOUQMw2pFLsZhp/34NTrOuBBShbE9XfnBYEGs96TtypNlTpbf2mtLq1Xxoe+SpAXMUb4fxyY0T
	uUEP7zHL5BtDk7J8f6inOEHLq/wFqiVIMhKKm7hNWYJ9C7u0k1mMtfO4NG/JWjs7PWQhLVyOBk0Vl
	kNU7fbOipAfXZRJoCnhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJcs-00000006XmH-06Mb;
	Sun, 20 Dec 2026 16:19:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJcr-00000006XmB-2IBM
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:19:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97DD5601FA;
	Sun, 20 Dec 2026 16:19:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8431E1F000D9;
	Sun, 20 Dec 2026 16:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783548;
	bh=7coXRuiAwtT1KA7tnsv9nyRYqcaGkhhAZZ5FVEKdvE4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cTrK9r8pyPM3uJQPLwf/Zy2e3bN403MUjHnGix2PWzFub5RtQLUYDeMfCgIG6eJmj
	 DY2uFTVdQwv+eOdCqMqPFCgFnrVOwff0Du0RSjpK40gwWTXH+Ytkgh8mfAZaPLNRQj
	 Qh+dHWKNFz/hRjeF1NweNADsxObMZLdS3ARALS4qw+S0+ZUceNi0/5PsuezdjdKIcb
	 p8h6g0pFb5DfjYcFz3rPoxIlt2RGvQrFsvl5ZJ/QOy+NqT+FmQgmQYKUYAuBM2nZWz
	 WAhM6EChZtvHNx27HA6iS75vDf2AyzrJpFl4ZCcbt54Rp2eOqYUkQoOJdZovcDQj+O
	 JWh3WG1grUxdg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard
 Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu
 <Jose.Abreu@synopsys.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Matthew Gerlach <matthew.gerlach@altera.com>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org, Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: Re: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
In-Reply-To: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:19:05 +0100
Message-ID: <87mrq0ncw6.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com> writes:

> xdp_return_buff() always releases the fragments and the head with
> napi_direct =3D true, which is only valid when the caller runs in the NAPI
> context that owns the page pool. Drivers also need to release an
> xdp_buff while tearing down or resetting a queue, where NAPI is not
> running and direct recycling must be disabled.
>
> Split the implementation into __xdp_return_buff(), which takes the
> napi_direct argument and is exported for drivers, and keep
> xdp_return_buff() as an inline wrapper that passes true, preserving the
> behavior of the existing callers.
>
> This lets stmmac use the common helper with napi_direct =3D false on the
> teardown paths.
>
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

