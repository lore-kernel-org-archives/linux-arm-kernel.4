Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0E7606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rdRztgJB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY0wbFZv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SgpgkXriJQjFUVJvFC0E7qH0wMlLfzqPh81mIA+rtnM=; b=rdRztgJB+U39za0cvO+ebM+7Rh
	WsA8pkVvoBTayPLR4dyEeq4MopYQpWvCjBkNIUbws6SHTdM0MtERvudA2jRTDay3D+LxXHill0Gx+
	b1Hf8HjdKyK2/WaBoINKimPhKWXW2LJAIBcjqc2AU78vEwnqmUrw533oStmEhEyAcrhTWdOSR2AMN
	9czZ8vomUVlxdWAtru+6PBzD7z+fbT0rdekBhlyOeCOS4BxZ44+HJsbLG8GnG7jbSO6ioa+mk+M2u
	eycsp8xgHI7wBbj5r3Rcb2d4v2hBmnsfY8QRatweHR+Quz+/reTccjjRnaehZE1Iovp73C6d0z9Nz
	oLr5cNwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZH-00000001epY-4BVO;
	Fri, 18 Dec 2026 08:44:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZE-00000001enO-3L07;
	Fri, 18 Dec 2026 08:43:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 764D94596D;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFB61F000DC;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=SgpgkXriJQjFUVJvFC0E7qH0wMlLfzqPh81mIA+rtnM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BY0wbFZvcKnjyho2nuQEf1PI0wBwkLGKbjFQJcGKF199lGWrYZtBZu8vmn/XtcXcD
	 5It2ddNxukTG4VFdS4vLtib0brGavI99MerIDQvIfIfw+eY/UqD0Zq6n8sd5FJJbsQ
	 zd9D78u2DTOFl9dbHZ6o41V96AHWyaHtooW9nbTd83BeYPdvioF6v0NvCIenQa8p5W
	 dP82YBw5mxCmuDVpcd6dNEPvT/fqSXAvZsyvuSmfbrYzlrzgHTEGZxCJfFrB4BPlI4
	 wEFBWcX75zDmGULLJLonGDmY3Mdjnn8irnQSzK9E8hw4pNzQA6WKSnoiuzC0vzgoVq
	 fRrQN8W/ywlCA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Radu Rendec <radu@rendec.net>, Georgi Djakov <djakov@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Zhang Rui <rui.zhang@intel.com>, linux-crypto@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Robin Murphy <robin.murphy@arm.com>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Will Deacon <will@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Marko <robimarko@gmail.com>, Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-usb@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Amit Kucheria <amitk@kernel.org>, linux-phy@lists.infradead.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Frank Li <Frank.Li@kernel.org>, iommu@lists.linux.dev
Subject: Re: [PATCH v2 11/22] dt-bindings: soc: qcom,aoss-qmp: document the
 Camano Always-On Subsystem side channel
Message-ID: <20261218-noisy-invincible-pelican-cedcbb@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-11-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-11-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:29 +0000, Aditya Choudhury wrote:
> Document the Always-On Subsystem side channel on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





