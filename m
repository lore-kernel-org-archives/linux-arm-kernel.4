Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC8D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 21:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbtCtfyT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=; b=jbtCtfyTQuiHV8
	Ff3gyBc7KI3eFWAffEQOesYmsoYU+IetHsfI6AUix5T+WzSWE9cjchwdtcKjUCCYYY2O6jgYS4onU
	h7sAZz45PMIuWdLoo3LKAWWwEqUW8Nv6bV95fq9RPNH8c/GAAvFx2xRuQE42f97zcF/ITgBuEUNId
	QvLzFzfrtz195a8M/8izqWs/Gi7m9FWmTSIq5oiYUjPoZZdjDAt0clRdwO1WyLoGvArMNSayrCAiY
	bDhiZL3iCcGqL8Jxm6/c8IMaoKuw6NzjDX5CYRQBe7dtvA9BgvR3P1u9hxP6gBLyumqvVFzyWBKlO
	5rCsq1Y56u84rTv6+IoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxc2-00000002uWv-3DuY;
	Sat, 05 Dec 2026 21:48:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxc1-00000002uWi-2Ia9
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 21:48:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F16804551A
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D932C1F0092B
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507287;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzpGuUKPutyl196RkUjpVhQG442e0bVUoGAoAZztx5hXVF6tcrYRW+5jC3JVp8pzX
	 pyX/OFm49JdcW5oBrqQ23IhnkVlXDMLXGN6RAVv10QQEaTrnanvfjOZbODMT3iaR9X
	 eUyMWlCK5+wwqjE/B1i/aSiEVZ9+yhSKYPUiPGON0UTH819LGsitlj8UAShAvkJ/ZA
	 AIfiTAgi4n2ZRcob/1Z66Dky/1t9z27RfKL0Q550kIgdxXQJKOZ5IobUOSJkT8JTa9
	 2f1lYdZJScd3KUtekMQcsLPbvd9Y3xDKkFpcR1YEvmqM5FART6xxHAi0oxBiqZD/bs
	 Mhcmyx+Xutwrg==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso14195281fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 13:48:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFb+76R3FmWQNzCzOfRkl8oU3pX+7krF5cLBOIjGQd6gCugEPmRiBBgCXWc3SP006QQJIq1i57vk2fWClptTkxy@lists.infradead.org
X-Gm-Message-State: AB4q+uFSRXglSddb3E0tpe59GmS6k+EsMA4oCmtSRknI1XlSEcc1LFHy
	ivsopdo2ej0UzdSQXcU/dwQ1tvk6byUJPABVaVh2pZCZYQY0E3yqc8JOU/m8he6RjPL1JSnUUTd
	4uYIHWw9lquOjePqlElCZQV3Cl0jO4dM=
X-Received: by 2002:a05:6512:12cd:b0:5c3:6be8:9281 with SMTP id
 2adb3069b0e04-5c379a1e777mr2003910e87.36.1796507286413; Sat, 05 Dec 2026
 13:48:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de> <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
In-Reply-To: <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:47:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
X-Gm-Features: Aa3M54qv8idi6BpF8rHn24qyoEYNC-GO2DofkODMM1D8W9e6G0Hd5UsdP0am2TI
Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: patchwork-bot+netdevbpf@kernel.org
Cc: Markus Elfring <Markus.Elfring@web.de>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch, 
	christophe.jaillet@wanadoo.fr, error27@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, ulli.kroll@googlemail.com, kuba@kernel.org, 
	julia.lawall@inria.fr, mirq-linux@rere.qmqm.pl, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, festevam@gmail.com, f.fainelli@gmail.com, 
	Frank.Li@kernel.org, tobias.waldvogel@gmail.com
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 3:40=E2=80=AFAM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:

> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:

Ooops that conflicts the more urgent series of gemini fixes that is
pending.

Nevermind, I rebased and resent it.

Yours,
Linus Walleij

