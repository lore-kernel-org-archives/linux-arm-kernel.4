Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143BF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNFyLP6g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuL55YKH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X/meyPS3xp98nrqHw+eaY9CSvQ16KSp4SuV5ABzJ+9E=; b=GNFyLP6gwpJw9qKWVGej1AYnV9
	yZauBRmlCCGjhsIOUzZfBnFztwrCp1c5r5hFc9p5G01LvhezxSPVY5fzKKUy7ZjRusG6UM71Nmwa9
	CARYWlecqiqoI0snecmFtuOz0LTQUsiXcBTtUDFH9CV2t2FzktnIXhl+porHUl3ou6NipixGTvewN
	6PTzeHDqLr54HWRqI5lrT76AyDVtHec2mnuQKq1fs5oPE8uZlRnhUZqlZPEieEf7krziRWfE/mq6L
	dBvscHbPPD8BiXWk1iDRDlx3FgO/8NZgFh+fOUy5GfLlQJf5Le/enQCeTRFspU7I6m16fDxtpJ/sj
	NhmjoaSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKr0-00000009dlf-3mjo;
	Tue, 15 Dec 2026 05:13:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKr0-00000009dlX-2QhI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:13:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 522264127A;
	Tue, 15 Dec 2026 05:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAFC1F00936;
	Tue, 15 Dec 2026 05:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311614;
	bh=X/meyPS3xp98nrqHw+eaY9CSvQ16KSp4SuV5ABzJ+9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KuL55YKHHKhInandKsrskMCYLKK+1AZIbJ4gkR1/zBol/Z1BhFfm2SoY9XbiEFW8B
	 Hx/i+pcoW47yAbP/8plu+9eZ9OxcvdMdEeLPcbIQZGsJHy+FyC0JGGhiAZ8fnw9ori
	 MASeOZOY3mxi8z8mEduI1JT4isV1T1DqoJWtDnaMI4jxb2NAKhW6LUgNEyo2Ihera6
	 ja9lDgFia/yL7LKSQaAo4o6CoTgUSLWHUbTR+pVSDoVbeLmigV/Hf9zWcKBQdzLRsH
	 fLWjlf4iMra8jiyDGeOXHNfEkzrOmmkX31bP+batmuw9KGyfWyzAUvDeL+k8+4ytXO
	 XiwgVv93Quusg==
Date: Tue, 15 Dec 2026 06:13:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Romain Perier <romain.perier@gmail.com>, 
	Rob Herring <robh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	Daniel Palmer <daniel@0x0f.com>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, linux-arm-kernel@lists.infradead.org, 
	Daniel Palmer <daniel@thingy.jp>
Subject: Re: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix
 #clock-cells
Message-ID: <20261215-portable-fluffy-narwhal-73abb6@quoll>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
 <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 14:58:29 +0100, Angelo Compagnucci wrote:
> From: Daniel Palmer <daniel@0x0f.com>
> 
> The CPU PLL has a single output, so #clock-cells should be 0.
> 
> The driver registers the output with of_clk_hw_simple_get(), which
> ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
> the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
> dtsi"), and its consumers reference it as <&cpupll>. Only the binding
> says 1, so dtbs_check warns on every MStar Armv7 board.
> 
> Changing the value breaks the binding but not any user of it:
> - every in-tree DT already uses 0;
> - a DT that followed the binding and used 1 still works, because the
>   driver ignores the cell.
> 
> Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> 
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





