Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228A4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xt1tYwvD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhjTm2Sl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EydnetV1yqIihsasFJcMUzoqKm/ALEgw4PPa197kKno=; b=xt1tYwvD/T8kgPxpomuKUvIXMD
	2Tje4zyirAvQ8jvLgxZDHzRaHxZUOJttDAGMlM51T3NMtvnVbfE6Qx6x9x/D0YO9EV8fPeDWc6ete
	9CMtGTW3YMfmSjoFBoOcXVNfSInmJtE3G75aMcv27wvfcGq+aARW1Cugem/ctanG1IPzs/qSCfdyf
	aY73Ts2CMwONFRE8cO1nLxNwfYDc4L7dh8c279tAj96ajgpn2MA4KLX+T2T8FucYdYwepnxwXcjDN
	WjMI8cbvavVhaHoG/O6XtPprDWV41wBSxEKoJQu9fgVSFV4Wz8JZPXh7rxVrJkXs7Neo46dwXJFYQ
	QvUj+b8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvHK-0000000A5fd-0OfH;
	Tue, 22 Dec 2026 08:31:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5LL-0yb3;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 739A8440A4;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667361F000DE;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=EydnetV1yqIihsasFJcMUzoqKm/ALEgw4PPa197kKno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhjTm2SlxfvpqJ4jdF16c3zpb+jfYPs8zNJJJzFcpN84q9BS3b7L0Bbi5Kus9AgZO
	 sKr50DTcD+f7g604IKOK8Z7x6Q7RC2X8wwf/Zj6mGkKOTm0Ty5bJk1kflbg+kIHPga
	 fWCP8R2hptdDRSuf8B6i+f3ivSnzJBzhzbrx4yze/AisuzznqG7b6QPQaC6SaEh4F0
	 1VUXCUwWulX2cQxurGw3VrsG9dFm98XuOAApLEYjEgQp0Z9rIhtXnVRz2+8s0eEfRA
	 GDcAJ6H4PI3devXuV9T+e3/EYhU9I1ExqwhtY/D1qLEcSB/dT+0v1wyKBjXvaEsxOc
	 QdSUJO1RPsd2A==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-usb@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, linux-phy@lists.infradead.org, iommu@lists.linux.dev, 
	Bjorn Andersson <andersson@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Vinod Koul <vkoul@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Will Deacon <will@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	linux-crypto@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, devicetree@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	dmaengine@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	"David S. Miller" <davem@davemloft.net>, Georgi Djakov <djakov@kernel.org>, Radu Rendec <radu@rendec.net>, 
	linux-mmc@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Abel Vesa <abelvesa@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: Re: [PATCH v4 15/21] dt-bindings: dma: qcom,gpi: document the Camano
 GPI DMA Engine
Message-ID: <20261222-stereotyped-native-zebra-548d66@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-15-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-15-69333fbc3230@inferno0230.in>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 03:58:15 +0000, Aditya Choudhury wrote:
> Document the GPI DMA Engine on the Camano SoC.
> 
> It is fully compatible with the GPI DMA engine found on SM6350,
> thus using qcom,sm6350-gpi-dma as fallback compatible.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





