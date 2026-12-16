Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9132606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xsVXDMY9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbznmNcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DBETMPIy7TUimd5VzH9MUukjduLMofDqS0bZTiaZAp8=; b=xsVXDMY9izQJl9
	j/QhcpqEBuQ7upKbzpd+oDB23MfNAnWV2Fnz1JNvrJUq9shXZoWFw2gJILLKK90kvcSVY2PKrUMic
	vLNqZ8AB9FFff8s2tbO0sttoM6EJDs5EG0zCJbPWxcsnKS9RJ+anW3KRFupBrPXxX7i+48oM5MhHi
	KMHSPeFf+0snB9M2Ip3qoiX+5yMCs70PFn/EG2J/VNMSt45ARYj01oENFelepEyJk5wbJMpaBBTfh
	wTSt6/bQFb02Ur8y5pf+tqWxu1jhAb/cR2rwpTgrEUJ6mwEh0MbyC1koxe45SgywFr9du/0q7MW39
	kRQYBKj09c3tImM/lN+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdltx-0000000DJbO-3Jbi;
	Wed, 16 Dec 2026 10:06:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdltw-0000000DJb5-3nuj;
	Wed, 16 Dec 2026 10:06:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E3EC4386B;
	Wed, 16 Dec 2026 10:06:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446131F01566;
	Wed, 16 Dec 2026 10:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415584;
	bh=DBETMPIy7TUimd5VzH9MUukjduLMofDqS0bZTiaZAp8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BbznmNczLseBgybZ2+XrkaxOhcA985/qtWcXdSMjptrFYIJ4U1BL6/0kCca6qjmb7
	 pcO3pp3MXEz1ll1YEJaJgzAzwowcUw23k7IzcI+WeOKE8GnBVLUEv+42ds4zYFSJr9
	 cMk6lvt8U1+FGEOWEU6bjfsSWxiugHd+a8P+r20qod3t73p2AflV07kxl9EDOylDnu
	 jMlSDSRz7IstcHi4jJs4VySTCoJaqFcVMDUThWWIivQ5eYRN7YNHw7SegzXBWsc5fQ
	 +wUAHq+koJFiHvOwmoQ6IxrnScS1m3Ek9Lpy9gE9UN+AXgxb60djo6lgH8xhN4kg0a
	 bm3XA27wpX/vA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 20/22] dt-bindings: arm: qcom: Add Camano and the
 OnePlus Nord CE 4
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, 
 dmaengine@vger.kernel.org, linux-mmc@vger.kernel.org
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
Date: Wed, 16 Dec 2026 11:06:20 +0100
Message-Id: <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> Document the Camano-based OnePlus Nord CE 4 smartphone, and add camano

Here "Nord CE 4" but compatible "benz". Please explain the naming
reasons here.

With this addressed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

