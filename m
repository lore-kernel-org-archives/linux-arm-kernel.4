Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21627606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0alJCIE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IKd+h9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vcfdeEMi0j/p/9zJI7COK9n1c2JLk8nWwIYstefSAMw=; b=r0alJCIEYH+LQuaS/58PrzU8En
	PoEfr1prQJ0FG4GN+oGRSfBVfCKQAaCK+br/tojwU/b6FSuMxNmsWqrSb+Zt7i8NSGZ4spA6DPUET
	nukvpnrBwsCVIvcFt30RQF4+Y5m4GYb0dWlDWXvjU7jMhTLzPpu5oonIwbzXaMStfRUmwloB7/wdd
	/Y7eBJudmoqzsRBCRFv9LKHSMBylxcEjhePpHW07NlcaDFEpVJWcNzPVF3RCG+ShtFtTAjXrhOYat
	vAepEVF5EcGKtwDpEM1XWXeJ3qX1arRqaUtNUpAYFRDMfLIR12c3LuUv/r1meP7AtKjovczp/mW/h
	O+TJvO3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSaL-0000000Aea3-3yLZ;
	Tue, 15 Dec 2026 13:28:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSa5-0000000AeIa-03OY;
	Tue, 15 Dec 2026 13:28:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 9230145865;
	Tue, 15 Dec 2026 13:28:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4A0311F0157D;
	Tue, 15 Dec 2026 13:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341316;
	bh=vcfdeEMi0j/p/9zJI7COK9n1c2JLk8nWwIYstefSAMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2IKd+h9ctBkGAIIZmscg7CbSzxAxR8ZTcbphB8Q6Gec9fekgBDf1MbNYfOjaKnrp
	 ab03d66uVbbOKzIdBQ3I650sj24OXmQZ3qDCEXMYlb8otNAo4SyYjhM8WQ8Bt0LAYA
	 7kacse4efJJS5fnn7a8EbenNMK7xS2u6JJ6jTF/mWrOi/gcRFWpkE9jRUBFrLIMpn/
	 bgCAepXumz/xoZVzdBIhcbjl7blr41LcqW/sYV5Sg3rZIAMOdHz4p8MMTG6HnP54BZ
	 P8p094uovht4TmufUMHTAEkeKfLwOsdguVynMrvIYaenQKqGnCN47Kko2iBKy18K/d
	 BIWCXpoQ2l4TQ==
Date: Tue, 15 Dec 2026 14:28:32 +0100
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
Subject: Re: [PATCH v2 04/22] dt-bindings: qcom,pdc: document the Camano
 Power Domain Controller
Message-ID: <ahezeghwrxzjte2ridpanupriom4xrhe3j57nuf74noq7tc3kz@adq3mikageed>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-4-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-4-05cf157bf454@inferno0230.in>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:06:22AM +0000, Aditya Choudhury wrote:
> Document the Power Domain Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

