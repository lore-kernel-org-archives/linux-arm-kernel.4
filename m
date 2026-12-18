Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558B8606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H6CfJ8Js;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwuZ6h3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rFE68zGqALHn1n+T+5vzcWOmskGSC5a4Pl4BDL7YSrA=; b=H6CfJ8JsmRwopCdAQGNdluJ+q9
	Qo4rAOOVkll2feyKyOtcLokLK3DbxtuZ1q/WV0tVR7yp3C/2DG3ufpfqab/oQOSvSf0ti9RXNfEE0
	89s9/memgu7SS0rVIeYYz4wt85oASgHr12UH2THEQxpC+unlGNbKLuNyTiR/LLZMgHSA1HbdFsWnQ
	jCzA4YqfWxIti/tNekeQ9o4QhQ8Bp0mrKRoaLGjgsnhIsywkv/yqJSTGu2TneOlU8sUU+T7PGq+9r
	i973/WotWeIahy84zfuEqTx/uHHcSwPa1yAwmy5MoGXCBpreiBlP2xytihp0t4hRx0l7BZmjds2VJ
	3aC5AH7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTcC-00000001gE4-0VCJ;
	Fri, 18 Dec 2026 08:47:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTbt-00000001g7L-1KIA;
	Fri, 18 Dec 2026 08:46:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15B0641AEB;
	Fri, 18 Dec 2026 08:46:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70C01F00AF2;
	Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583601;
	bh=rFE68zGqALHn1n+T+5vzcWOmskGSC5a4Pl4BDL7YSrA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bwuZ6h3PdsNUuyBUtfuOC0uX3yFc66gM6ad6QBqBZk52V3hzOe5dzbjapRGGHTjJ6
	 3q2Hi2nTZ7eyXWNpFnmLzJTFBKOU24AxFzP+D1fdpdWhv7Jfz2VNDy+cQcAfo8217l
	 h5NOgg5ovl86hHMpAREEKnxd+ZOdjcQ8NTAMRScTDLCYoeUKO4BH5k/+93XnpTE5wj
	 +8m9QLsDBD58QYOODl5R8YLCzpz/nTrdvxaO2v2F/NYmgljqmPlbB/jfRAnGjfUuCW
	 2drChHpt8yYx5wWd5+sM+bnTk6s6zaZpG5rrwOqf653sIv/xdJRZEYSwzuHJFKtyYt
	 3gvvpp8BhOaRw==
Date: Fri, 18 Dec 2026 09:46:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 14/22] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Message-ID: <20261218-cobra-of-therapeutic-chivalry-51d71e@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>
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

On Mon, Dec 14, 2026 at 11:06:32AM +0000, Aditya Choudhury wrote:
> Document the Camano dwc3 compatible.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> index dcc60562c585..a12eba900895 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> @@ -24,6 +24,7 @@ properties:
>    compatible:
>      items:
>        - enum:
> +          - qcom,camano-dwc3
>            - qcom,eliza-dwc3
>            - qcom,glymur-dwc3
>            - qcom,glymur-dwc3-mp
> @@ -364,6 +365,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,camano-dwc3
>                - qcom,eliza-dwc3
>                - qcom,milos-dwc3
>                - qcom,nord-dwc3
> @@ -550,6 +552,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,camano-dwc3
>                - qcom,glymur-dwc3

You have more instances with difference in interrupts?

Best regards,
Krzysztof


