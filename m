Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C9B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EiCEtaw+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Omjxj+51
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bb/3WObJwZ/Hh2kfO1hnTXdnU6y99eTG9rq9rTDsPCI=; b=EiCEtaw+TfHviNvicv7Zuyyfj/
	uR3xo3h02c5hVpwtQHTqK00RNy3BvVGk5Swo3uW8kRGiDx/AfXrKTCw5bZBYExKVil7P9SAbuynmP
	+F9DtR7/mY5ALSo6tzgsGkyQMCJ4m/dr2+RxgFtVzQrlVXn3PWHf1fz6eQgySUyXyu4Uqu6qEaC+H
	GgLJcaClNKq/ElrMXJKdzSwu7iYvdpn6MHrRwAzSdSaq+wk3pK7zx7XWyPtCEuqeX35Iq+aCZXLtT
	+F1f2gezlXPP+9Hs0iI4qrKYj/6B7p7EDNMCzZpFokjMMGtYB67c9dGcw4WLY4mHYf6PbykrwZsoh
	m8hauI/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYci-00000007Rrp-08gb;
	Mon, 21 Dec 2026 08:20:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYcg-00000007Rrh-0bg5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:19:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2938403D1;
	Mon, 21 Dec 2026 08:19:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1209B1F000D9;
	Mon, 21 Dec 2026 08:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841197;
	bh=Bb/3WObJwZ/Hh2kfO1hnTXdnU6y99eTG9rq9rTDsPCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Omjxj+51RWlaJpyL3dgQIh471lIu2cxZJ8Xj0FSj/Bwv7pM/6AyqbVbsLhwLyT+fI
	 2Wf+m3cAjSVhiLeQ2YQMFF2hoqNibH+vJs5kPOLYGYMBYxRalLl2eNFYB6N1DYhkm0
	 ZjxLmSh9yCDbMNhhk8Ob+l1lyqaVm4jVAqvW1XfBQWEFHKsFCmo+FMTB2e8wsrg+Xm
	 jAzlM7zitOC/Ff6/SasomoXiPJOys0bSEuQzVVCxcqsxwFzw4SIEi4V7zrTTAlnlCi
	 OLjYhmS+ebHtX1RLGPqrZRi9C+Zw33FjvULA1SZ0ddVBHqRUaSjMrRcFE0v4Yv4Kgb
	 cZaQW6Dkr20lg==
Date: Mon, 21 Dec 2026 09:19:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, sboyd@kernel.org, 
	conor+dt@kernel.org, peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: clock: exynos7: Add FSYS0 USB host
 and HSIC IDs
Message-ID: <20261221-neon-catfish-of-mathematics-9feec1@quoll>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
 <20261221-clk-exynos7-fsys0-hsic-v3-3-6e9545fa24b4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-3-6e9545fa24b4@gmail.com>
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

On Mon, Dec 21, 2026 at 12:35:08AM +0000, Jiang Tianyou wrote:
> Append the HSIC PLL, USB host and bridge gates, both PHY user clocks and
> the 48 MHz, 480 MHz and reference outputs. Keep the existing USB3 and
> MMC clock indices stable.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  include/dt-bindings/clock/exynos7-clk.h | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
> index fce33c7..1e61088 100644
> --- a/include/dt-bindings/clock/exynos7-clk.h
> +++ b/include/dt-bindings/clock/exynos7-clk.h
> @@ -138,6 +138,18 @@
>  #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
>  #define ACLK_PDMA0			9
>  #define ACLK_PDMA1			10
> +/* USB 2.0 host and HSIC */
> +#define FOUT_HSIC_PLL			11
> +#define ACLK_AHB_USBHS			12
> +#define ACLK_AHB2AXI_USBHS		13
> +#define ACLK_AXIUS_USBHS_FSYS0X		14
> +#define ACLK_USBHOST20			15
> +#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
> +#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
> +#define SCLK_USBHOST20_48M		18
> +#define SCLK_USBHOST20_HSIC_480M	19
> +#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
> +/* Legacy count retained for source compatibility. */

I'll fix this.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


