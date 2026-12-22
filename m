Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB9606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tQedZSxl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLn16iKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dxPRHQEwsT6vzQHQ7o9zpLY5N75+Z4siTEYlSQWYePo=; b=tQedZSxlmgiiUdC5fRbcVbyia2
	ihSvhg83PKkhbnL08xbxNMcqzq28I++mqCb1GSq4M3Ik0yXTjQybvai1IzquqyVGQYafvrv/JBzor
	iJ48Qi+r4zdIFkHjnSBjkGUEfrKsE+Np/FjwWxf9Qch7caeofUAQXbDoeveUEXvP8m6BbyOAgR4XZ
	MG5WPw0cW21yBFQRESC2VPWThlczahu704zTKa5pBa8xKdvxkr3s1ofJbyBdkWT7HJuz0honSupQi
	FWmOyKhjUVngIrhr1QPZ+ysMJm1CyJnD5sqPJxddb3Nv7xIU8uU9zmuG38t/WRcJZSJ7t4/uoNlTT
	FOcZUW8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvHc-0000000A5uf-3iiH;
	Tue, 22 Dec 2026 08:31:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5L0-008b;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67D0843962;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628571F000DB;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=dxPRHQEwsT6vzQHQ7o9zpLY5N75+Z4siTEYlSQWYePo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CLn16iKUfAwG528MnyBajeiQr9kLo9bOp3rhS7waOqs57cAopzoPNUiwzfHcdEHn0
	 w1ZfikQxw9/r33RWM2ymZEF8nYV3+r8Pnrm4vIzTcX7Q2vLRqePEtnoXVVUevnPeMQ
	 tP60IA6tr9IdiDTdEMEwrDRblHr3ZVYrExBOMkdJgcN90RqZ0cmtBdeSLRG3f/XZgy
	 TsEXefR6JNfL0Z5kQai5Kzswn2M5avk+vlOzNeDfk7MWMySOn3AIBM9yeG0QRY5Gtg
	 xH5o/2fYgU9r736yLwJAylgejWquU/wRAL12SYo68/wCKOxn/OMCnxddwA6txPcN51
	 3l1e16dJ+nySA==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Thara Gopinath <thara.gopinath@gmail.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, Zhang Rui <rui.zhang@intel.com>, Frank Li <Frank.Li@kernel.org>, 
	Will Deacon <will@kernel.org>, Amit Kucheria <amitk@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Guru Das Srinagesh <linux@gurudas.dev>, Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Georgi Djakov <djakov@kernel.org>, dmaengine@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Robin Murphy <robin.murphy@arm.com>, 
	linux-phy@lists.infradead.org, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-mmc@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v4 06/21] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <20261222-legendary-spiffy-eel-72c9de@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:06 +0000, Aditya Choudhury wrote:
> Add the compatible string for the APPS SMMU (MMU-500) present on the
> Qualcomm Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





