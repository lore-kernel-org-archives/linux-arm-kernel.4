Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED40606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4girBQ/S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nElOrWhN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GxhbcPw/aEzTMxzGmcO1WzAgZy1k4YYVXjRQsqmVMNI=; b=4girBQ/SVl6AT+2RqsD1exEgS/
	Fm5LG2KlxOk/NM89al46s10kzmtvT0Aj17mO8/i3k/KHmavYGX63yGJfEhN33wUeyq5r8oXKxkYkF
	rhiueoRhFzxDGdjh2WnhHtO4fllCahUR80tzAgdw/BgEWZw8SJTjwfWA0whKyKklwbLiT0kQNXu7a
	IZuG9SzAGwaHoJfuERzaznPm3/qy1GqYNuUzRNCDoFBVPHy16LcTz6Bzt2osfJGc1ero+nwDKarie
	mkC+X325gQ4lf1ph8O8bvxt8wSGDLjeS17kfRA+TxHeg5gCbJblPioGdG1dTpyikUrNaMf27cMl1V
	Qli+tmxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj8-00000001hBn-3c4Y;
	Fri, 18 Dec 2026 08:54:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTj5-00000001hAS-2CJh;
	Fri, 18 Dec 2026 08:54:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5C556117F;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD8A1F000DB;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=GxhbcPw/aEzTMxzGmcO1WzAgZy1k4YYVXjRQsqmVMNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nElOrWhNBwIYZPZTLVeLFECN+LhXkWAYoKcQvEb0sE9f/7siaqx/Ukc+ittlr5aGQ
	 4XWzUDlqXt6/TxC836BKmEZ2BMw9Odp3b0BhqSKNmBrbiqYG/gZSa6rjAUnp9kh+SN
	 6oQJujZWyHMU6R2dkeKjsjEXSpk01d0aKjmneyvyqeGGBbMjaELJNxAV/1kAI7Rq/g
	 X/GFTBdj7euql/Q4/egUqMCvsCKPZ29qRZss7J6x2GMd4f2yPefQHH5COCH4orljzj
	 J+fzMK4hdPUoNHNAm9VcBmrLoA30zVxBSRLMhYsBZlgVz+dZySP3SQpP0+mv/SdHHv
	 E08GIcrlmyS6g==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Frank Li <Frank.Li@kernel.org>, linux-pm@vger.kernel.org, 
	Zhang Rui <rui.zhang@intel.com>, Georgi Djakov <djakov@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Thara Gopinath <thara.gopinath@gmail.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, iommu@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-msm@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, dmaengine@vger.kernel.org, Will Deacon <will@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-phy@lists.infradead.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, 
	linux-usb@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 18/22] dt-bindings: interconnect: qcom-bwmon: Document
 Camano BWMONs
Message-ID: <20261218-banana-saiga-of-awe-4cce4c@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-18-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-18-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:36 +0000, Aditya Choudhury wrote:
> Document Camano BWMONs which has a BWMONv4 for CPU-LLCC and a BWMONv5 for
> DDR-LLCC paths, same as SM8550.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





