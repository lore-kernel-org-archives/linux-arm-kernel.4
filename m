Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453EF60A6F46
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kx/aju6v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdyKf3mR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jWEpNLSv3hhIhH6Uy7cEyDGcNfqqmU21Wy5SB8hKaXI=; b=Kx/aju6v6B8fciuNW5N4ysH7NG
	8m0MGCHaNryoM+JIbqqlyHBDjDwfNm+ce/7G2InFmU0HL1SKYvePxFnXnh9wuQfPos5Y/Y0MNLUcs
	p8T+rhuJ7mlQtdB/voSIzscrcJ/10Th0SeaZqdoaDloEK8TxP2zxr9ZeXHsz85UxrJpW5fxX260Xt
	IMYIJWzUZafJ3cY5akfBn2chaxCvuoAX23Vi/K6fyJY28lN7qIccQfBX+7braBKDGvM++z8EvDBEr
	7rW1LB6vx7Zm0TWxGOVJwcaN4wVyRaA+LSjjaSKFngzAvZA6sX+C7SkIit45bzd2bpob2MlXqS4x6
	jYvBTN+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZI-00000001epv-1GIo;
	Fri, 18 Dec 2026 08:44:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enO-0Itd;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A97BF45CA9;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714EE1F000E7;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=jWEpNLSv3hhIhH6Uy7cEyDGcNfqqmU21Wy5SB8hKaXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fdyKf3mRluGVnxbFLj5Xkj3qwJ2Gd9sJBtEOdpoB6UZsjpsBj1IEZA2JE3UvEMK+G
	 bCKVYVkh0+iP1spI8MPXmZPu0mQTkFF5imNEsUknMeFpoP1zFOwojlUpgacI2s81B+
	 h5s9+a9dvxl9I89SaaeynobNxshcaqn0Kx0eHJJe6E3n3rPaaM3B+C5ttPg4pEo07d
	 q+KfU53BDQG7sw4lR7qJkU2xnQwFErLMe/cMeAwS7Z7omjxhJtGEH2crAIK5HsraY4
	 kQnirLQ47XvpNW83bVkWuS3x+27EqTIltA1eRpwHmakyIOTgqzqtvyjAYxWZivpZpc
	 QFUbs9NmlQ0FQ==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Frank Li <Frank.Li@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>, dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Ulf Hansson <ulfh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Manivannan Sadhasivam <mani@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	Georgi Djakov <djakov@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Amit Kucheria <amitk@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v2 19/22] dt-bindings: mmc: sdhci-msm: document the
 Camano SDHCI Controller
Message-ID: <20261218-diligent-visionary-crocodile-9abb10@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:37 +0000, Aditya Choudhury wrote:
> Document the SDHCI Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





