Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DF2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Na6p0kid;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr/8Iijy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TXPJUe6w6QVQKBN1qctWQwfl2wTNHAS/QX8Jw/7JFsU=; b=Na6p0kidG2/UpiA2KPkZEw4xQT
	7hUIXDM8yep6g9qgQ408wyXs4Udxy3wDCOt0zmrcZVNdQzdTw78Z/H0pKw81N01KcU2/aJcUiH2XO
	BY0X/WqQI1uV5cax1sCzS/BBcvSz41WU6MKQ8ypvnneVuFnL8FNqKTFCGDqhHimnLxVBqyte4vInV
	NDSOldcrNlO+1hnWK59y2SgjHhqBdm7mQe81j3BSJCcncES0tFxNGKKI5Odei6bGMSsSntIWQ3arv
	hskOQhQmGBXsK8FHmiCpO4n5wMP1uhBIcb9zxagIHSmkhBLPVJ/tU9wObtAglndNLaZrf0Eb3GU5+
	I+8HnF6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM6l-00000006fz8-2qOS;
	Sun, 20 Dec 2026 18:58:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM6j-00000006fyW-3bqv;
	Sun, 20 Dec 2026 18:58:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4B28144EF8;
	Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76ACF1F000DA;
	Sun, 20 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793089;
	bh=TXPJUe6w6QVQKBN1qctWQwfl2wTNHAS/QX8Jw/7JFsU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lr/8IijyhqIzN/OWkbAJe5ifEfPxPglOH4TLBDb/c7/G7LnpIRudU3Z8R9SefWdnR
	 z8EvqE6yM5RAJJlij/Ne1wreiOY8L9t7ZyJ8lyRGRPEwZcCw3KlA8JktXDT4E2OkrY
	 VGG3daqFTyjYhyZltyzcRnDukiKPwU2sRR/Mj8lNHNDQOZhvTy+FPSypmhUwhGXq9M
	 zCw+ETPkLQES6e0SW2it2IDdFFbCTxfPRCU1XBMDyXUoO5hmtaDfndubVn6DRY6NbD
	 kWJ6No0PIcB4u+vJIIecsPGhSPkeIlp5yw+fbVVB/w2Wn18Bz6sC0IXGenC1uTDQTU
	 btwVlNBe/0LcQ==
Date: Sun, 20 Dec 2026 19:58:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Robert Marko <robimarko@gmail.com>, Frank Li <Frank.Li@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Zhang Rui <rui.zhang@intel.com>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, linux-arm-msm@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-crypto@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Robin Murphy <robin.murphy@arm.com>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Bartosz Golaszewski <brgl@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Konrad Dybcio <konradybcio@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Thomas Gleixner <tglx@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, dmaengine@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-usb@vger.kernel.org, Radu Rendec <radu@rendec.net>, Amit Kucheria <amitk@kernel.org>, 
	Rob Herring <robh@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-mmc@vger.kernel.org, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: Re: [PATCH v3 04/23] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
Message-ID: <20261220-attractive-versed-muskrat-bcd9b0@quoll>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 12:25:01 +0000, Aditya Choudhury wrote:
> Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
> compatible with the one on SM8550: it takes the same clock, supplies and
> reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





