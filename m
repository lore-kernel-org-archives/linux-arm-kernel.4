Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAF4606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Syru/EgC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bslp5nQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TMBBw6EDWLIkCkAdNIBV2bLkiVAySOCD7KEf56PfwXc=; b=Syru/EgC88/WvmAmlHQ+nQqpra
	fsIio+lqw9euXtRc0ig8CwGSL6TRvE5bPt/IPUyjvmfEoj+ed2yDEZNvZQcOmL0UMqweUELXmh564
	i1066cF1amplfDtrqz4FDB04B87bPQZIT85mhrqsTxaoOjS//kbQUH6ZyUDCSmzU4G9GmvdrG7zmJ
	bC2d7i2uQYDF+OpOMaP8ZA/P1QmeoDJfHYy3ye9v1U0SAjgDuS8fugtKT5jTyrEqYlWXsQNticcNk
	oDBGkhQs4AhB72aa5I6gHJaUd2BbHc9KDX6sLxTR/NnnIDX/Z+syuxMTBycQGxg9roCkHnjDupoGg
	j1tQb1cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXf1-00000002VwK-29rq;
	Fri, 18 Dec 2026 13:06:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXex-00000002Vus-09Zi;
	Fri, 18 Dec 2026 13:06:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 783FA61201;
	Fri, 18 Dec 2026 13:06:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1EADE1F000D9;
	Fri, 18 Dec 2026 13:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599166;
	bh=TMBBw6EDWLIkCkAdNIBV2bLkiVAySOCD7KEf56PfwXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bslp5nQYsKFN6cew6l5aOx/FhfpVpWO5+Jwr0gl+smvJ1zN83HqI/WMjJu779ccpz
	 z94VGehcvcM8WDweks8JjI3S4nhXasIswRKcmJY6YLS4sQyPpRSTovc9kT7k61QHsF
	 OKnNv5m3C75IE8xUq9aknHsva35b7QRVz/3ewCHo9VI7+nz5D5fSb4Rcl9JzRzGWur
	 +pEq09wENAF8jEFfKgYeVLrpQP2udE+StQf3uLlbPvCwjTQfPtlhDKKLB06Mt1OSU8
	 WWb13zDet82DMfTpbqC1Kws1YN57psiToezUlGji60tP5duJM01N3g0qpd7qiCsa0D
	 sFfommqTy3c4A==
Date: Fri, 18 Dec 2026 14:06:02 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v3 04/23] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
Message-ID: <g5rm4gkpuheg7fghawzp5qotlggp3yuuxxxfwpmcoewdh5shyu@ic3bzsrwi6pt>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:25:01PM +0000, Aditya Choudhury wrote:
> Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
> compatible with the one on SM8550: it takes the same clock, supplies and
> reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

