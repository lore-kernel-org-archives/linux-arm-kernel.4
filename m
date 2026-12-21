Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52880606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nd+6MeTy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElKI4amt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UWQ+wypWbzyi5G+piWsszCR/xWnFiZekMLBAhZSFPrU=; b=Nd+6MeTyoBWaBcBbeDAHiywxta
	mE+BkzClYxmBvcG0CeQv7z4BgPHrUcTtzOkvMdV4F8vwqnLsMgpj8zCwtATISpNjqQaLHM01oQpPq
	Oia/TnLqrrXSW+CKH0IyVJpBcBI/2z92nlgy/fH1j2kLVD3lG0fGa51VwVnRhSwKr/MhlyOSrSwGh
	iACU0LHkBF3sJI9ysMW2ugjutdMa007ctXVToVCpd8s1v2OXh+EONNaCLBpo0s2cjSyrSAPvpDjoj
	U3g0P9zbpeKIjTsUfBoGq3FTFFdtkBnDd7jaYYfcVzZ2sjGIvnxrFu2Y3lrg8X+2igTxOm4rnPqkU
	AL2cYRqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZhQ-00000007bYT-1Kbb;
	Mon, 21 Dec 2026 09:28:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZhP-00000007bYK-2KRh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:28:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B387B60DE1;
	Mon, 21 Dec 2026 09:28:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92EA1F000D9;
	Mon, 21 Dec 2026 09:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845334;
	bh=UWQ+wypWbzyi5G+piWsszCR/xWnFiZekMLBAhZSFPrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ElKI4amtVkxDQ/jAP8B9An8IwetyQmC8ycVZEeXDgds/BkaQI2OVoQTuWod58TG7e
	 Qn2HH5l0ckTRWQtOSnweN5N+bEwscVh9rc7jB0efWD+QXLtAmrB1rAIJEC34GwqvF0
	 3x5z2p5RsBn9cDgkIWN1EW0joXyk/m9q7oalNAEkjeKfVeKa6j72t/uvA5JupKkRTE
	 fx4WyUx1mLrEVo2l2UY7CIoOTEy4aXUL1sAoA/R9B5pQAgZrbQPs2CFSWFmDGzObQP
	 YTzPOeKujON5lE0Kh6zQMHY2+HKaW0vsQrWqymW8VJeVAPjPMtsS+kmd5eMlTqi7L8
	 pC9M1kEKXIPuA==
Date: Mon, 21 Dec 2026 10:28:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
	bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, cw00.choi@samsung.com, 
	conor+dt@kernel.org, linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART
 and SRAM clock IDs
Message-ID: <20261221-brilliant-cricket-of-mastery-6ee0dc@quoll>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-3-b3c769a3b702@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:34:52AM +0000, Jiang Tianyou wrote:
> Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
> clocks and the audio SRAM controller. LPASS needs the SRAM clock
> alongside the existing audio DMA clock for reset. Keep all previously
> published IDs unchanged.

I do not understand last sentence. How could you even change any IDs?
What is it about?

> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h | 6 ++++++
>  1 file changed, 6 insertions(+)
>

Please rebase on https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

Best regards,
Krzysztof


