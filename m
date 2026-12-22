Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FB7606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z18X3afZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWhu3/ro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZTPCHp+ApuN+QAHrkAN8KNUmj2NyqZAhIKPwnH5cdTY=; b=Z18X3afZQDQD3nTSFHsKIXp4Ck
	2xcLlYp//ZTOwh6z5K6MF+q2iiLpmv1CgP9i270qykcirm63+SxVL3BPK0qg28ln492o0idaeYdhT
	JE3/Cy0mXP80zF8+rHExpurB7DIuJyJ3KEt17FrjpMhX3yn0KQZFF4HDruL32jc3LcY2ZXXergQpv
	HcUtRiZ3lDeUj19ySe5POAKJsyUs31fK4iQLjUPv2Z22l5MkZEYFegoAB/zrTItnU+UiOGu2a8QnG
	JLfeOkIi66xeXDiW74gcXUPeNlVrghg49sTzMGCK7nUZPSJJAC+DF4rorPHcIdYI7Niug4ruoq+Uc
	rEh4NwSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvHK-0000000A5fn-1DqT;
	Tue, 22 Dec 2026 08:31:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5Kz-1xPh;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88E8061ED4;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B091F000E4;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=ZTPCHp+ApuN+QAHrkAN8KNUmj2NyqZAhIKPwnH5cdTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZWhu3/rohBbKJBi7mJttsYvu/XjTrphyI5xGU1OU4rFyDEZ3ZgBc8OgSIHugjUURl
	 bmDn5N7/PpY2CcQlaPBdnu72yKgbZQf+a4IND4e3+aUn+IEYN6bFsKa23PTvugRQEP
	 1vYPex723FzeS2f3E+J57MC2BuLBhQ7BlM3r5Zqe6ufQy/3Ev6m3+SVmQE2vPc++RU
	 PbwS9kvyVus16eq6mEhWR0/IuHOEX4ipAmHH+LTVDLJA9MTo6TmD6J0A8gEgYzyl8k
	 qCczWko7sezQJfuauxOkjc5vx+fG0Y3b6XvxwMkI1SwGFRKPjOVRfeEdBJK2qj30Em
	 DUs8joxbonWcQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	linux-arm-kernel@lists.infradead.org, Robert Marko <robimarko@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	linux-usb@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-crypto@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Robin Murphy <robin.murphy@arm.com>, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev, Guru Das Srinagesh <linux@gurudas.dev>, 
	Amit Kucheria <amitk@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Will Deacon <will@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-pm@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v4 13/21] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Message-ID: <20261222-cute-lyrical-baboon-e74bb9@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-13-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-13-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:13 +0000, Aditya Choudhury wrote:
> Document the DWC3 USB controller found on the Qualcomm Camano SoC.
> 
> Camano has a single, SuperSpeed capable controller with five
> interrupts: dwc_usb3, pwr_event, dp_hs_phy_irq, dm_hs_phy_irq and
> ss_phy_irq, without hs_phy_irq. No existing interrupt constraint
> matches it exactly, so add a new one.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../devicetree/bindings/usb/qcom,snps-dwc3.yaml     | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





