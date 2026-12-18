Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F3E606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLIzmnb4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRoJTips
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vSMSxf4n3ycZJzTdhzxzN81KHBPQ8eC5puv4JtXiznQ=; b=BLIzmnb4eYZzRl24iL0N3U7sGU
	ngyojwN9gMGPWhlTMf+FWhriYg7hXIo1RS+01Bfj4THH7nK93smi/fbD3OuEUUrPwi5t1+qtcVTWn
	wROHd7NOyXMXH+hWS3Sieol2G/5y8+ABc5mVaBA7gGRPd7M3RelOlkWqiTwUdC8jBMYJOe2Ph0PnS
	QScYM3QXQhLL8AEsxAa5tY6TbU5oSqGLYxAWseCbZvgJ+9Rny4KDrsJuJqwjosWmNUIts6TeHqNG/
	10whns/FAvGAYrlgtNQpXnpA18C9mUmXxSg/QMdShXCf/zklTbkIf5CJ5Dzw90y7FyYd5kuxEnFoO
	A7fiDCFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTa6-00000001fHp-3ZNe;
	Fri, 18 Dec 2026 08:44:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enT-22Mh;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85DFB622CB;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258A31F000D9;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=vSMSxf4n3ycZJzTdhzxzN81KHBPQ8eC5puv4JtXiznQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IRoJTipslSGRJ3epJ8+3zQPtokznkSmnRL9K4gJDQn/2BuugUc83ixi9I7UpB45lm
	 Q6vEHIRY9cRECehwEJSN9ku4G8mSV7dWYERRDO2vlV3t2W2seq2S2mBgOvWPxd7NNq
	 MPF7A/cnfDb8zKFz5SB1KOH+NHMTv5Qo2xM7xfqqxmcrKv9KxJ+uwAtwuL6ibe0VLB
	 gcmnL+w7oiff0rv6YG3T1hLQgkzLIMUxWnvTV8uUaaKR5osoqQLGDqDsFlTahLvGJK
	 yOiug3kLSAPA7HTfJkgxzOXM2vpFvs93GrdkcF5uo0xqa0kkYI1AyMUM5EGJRR7p+m
	 IPMTBlN75+pDg==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Abel Vesa <abelvesa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-arm-kernel@lists.infradead.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-phy@lists.infradead.org, Srinivas Kandagatla <srini@kernel.org>, 
	linux-kernel@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, linux-usb@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Robin Murphy <robin.murphy@arm.com>, "David S. Miller" <davem@davemloft.net>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Konrad Dybcio <konradybcio@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, Radu Rendec <radu@rendec.net>, 
	Rob Herring <robh@kernel.org>, Georgi Djakov <djakov@kernel.org>, dmaengine@vger.kernel.org, 
	Will Deacon <will@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Bjorn Andersson <andersson@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org, 
	Robert Marko <robimarko@gmail.com>, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH v2 08/22] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
Message-ID: <20261218-dangerous-quirky-camel-eda6d8@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-8-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-8-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:26 +0000, Aditya Choudhury wrote:
> Document the Temperature Sensor (TSENS) on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





