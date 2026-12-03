Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BAF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b91RQYP4;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=k0dQb0Fl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Oh+FL1ja
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=; b=b91RQYP4XR5tvT
	aUC39f18vxnozreLkG/dKaABUlfkk2de9bjgNv+s0z4qGhwBMtkyWpQlPL428oK7m7GfLtKSWeRQl
	Bh0eYVnEm21ynofkfNGuDFl90havDiI8ZZ8/OP1jyUBV2W0XHLBs+lB8hjiUTfVdjugm+170O3WAw
	Nhw5LBVyq3sZVF81ZftlaoecpfGTlM2QjIdMD7Wm7CjEwREw1hh9DXTYDqYHkT7AXok7qUfcHq1Ok
	RuKpuaVSQWYZcBiI3QlL80I4nYWwoGqBYJzGDsJg0E5XfGjyFIYl44hAV4V2eZbZMcGt5BtOpM+M8
	8e3Ov5epC7fbPD25Oz8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Ne-0000000FEgE-1e5O;
	Thu, 03 Dec 2026 16:09:58 +0000
Received: from flow-a1-smtp.messagingengine.com ([103.168.172.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Nb-0000000FEfl-39bR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:09:57 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.phl.internal (Postfix) with ESMTP id 601B51380217
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 11:09:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 03 Dec 2026 11:09:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796314194;
	 x=1796317794; bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=; b=
	k0dQb0FleUdCbweGs+OquOqsx7s7l3WnmINqUIPct/y32Kb+Qr6Xqr6zRcAYOYSQ
	evNpeYlNb76lpChZXQKoieGRbJTbTTiWFSDb7ilTkeIQP9hFb8bvnktF6PcB2BRx
	BAOVjVzRhZEpBkOV5tvMijWMQEIybDaLd6ogo6ppcmFvzxm9f0Z1QabojolENIhG
	ESBPJYXEocDr4dMla1tq7z9IvhySx5ELPol+4xJPMPBHuD6VaYPj80CqqIpBW/n5
	u7rauFizjSUdcopVdfTAbjNhhgnuEZfVqAtyesNngjUzA/yB1hSqRJrNM/dvSfzG
	tdSKuw0H4E7+eInaeXQB4w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796314194; x=
	1796317794; bh=i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=; b=O
	h+FL1jaKmZd74Fkqv5XH1RTRb8kyLXsWGffgPcR1k1B6/6km0inqxkHLCVKrYC1C
	skhfMbmcKlGkadp8OzqXiZON3O/xwiViKKTE+UNE+1XnWC5ABamNZm2vhy7zlwsv
	YTkysgjxvK/FJewW11nCab0+7u0vTAXOj8D3HC1URNtKLF9jSUvSenjbebmLCWIA
	bw99YMKZ9nuSzLXw+kxf72ru+/yfwlkxqPESYgAbg/KW2hkyUbfqOWb9deI+swHN
	VUcF97JqwsurHvnGT2cIplfw2i2dgYYYNhRRh4OQ4eEWbYNrx9LH/wyvohcS+YFn
	W+ZnXVq4idjyyq/dijvsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796314194; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:Y3vfB/5hbJzg5FyAqI7kRg4+o6R3iZm7nnujITQ8jrJofTV
	/DtwSuqLzty8SLAa29vNufIvhMskPj5LAvFiq6goOMzuqMxnv9K0cAbiiBLPmwG0
	uPO0X3joUbEwatUBt6UTvV4W4fV0x5s3I4dqt2bPbB8UOvIwcgRzl90cPhvjNskd
	NjMkWKxH7AKfBp7QxaIQC3jSn6OTtWOcgjx+IWifc9BFkMKJ00fj5ziACcjijxXJ
	wFZ7JG8HQbDuRYxBZjk3lDAsiC+cNCLNpEf8otJaFlrxG2FjTBJ6+jUNpeGCpmJs
	cWMCLo0vc3AsbHXVbLmOPt7YWTfCwnWtortQCcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:W46vTqHHacllxzoxrD8FT0kWdIr7ZuVKuwKR0Hd9g0s=:i0sXxe041E7rJ1SdDgETS2rC0Z564nF254qnrydg7Zc=;
X-ME-Sender: <xms:UpQRazqFp_dPU8pkfziq8Isk2jV-IdPJvUAhllbOUHumEBG5XpOU6g>
    <xme:UpQRa1BMhh9nm2OfW984m4Zare3_8KOMgYDx1Ic4sqE-B2pGWuGwnfZlnHTZ6C3Fj
    qvFRNJueQf8M0DTGhcrHIw-CDC0zODOvGE2yxhbVN-sJBt8oemAXmL_>
X-ME-Received: <xmr:UpQRa1xiTM0CF-PAEWnKfrnZrON1aQG7cSpC9ebfxCJkIsxiaRi25fpSuqY>
X-ME-Proxy-Cause: dmFkZTEmbmnMCjPr4lNylsXAGR7VgTNw5LPstguKAF6NY4oJDGPAS2xohX8Wdqxy1fnPwL
    IImbQg0yiDQGJJR6aPfsAp9U4gzKSNZinmJQ4JKWDWMso5IANwg6juYDb7lKLsxK8f872I
    SXiqPwYMs1KfqZHxyqbjALewkI7yoLo6fzfdU2wehWgn5UbHaNzQy09iwiX8wC5/zk7Y2T
    7Du1tcukrNpJLY/GTdoGfdNppzluFeHSwBppTlfHQ8p3D77+C3Om/kfMPOUFpAAmPbKFR5
    a2wumR8r5Zv7xsUUFJM5Z06XZMi+p1oduYwIDFghCoWzydSvm9KnT/5CkkrXATumTaPzGZ
    t9eHrJP7DvLyCr8dIXm9mUXkjvISSSCyWiz/l6YfjE30EPz9QmEf5DGpGnQYnZ7/WjPPG/
    +U0LXNltuaq32ejW23JBY3EYjhAFZA2Eq2kncEK7x9p0ao5YlKQgmik+uEC65ArYgFqv4Q
    i3wFvL8Q+IRkCgJ5F6WxyzMllmHcQr4Ted7P0y2+pjlSkNguWVMmXNROZ/Fg9oq1wS8f/g
    +R2LmfBmQwSjQlEMFRwuezyU3XVZqCPzAokv6Omh3/7kZtT3srepgZCq97iI2KrM29K76e
    6iefywhgl0yY4i936gLK/7OUInKsaFTTEYgJ4yW9tACumX2l4XG81D0gz/bQ
X-ME-Proxy: <xmx:UpQRay1l-Gl13yhnvzwF9pGvTdlDAQLuYt0lqqA6Z8pW08CEnCFndw>
    <xmx:UpQRa1zw1CMxmekrYqXfjLAAndu5DHuwFtP1MFz3_mI487iBoUfbQA>
    <xmx:UpQRa5HTITYSFT05MUvyFKLnvzxztuffob6Lsxt9pn32kwg5BWD27A>
    <xmx:UpQRa4a6dIqMLFc0aALBMnTB0cAVdO2VGzYbFX_k2L707EGX_A3RnA>
    <xmx:UpQRa1Dd0kmI5_dilSmSQpZ0JqovTg8V3oL6fdJWvxxjouCoykf1XFXH>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 11:09:50 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: sashiko-reviews@lists.linux.dev,
	devicetree@vger.kernel.org
Cc: robh@kernel.org,
	conor+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Evan Zane <evan.zean@fastmail.com>
Subject: Re: [RFC PATCH v3 2/4] arm: novatek: Add NT9856x SoC support
Date: Thu,  3 Dec 2026 16:09:42 +0000
Message-ID: <20261203160921.276c1e52eadf.evan.zean@fastmail.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <sashiko-outbox-248148@kernel.org>
References: <cover.1796311961.git.evan.zean@fastmail.com> =?utf-8?q?=3Ced7f3?= =?utf-8?q?15745d79e3f223fb8a62c8babb0d2ba9e3d=2E1796311961=2Egit=2Eevan=2Ez?= =?utf-8?q?ean=40fastmail=2Ecom=3E?= <sashiko-outbox-248148@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_080956_047004_1EA154DB 
X-CRM114-Status: UNSURE (   8.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should ARCH_NOVATEK and MACH_NT9856X be placed in arch/arm/Kconfig.platforms
> instead of creating a new arch/arm/mach-novatek/ directory?

The device tree in this series describes only the boot CPU, and the
interrupt controller, timer and UART all use existing drivers. That's
why mach-novatek currently contains only a Kconfig file.

I chose a separate directory because I expect follow-up work to need
some Novatek-specific code. For example, bringing up secondary CPUs on
a multicore Novatek SoC may require a SoC-specific startup sequence.
Trusted boot may also require early kernel setup if the firmware uses
a Novatek-specific handoff to Linux.

Would the ARM maintainers prefer to keep these options in
arch/arm/Kconfig.platforms until the first patch that needs
mach-novatek?

Thanks,
Evan

