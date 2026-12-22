Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9E7606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=THNLkI9r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvPUUeI2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bty3AlqHk0kafgU9Qf6Znb92xsjIcKcp1kw77EVbQzQ=; b=THNLkI9rawGTs5kY17qFGJhgFu
	i/sPYidLg6goVg2ku/VcWhoOMUu5mYNy9+lGkW43KvkDM8AAQWVSIjtCv343VgwbOHPYk5SioMxAi
	YCT3yMq1PqeP2qffagDrlZ415ghogbu4VyfpM9HrAHKjKjMQBRH9PDnraSDl95ZAqkdHPfDGFq+oN
	7Ez22VyQl+jKMAvG2kIBx1sGkNEQB+n4SDW9HhRzPZ1KTE6vs8jYDjn40VB2qYEo7N3QFSel8PjBR
	qRMbam2yFRDUJTGPE66Tta2jTnD3Frd4TyCzIcw5SVYPUPQOB9wvksZE0gJvMy43d6UcHrjOouuFP
	n1EibXXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGw-0000000A5PK-2hCZ;
	Tue, 22 Dec 2026 08:31:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGo-0000000A5Kq-3wb6;
	Tue, 22 Dec 2026 08:30:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DF0E42E06;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7083B1F000E8;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=Bty3AlqHk0kafgU9Qf6Znb92xsjIcKcp1kw77EVbQzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FvPUUeI2oLl+aOhCPf4PXuHGlIbSVczejA19/FMQIipbTjNsQAMBdzU5E/8IiGYRt
	 zEA33bc8d1uPYZbc3Zczkjwem6auPkBD/17V+pEOIexpEPh9wI0F6RFF4z8FyQjpUP
	 gyJZoeJZ7xp2JuRBueT6suv61LSYb1SHHJgpqOBzlUfNFupgLWkc/YIOZuBauJkwBQ
	 tO/KQjbzhsO8LJrx22YCDQ+BNLxs89J7VExt1+WoaA5IsbIARrN6DRcojsP1zUPWE1
	 A7cqvgqq78qb3tVN+2IDb5QHDu7ve4fHuTxZch98Nl8bwQtNrI1nNtepU2EKlUbfV7
	 yuJupYAp2WeIA==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	linux-phy@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, dmaengine@vger.kernel.org, 
	iommu@lists.linux.dev, Amit Kucheria <amitk@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	linux-pm@vger.kernel.org, Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-usb@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Robert Marko <robimarko@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, Robin Murphy <robin.murphy@arm.com>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Herring <robh@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, devicetree@vger.kernel.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-mmc@vger.kernel.org
Subject: Re: [PATCH v4 05/21] dt-bindings: qcom,pdc: document the Camano
 Power Domain Controller
Message-ID: <20261222-elated-glistening-wren-fc7ac3@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-5-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-5-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:05 +0000, Aditya Choudhury wrote:
> Document the Power Domain Controller on the Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





