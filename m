Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B183F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2C3CXQD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7zYMKel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y+Uatqn+RsG0QaOoumaatroIu3lXhwzVgNG2FP7PR+8=; b=L2C3CXQD2E4hMr
	awDXyQn3EAxW0UgsA/YMjfFzUrjklhDwFoN8/3OUX7hOc27sMapZWrMLvVtn8NYIkNSmIZGQ8NOtH
	fOLDv+tePOXigsSpTmtafuYh2hgiIa6yjzmHqj1yDL365GlbHNTSFLYNUVuzdnFfXNLMlrRJKXG9l
	++veVvfSCKJQk/QZ+bISYBjYqwa746WCUwCREVXNkgzIxNbNhRggj04WYmQHuHwV6IfaWGpn8sp9c
	WvGBjaSdDc+XPFp5xA04F588VufDLXgE3TZjfnLxQD1hwLvRWwIF/RvU0WDEiCr+o6gWRcajNAcVj
	ne87EX0az9gy+HmTH8bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJa0-00000006Xfu-35EY;
	Sun, 20 Dec 2026 16:16:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJZz-00000006Xfo-2iRP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:16:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0DB3743485;
	Sun, 20 Dec 2026 16:16:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9B71F000DE;
	Sun, 20 Dec 2026 16:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783370;
	bh=Y+Uatqn+RsG0QaOoumaatroIu3lXhwzVgNG2FP7PR+8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B7zYMKel9pH+rdG+bcGJt5FbyKHI1e0iBqFBOowPUnt0pL29zdKNisWdI/SIHdoLh
	 rczbuXVnEgY+iY7lU8RkidIExs+9SJOIy9tgKbAdrllboWW/1vko12Gu1vmM9W+sH9
	 VkU7CA6+TBLGshIAHsW9rI6K1yoTrSkBA5JHCR+lQSEEiTIabALpf3cLox3vd2uWS6
	 vyBK4IwoGzGRh2zKIaRMFMmHL7ShxBJeM3TWfNxWC0FgRTVg2n4RYebL3CjjvKeoTI
	 IMCRCXhPkBMRFbbREeFd1n4P4Y+eTgulAx2c5IpHDHL6OxVjW8jrUF/tzUp3aJdpxj
	 CMUQJYYrk2/Dw==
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
Subject: Re: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
In-Reply-To: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:16:07 +0100
Message-ID: <87sdzsnd14.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com> writes:

> Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
> net/core/xdp.c so it can be shared with drivers. The frag helpers
> (bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
> bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
> xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
> xdp_frags_shrink_tail().
>
> Add xdp_buff_shrink_tail(), which handles the linear case too and is
> exported with EXPORT_SYMBOL_GPL() for driver use.

Makes sense to share this with the drivers!

I do agree with Sashiko here... some kdoc would be good here. I'd
mention that the helper can free entire frags, and that the driver must
account for that when recycling its buffers. Say, if the last frag only
contains the FCS, stripping the FCS will release that frag. A driver
that keeps track of the original RX buffers needs to account for that,
or it might end up releasing the same frag again.

We recently fixed a couple of bugs in mlx5 [1,2], where the driver
dropped references to pages that XDP had already released.

Not a blocker though.

Acked-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

[1] https://git.kernel.org/netdev/net-next/c/4f7b3d64ca10
[2] https://git.kernel.org/netdev/net-next/c/93f42aab9212

