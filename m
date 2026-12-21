Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA37606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N3MTSCc1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRt/P1Px
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=el5Edifv6vMmz94P2pgXMZyZQy/t0GX6ZqjrjbsN1ag=; b=N3MTSCc17UBP0i4HOPZiW6pcWx
	3BI7jq205ZGUMp3ULm+vPQwz/d3MgnwgQtXAsP9RGfqWVgXpeqtTe9eV+gi8L2t9ldk/drho+Awpm
	IGaUSxNzVjah96b1+CxgURnCIf8VhU996O3Ergk1uA3Zli79yegtDeyM3R39gXh+HD0N1ePdCTAwy
	zTdcv5EteDqn1edGXEsZWV8UKla3jvu+uQ/a/gnYwox2OFuX7MyijtF5nPdBoErPwAiJ4+sCtMnuZ
	5kfzpxkHaci3Ib0oCGVhvrSDJDuuTq3XFybTzE3WBRwLiYbK6lbCZvGZh2w1NDM70Pkp1Mp4lmX2v
	cFJnZqsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYXx-00000007RZD-1ndJ;
	Mon, 21 Dec 2026 08:15:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYXv-00000007RZ3-1Gaw;
	Mon, 21 Dec 2026 08:15:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D1B7408B8;
	Mon, 21 Dec 2026 08:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4070B1F000D9;
	Mon, 21 Dec 2026 08:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840902;
	bh=el5Edifv6vMmz94P2pgXMZyZQy/t0GX6ZqjrjbsN1ag=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LRt/P1PxcGKgAMzyWHKSusyrOJkT2oo349qgAT0ZCxn0+1ZdkvS+5EK2J7uEO6Myp
	 JBpfO1GFUuyaepKzQFAqW0ncO56N5dCXfNZxKySErlq7+NxiUdLJbXsZRBaSrR6+JL
	 GWZr2bVIyy2Xg7Sflzh+j3UyaF6MYylp7ObccQgVOlGTwkO4VsRi/FQZ4SROQcsGLR
	 hKZzbQO4lrMbNSJ7rlCnuA79JbtT3KBi9Lsfx+sTqSvU4YER3WQWySTwtvgWK/csZX
	 uX7TerPqR1Y+TTYwocqizhS3S3mhrsXQr4RdH/XQAQZmNqmiw3qOFGG02jy7JG22fA
	 bcDAfbbLJe4xA==
Date: Mon, 21 Dec 2026 09:15:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, devicetree@vger.kernel.org, 
	neil.armstrong@linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Message-ID: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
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

On Mon, Dec 21, 2026 at 12:35:11AM +0000, Jiang Tianyou wrote:
> Exynos7420 exposes a single host HSIC PHY at index zero. Describe the
> reference and bus clocks, three bridge clocks and four functional
> clocks. Isolation uses a PMU bit and there is no mode switch. Keep the
> two-clock interface on older SoCs. The internal HSIC link has no VBUS.
> 
> The Samsung Exynos7420 device tree lists these bus clocks on both the

Does it? Where?

> host and PHY. Keep the bridge and 48 MHz host clocks available for the
> whole PHY power sequence, which also programs the host interface.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
>  1 file changed, 51 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605..0caf417 100644
> --- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> @@ -20,6 +20,7 @@ description: |
>      2 - HSIC0 ("hsic0"),
>      3 - HSIC1 ("hsic1"),
>    Exynos3250 has only USB device phy available as phy 0.
> +  Exynos7420 has only the HSIC PHY available as phy 0.
>  
>    Exynos4210 and Exynos4212 use mode switching and require that mode switch
>    register is supplied.
> @@ -32,17 +33,34 @@ properties:
>        - samsung,exynos4x12-usb2-phy
>        - samsung,exynos5250-usb2-phy
>        - samsung,exynos5420-usb2-phy
> +      - samsung,exynos7420-usb2-phy
>        - samsung,s5pv210-usb2-phy
>  
>    clocks:
> +    minItems: 2
>      items:
> -      - description: PHY module gate clock.
> -      - description: Reference rate clock of PHY module.
> +      - description: PHY module gate clock
> +      - description: PHY reference clock (12 MHz on Exynos7420)

Drop "(12 MHz on Exynos7420)"

> +      - description: USB high speed AHB bus clock
> +      - description: USB high speed AHB to AXI bridge clock
> +      - description: USB high speed AXI upsizer clock

I have doubts these clocks really are inputs to this device.

> +      - description: HSIC PLL output gate at 480 MHz
> +      - description: USB host clock at 48 MHz
> +      - description: HSIC free-running clock at 60 MHz

Best regards,
Krzysztof


