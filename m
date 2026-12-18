Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6EC606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=slIwYrVK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SExulrtA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KKWai9Lv40OPhYnwTKYmijPz5a7T2RbXWfPYytknWgQ=; b=slIwYrVKTI7nx1rC3gY4YjlNAc
	TjienRyIzeu6g1I5IX36rehipjUxelgkpoiTt9bRMoP6FmeysmBm+vr/WonP2YO83e+hiavf4iutO
	n9u3RX+iKYzbaLGnbkgMPllMsn6uQMxPZI/PNqNXF2vLfcgdH4RiLinHc9QF8iabfOK7ps7mryY2v
	smkjChYistzFtFtXx6QD1vrBkwQ7j6Peuc5IG1nhYs8nNgWm1urQLihNfKgtscOvJJfl5+gGcJxGZ
	dMOirgJf8q4GhsVcUqo9Nr1elF1lfemt/mTC8mNbEvEl22+HeZDE0wLdfCaP8Gd1UKsZtFBQtG6+5
	vh5X/6FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTcC-00000001gEK-1BNX;
	Fri, 18 Dec 2026 08:47:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTc6-00000001gCC-3uoV;
	Fri, 18 Dec 2026 08:46:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 625336227D;
	Fri, 18 Dec 2026 08:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BE41F000D9;
	Fri, 18 Dec 2026 08:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583614;
	bh=KKWai9Lv40OPhYnwTKYmijPz5a7T2RbXWfPYytknWgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SExulrtA78Q4i2nC5vA6UBRYt4+V3Fg9FwJWGyyDYynJigOFnhDVwIZ7XZuGLJRKn
	 VXEI2Sa3zE1CtdTeSyw7ooBDXlkGdyR+mvTJIX6hsfDjKKcPYl61TgBbMBwI55ytxN
	 K4F+NOQfgz9sh/S/i3q1aKqW/veNpuf8IWUakX/ZWYs4Ta+B4NgcJG0AzL+8SUxwB/
	 B/r8D9aqPcEITYd82VgIzQXRf/5Qr9oQoV53ROsFFzLa6TsxuI3X+VShF9kUzSuUss
	 MJZ6UZx/Vwv+6Jf7zD2E7MOig5bp+8psdCeErBZMQdKdhNx4XVjxOBtmlfUwGF7cw9
	 /DwPjb0t248RQ==
Date: Fri, 18 Dec 2026 09:46:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-phy@lists.infradead.org, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Georgi Djakov <djakov@kernel.org>, linux-usb@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Frank Li <Frank.Li@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Amit Kucheria <amitk@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Vinod Koul <vkoul@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Konrad Dybcio <konradybcio@kernel.org>, 
	devicetree@vger.kernel.org, linux-mmc@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH v2 06/22] dt-bindings: mailbox: qcom-ipcc: document the
 Camano Inter-Processor Communication Controller
Message-ID: <20261218-authentic-crane-from-mars-3bd150@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-6-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-6-05cf157bf454@inferno0230.in>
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


On Mon, 14 Dec 2026 11:06:24 +0000, Aditya Choudhury wrote:
> Document the Inter-Processor Communication Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





