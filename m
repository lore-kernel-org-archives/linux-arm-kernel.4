Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E486606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aA7wPw5f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dalOgTrA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V9wwRCTsk1FMOpty56Y/Bpxq3bIiEskj6e6bBkLbau8=; b=aA7wPw5fxiP88ZflyKueC7Bttf
	xra4pNNx/T3iWLvwsRZ/ZreptEeJ75t2XbnX/bMNaiFJESpkHUhEdPpppNnyE7d8CEZzwggutTHIZ
	+1m3YFNCwdUKK123WHiWxZcFdXH3GhacJO5V9YHWHaxDyYELw12YeY2/4GhRbLKmvjoqwCPcT9jEx
	f+ZiiHjAy0YGpZkB7ccp6Y/zfxguudPp19o509mG+jxCD8xi3nDgAA8wiYesC3pSJ/G6EMOdzA+QX
	m5vnTK1K6MTUeMbRglSPkDXIaqz4mp4oSv0DuY5Yf2Jl6Q5zPDb2c5EOtGy5cYGC5RoZqVktTW7xY
	+3hOHNkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGsw-00000006lQQ-28ex;
	Tue, 01 Dec 2026 05:58:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGsu-00000006lQ0-3xDi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:58:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1B4443C31;
	Tue,  1 Dec 2026 05:58:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB631F000C1;
	Tue,  1 Dec 2026 05:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104716;
	bh=V9wwRCTsk1FMOpty56Y/Bpxq3bIiEskj6e6bBkLbau8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dalOgTrAf+8CAtpEq6nSmmRQi/ULetAKTrHVPggT/fBVKZ7w3FWvge+j3q71eQ4t3
	 C5S+yX38CsezkfFJpPkJdi8QTJVHO+pqdMI6OzrYE4xNJzSvtsFLz315ljZW9CyjGR
	 Qhf2q+uz2HTcKQAJ1FaL/YLpB2oeC+fPKpbwg1sM5Z70NyNCNBdowiWs+cQCGuUw7C
	 pPVxnS6QstcUkbpwMlQdo9UitVceOQyXmiRfkD3JVHBHu+tOdTlFsNHgkipOCKzJHw
	 391xvuRvTbAMVzOcohNzKoweA/pD827UUmBEeLYkZn974A6Mov4KDdMGcbjPHIZw/V
	 FmDxdq9nmANyA==
Date: Tue, 1 Dec 2026 06:58:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261201-keen-fantastic-falcon-dee5fd@quoll>
References: <20261123125257.111219-1-paul.cercueil@bootlin.com>
 <20261123125257.111219-2-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261123125257.111219-2-paul.cercueil@bootlin.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 01:52:56PM +0100, Paul Cercueil wrote:
> +properties:
> +  compatible:
> +    enum:
> +      - marvell,octeontx-mhu
> +      - marvell,octeontx2-mhu

Driver suggests these all three compatible, so why isn't this expressed? If
they are not compatible, this should be explained.

Best regards,
Krzysztof


