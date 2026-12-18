Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B81606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q3F4S90E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFhtu0UJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P/8m1er6VNbR9Ne3Gwl4f6HNYVUDzx9AegncSMQpKJw=; b=q3F4S90EJyOiG/4c1wxeFZR/+3
	zKxLkTXtE8MGn5xIobQM7rCbbGqei/mbbGlOMMWd1IhAXH96yzX3gdNLrkY+bwhfLqifYAr9uOlVQ
	6f3jtYpzNaX+J0GEGT8YuxdJX6hnBnE5H7bucQzjg7SSMFhJAY4X4Mgl6H1ZVttdbCSPZ6bHQ6dfR
	xsfLyA7v1+7/YHmYwiEJ9rNiDFjvi8ljo4fF6hI4LxcQoHu40YxxRRT6UOrZDBf8MhJs8htcl9EAC
	3OG7DCMePZAyaS2YAeJeP0NGe4DYU4FO0NVBuUlRL26IDAdGsVAHgonLHeXQiH7RYXvfojoWCCc35
	jKAt+jJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTb7-00000001fgZ-06GO;
	Fri, 18 Dec 2026 08:45:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTac-00000001fXL-3ZqA;
	Fri, 18 Dec 2026 08:45:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F1F5611A4;
	Fri, 18 Dec 2026 08:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB201F000D9;
	Fri, 18 Dec 2026 08:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583522;
	bh=P/8m1er6VNbR9Ne3Gwl4f6HNYVUDzx9AegncSMQpKJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZFhtu0UJKcOHPmtbUTQEIWpzlkoS5Jc7VXWORsjNh+4T0BcFBUNBADvOr4AlIiaSS
	 jPWS2vS12RAAOWX/As/KaPH4WW3RYLVLqBPqXhp7GhE8U7JDPE/kDI7QzQw9y660MQ
	 981zPU+fOdO2Ac6/SP55F/I+EOYSpZy16wxV/4i8zf7MWED58JHEa0Dn7AC+vAR/za
	 4dKi/7s045vV8mSqsf3TiHznw9W6oN+Gp8JMiDHlZapgWl7da58AkfnD20wYeKclQD
	 r64tQBbsDlN4CbXo2EDCaF5PELf2A0CX+AtMNuisrruX3AGehAf7J12CpBEwqO0iRJ
	 zcUtDv+D8zmNA==
Date: Fri, 18 Dec 2026 09:45:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, iommu@lists.linux.dev, Lukasz Luba <lukasz.luba@arm.com>, 
	Robert Marko <robimarko@gmail.com>, Georgi Djakov <djakov@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-usb@vger.kernel.org, Jassi Brar <jassisinghbrar@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Manivannan Sadhasivam <mani@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abel Vesa <abelvesa@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Amit Kucheria <amitk@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-phy@lists.infradead.org, 
	Srinivas Kandagatla <srini@kernel.org>, devicetree@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Will Deacon <will@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>
Subject: Re: [PATCH v2 15/22] dt-bindings: crypto: qcom,inline-crypto-engine:
 document the Camano ICE
Message-ID: <20261218-loutish-sage-ferret-4eff1c@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-15-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-15-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:33 +0000, Aditya Choudhury wrote:
> Document the Inline Crypto Engine (ICE) on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





