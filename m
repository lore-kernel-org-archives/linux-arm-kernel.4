Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A7D606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0/65LZqr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrB6dL8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z4ifOULr0N6Ff01FolgYs9bJXE2W9oy92XZaLkE5Dbs=; b=0/65LZqrgSjcAoCMHuX+KL72dr
	me8g1zRvfCjYYk8TlSXt4wq330Fr0jASjn1L18LwlNInjxSHP6Wsju87o/3cwHdu6C79AzB8r098O
	Q4tjQe4eUwlp+5sAoMb4oKTgKSMZ6sxHBSp+0JJADcjWpfRXTze21N4LpvLwBL8G6Ibew5JKbrsvB
	wZP8XRTXeI/pRFASEban6AvjbbFrRdtbNOp4+nBXMb5C77kfXFny7Gt7dShP9kDEW2/lqg0Duyf7i
	T72fQzl4ce0Mx5u1bdLrFVF2c9U3t9spbzycKSHhU62JjgZ7RlYM0uNg/EGvAzdzkaP0ztzd7AK5D
	A3G8+Z5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy0H-0000000AUb7-2XcP;
	Tue, 22 Dec 2026 11:26:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy0G-0000000AUaf-1YH6;
	Tue, 22 Dec 2026 11:26:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A4D3612BF;
	Tue, 22 Dec 2026 11:25:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8FCB1F000DE;
	Tue, 22 Dec 2026 11:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938759;
	bh=Z4ifOULr0N6Ff01FolgYs9bJXE2W9oy92XZaLkE5Dbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NrB6dL8xchXdby/NmNxVG81Q1U1tMDQJVL0etXl48g1ywgzTRkvaa8h0BgbQDgsKh
	 RbgIkil6DgZe+XeU5N+beWGo9D9oEZ9gZffb1WEppSfHlxmEBbeBW0vkpGPqedlIoT
	 bpDK/bHk371wISjA55e5wZrqHmLRu4iQR07ryQCMu95FtERyzJeB3EzkMDms2FS2l2
	 9wbBdpnOGuf6BBjJY1Fe2E+g0lXNLvSJhIZKgjaBldQi6ukvCP3oGWN5pRsJe3luxa
	 jCuIpzBG0ct5TV5D7g8osmm3qvY2SNvpNS/7N3lc2P0KeXOSsETWrrrOr/LDjyPRxk
	 h6m1QQkPDeD5Q==
Date: Tue, 22 Dec 2026 12:25:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jian Hu <jian.hu@amlogic.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: amlogic: Add SC2 PLL and
 peripheral controllers
Message-ID: <20261222-woodoo-merry-finch-9ebdbb@quoll>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
 <20261222-sc2-clk-v2-1-028b71d9e1a6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sc2-clk-v2-1-028b71d9e1a6@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:07:53AM +0000, Mayank Raut wrote:
> SC2 shares the S4 clock indices for common clocks, but uses a different
> HiFi PLL fractional base and lacks the demodulator clocks. Give each
> controller its own compatible without an S4 fallback.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Can you slow down please and actually allow people to review your code,
so you will not make the same mistake in 10 separate patchsets?

My last message here and I drop all your other patches.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


