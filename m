Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84566606A6B5
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXGW6Pbf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNBsIwmH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ED6UJwUz7MZwRyAdMP4QB4GFjpPVOokuZeAAx61iV+M=; b=GXGW6PbfpVgWrdzv5L+siYPkmw
	mAHoKiHWEde6yIh0Z3NzyXns4pNMpXCqafMy0amG4dmnW7vYskqot7x0BxcRPqfSM464XvXJrC2Eu
	yVKfdTI3pdcpRqEAFYBgZ7jmMA1Ho3UlaOFDIltplnJv0WdCkIGUNV/IptDRarT84dapHNJquu/aQ
	aQ41KIN7j2lwNDWei5y/vBK6ffVYTbQSglJtFEwHMjycaVQz1oTd6d3DQ0oUfrvu0wUrO0MDwMipb
	ctFs+dAz9E4cN9Gy3OITYe4JdQG0CjvfDxpOAVs3Wxp9gWYC8Cps+O+z28+AeoRX5Y99s8sXTkMe0
	646QO4PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZt-00000001f9p-2QWi;
	Fri, 18 Dec 2026 08:44:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enh-239N;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A888062337;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547401F000DE;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=ED6UJwUz7MZwRyAdMP4QB4GFjpPVOokuZeAAx61iV+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SNBsIwmH3NGrkcvrYMSmtha98gr9qAoZ4plRbkuXIzx9CdQPLaSwazW8w0aMj4pif
	 fosiOUYbKbnI+UfIfYLUD22k4PXGOZ6efdy4Bx53vRw67tW8mMlzbULCsZUBI7QLtL
	 6AVXGz19yIuDSjnmbEhu/+C3MKY3LAeO4fQGtcHqLcuBqZCN+tUgQWmnb0Mk/Mg4ee
	 02hYAQa0DqKZZFVMkEOnTrJVMKCUdLzoJ6/LsKxFqJpQaemePEeOKeBnYYcXL2VU7R
	 qHfDRUseb5JCr09nAKm/RHPuenlbD9a1HwXTNYY9tR1qg2nxJSKBHgkf9O/EfuJDak
	 Rag4ZiUIgcBSQ==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, linux-kernel@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, linux-usb@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Vinod Koul <vkoul@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Will Deacon <will@kernel.org>, linux-phy@lists.infradead.org, Zhang Rui <rui.zhang@intel.com>, 
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	Viresh Kumar <viresh.kumar@linaro.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-crypto@vger.kernel.org, Frank Li <Frank.Li@kernel.org>, iommu@lists.linux.dev, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Georgi Djakov <djakov@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Amit Kucheria <amitk@kernel.org>, linux-pm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v2 12/22] dt-bindings: soc: qcom: qcom,pmic-glink:
 document Camano compatible
Message-ID: <20261218-quizzical-muskox-of-tranquility-50c2f2@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-12-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-12-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:30 +0000, Aditya Choudhury wrote:
> Document the Camano compatible used to describe the pmic glink on this
> SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





