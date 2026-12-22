Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E58606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UIXsGQOo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnePULCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G/IdtDC77vC74W1jmQHXIPo+Vx2gk/R6i18BmHRCKaU=; b=UIXsGQOoQWdCXHutMH4+RxTBMO
	LTYulnaiMbUYDoF+pFnVutA5TyBX4b8hiLdKdwoRs0YwZzIqMYyLt4vXogpMQoopt31GOddFnZ3f1
	ncRZPfY7s19ZoG8nH/Y9OF9aAiIJcFlH/j1zD/eEVmZBTDEUzDUinRTBhsGuI+jHuG9YfpUUOPruj
	KgoO9BBaM9AkFVWVVlLDBS7/kmdWaFeTpX7UtfDdRCezFUA4AMb3lVP/PhAd7gWUgLlKp+w4inRDu
	yKpmE/21jW6aLYRjkDcSxrJB2E/zx/7WhLVWlQPeVqXlWyjmzp0wSFYqkUvw/PhbY4N19N4LTfC5O
	rEzzgmDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGw-0000000A5PA-2Hlb;
	Tue, 22 Dec 2026 08:31:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGo-0000000A5Ku-3wWS;
	Tue, 22 Dec 2026 08:30:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65C5943905;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AE21F000DA;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=G/IdtDC77vC74W1jmQHXIPo+Vx2gk/R6i18BmHRCKaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LnePULCE3NkHEaj2qAMXZaesH8KzEbsbmP+BSU0KngyvSZFO1yqe+VLKtw3x+oNp1
	 neL8296MZ2wE4tZknYTm1MH1ZEDyo1N0oc6qpBjVD71k84DgoHlwmoDHZ2pIddRba/
	 643N1miwrizKl5C6lmbEVx8eHeeXf5o6Dd7j2wEnVPx8GrlAW+WP9xRxdpuAXfM9cS
	 jG/80Sewe208m7PnXuSt2QRfeJkla9fho3HQoKg9ucYJZSjN7TMCfIWM583HZ6hA2P
	 M4lVJpmmmQIVA/Hn8fu9HSmDS8oNVc0925QtGokKM4CdMo/uigVtKyQUODyXFyLm+Q
	 MIi5MwIZ8P5BQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-crypto@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Will Deacon <will@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Frank Li <Frank.Li@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Rob Herring <robh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-kernel@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-phy@lists.infradead.org, Amit Kucheria <amitk@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	dmaengine@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Abel Vesa <abelvesa@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-mmc@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v4 07/21] dt-bindings: nvmem: qfprom: Add Camano
 compatible
Message-ID: <20261222-inscrutable-majestic-cockatrice-81d6c3@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-7-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-7-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:07 +0000, Aditya Choudhury wrote:
> Document compatible string for the QFPROM on Camano platform.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





