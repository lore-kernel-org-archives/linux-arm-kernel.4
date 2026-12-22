Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550F360A261C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8ZPkZCY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIqK64Wi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rrP0hIZ7jRc60BXpbmACnPtYtAzDi54FrNAvXI9OGI4=; b=G8ZPkZCYsTI3YBXd37Htmtl41q
	p864bJd8Lx9Q3Ct8XFQCaB12PgeIesOKc8TWks8UC7/acR9QXM5PL88UHyMos1lY6H0bbzOFy6SH+
	5VWfYYkJvV6kZeMXzY2CfSPfZ1WcPZerrC2rXvUshFgolep0fxwqJMMYxF5S6y69VRb4jKBbmhtG/
	4GHu8nfs8wBKq7FtwGoV1fNLoG+5qlOIE+njIyhsPPFT6kM9pvV2KFF6g9hcqLFrFfxpWzq3WN5EV
	FV4m9kIFwhAGFUWCqalS1RM/PTE2SH6FXsEXqA+fvFpDsJ37qF/cjmWM8Bx2lNKhjSInDHniMawjG
	bSxoR6zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGp-0000000A5LW-1Mc4;
	Tue, 22 Dec 2026 08:30:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvGo-0000000A5Kr-2afe;
	Tue, 22 Dec 2026 08:30:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CC674247A;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C76E1F000E7;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=rrP0hIZ7jRc60BXpbmACnPtYtAzDi54FrNAvXI9OGI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dIqK64WiAaHFwLj+KyxFeFEkdIsjDuj6cJfh4ZkaDyZI2JgV8K/QAoKAs4Eacatph
	 nrtmpB/WtAYa2ptV/XD4loiU2IGtsAOEBTTbyvf09Fe72Hz6v+rnPpdki6J8RopxRo
	 uTazUdnuTvv//utx3/Y+0we1QntDBXSvymkMGGaYM+Zc6phHIKaoG5Gmphk4xzwMHX
	 e3O7JPjE7/0vmFLj1EnSXKO5YS/VuLkxXB0bugbwsDuSz5alsFgKQQay3+u8hITg7c
	 DtDKLKY8B8hlslerlVC6r8ZxGNxoAypuR9+nWARHGvPw/oORRLi0cSFvno48R9HBj2
	 peGTYnuPj2BSQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Will Deacon <will@kernel.org>, Frank Li <Frank.Li@kernel.org>, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-mmc@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Thara Gopinath <thara.gopinath@gmail.com>, 
	Amit Kucheria <amitk@kernel.org>, Radu Rendec <radu@rendec.net>, Ulf Hansson <ulfh@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, dmaengine@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	linux-crypto@vger.kernel.org, Robert Marko <robimarko@gmail.com>, iommu@lists.linux.dev, 
	Jassi Brar <jassisinghbrar@gmail.com>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-usb@vger.kernel.org, Georgi Djakov <djakov@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 10/21] dt-bindings: firmware: qcom,scm: document
 Camano SCM Firmware Interface
Message-ID: <20261222-poetic-delightful-hippogriff-ddcbab@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-10-69333fbc3230@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-10-69333fbc3230@inferno0230.in>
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


On Tue, 22 Dec 2026 03:58:10 +0000, Aditya Choudhury wrote:
> Document the SCM Firmware Interface on the Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





