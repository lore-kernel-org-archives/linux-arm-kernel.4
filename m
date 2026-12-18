Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9CB606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yvj8shVh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRPg4E1p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MMPagUgD/4EnSU5iJvD4k6cZvb9uR20xdyDydP3XsOM=; b=yvj8shVh4x8XAIi1RR9Npgea/a
	uszVihvNsNieHpSISZ/89Lemj2PpTcQaEdE5kREd12p6RLiCMVxmYNQI49qLJtvkmnjx/Ri83pBEp
	+4v8+Zed9tsJeJ939uLj1sKyKS0XBjhnmdLwD/Cen0tt4cpd5S0R4CEr5deHX05QZLJMY1PukE6Av
	a0cIX+kmz0tkbp9aS0KoDreB+2c00wF58OZPxnhbTOFV8GRSidYqqEi52qslu35D4+5sLXhbQWCwm
	VQcgWUHvwtVeQPaEPPJr7uCK0DMgW7Kfn2pOIVBihQsB+djIsugLYLeuJ7IR+fRDKchUAPrtcpgbV
	dODI3t4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj8-00000001hBK-12PL;
	Fri, 18 Dec 2026 08:54:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj5-00000001hAL-0Xs1;
	Fri, 18 Dec 2026 08:54:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C4F84428A;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4C51F000DA;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=MMPagUgD/4EnSU5iJvD4k6cZvb9uR20xdyDydP3XsOM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YRPg4E1pVi6xDilcgDNx3/nvjzpPIj1m0O3yx1ZGTY/hLTcPwD8clXGU5yIfJQ77a
	 4/3hCOMMk+CDCcpmKjJITNz5VSbD9o59zFbiPheIdOICzTKYam6bWcsjvW81lEYRFt
	 rHSsSOY801IO6IcWxSzHpv1ggIxRwoP7m2maHsBxXy3Hav+8ZHrNjCORT8owEXw/9L
	 UKDaaD48641aIaMAUfFnHc1ifka412Z8CzqpqT/9SOBiDWMV14qsoZX2+UL8zAvYhi
	 cLbR31ZcfRgVBsQLANc/Ei/r7gUiJPyeTx8nhzwIWYmAORHjbnbG2/uaQmffVpI8hR
	 pDa5nIL7QoAYw==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Frank Li <Frank.Li@kernel.org>, linux-pm@vger.kernel.org, 
	Georgi Djakov <djakov@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Radu Rendec <radu@rendec.net>, Zhang Rui <rui.zhang@intel.com>, Will Deacon <will@kernel.org>, 
	linux-crypto@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-usb@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Ulf Hansson <ulfh@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Conor Dooley <conor+dt@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-mmc@vger.kernel.org, iommu@lists.linux.dev, 
	Konrad Dybcio <konradybcio@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v2 17/22] dt-bindings: crypto: qcom-qce: Document the
 Camano crypto engine
Message-ID: <20261218-sincere-tan-goose-ba1031@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 11:06:35 +0000, Aditya Choudhury wrote:
> Document the crypto engine on the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





