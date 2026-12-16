Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0937D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vXO4zNoo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=WChB+XRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=; b=vXO4zNooCnCTEVkmN3pGd9iwAL
	IMSQaMCxjtuqKSY8ZvH/aKi7+Mo1rcgJ4Sr6iKOvjcMviU1CzBT1D/cHuSq2K1inJIDQDuKX8VbT+
	D8rYRlYkfIbFV7q5R0rYhaPSnYZmkR99MrJqWEZrfiJIdX5OXgFIKxyS3O+L5fyh7Ma9cmjB/dECA
	bfp7yY8DAETLLeXFCliI27Xg/vg86+9RZBi0xYTLRv2x4I4HL74nXQhE2Y5s/7DV/uYBbFjgA285d
	Pzyg0+iedRnUFv5241VPdmlCIIHCd117L7CY0lJBLbyeWvI5KV0aTzb4fuCm0zb2kI7eRySX61cyz
	BBpzVj5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmF4-0000000DNhn-3BuW;
	Wed, 16 Dec 2026 10:28:14 +0000
Received: from sender-of-o51.zoho.in ([103.117.158.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmF1-0000000DNem-3pIk;
	Wed, 16 Dec 2026 10:28:13 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797416847; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=QPqDV+QHuKhCKjVHoHwwCYnK1O2Cr0wRAdD+t6c/MqPpoopxK+/uj+eaQFbbVWKN7iAlI2bJjcypgxYYsvPL1D2QEsS84anIe8QYYrer6TWCANR1R7M2rCvtLrifx7LCpSxgSpQl17FjDgmly+/UfuBGI9x2YCFTPPcc559KLuQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797416847; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=; 
	b=Eyz6X1REu1waZWmTg5qMtEbTSRvbha9AFb6W3URdwpOmZEAUMCtAplYpq/HCjgzPz/9LwjcE98Dl8OgTX21AwodVtQRpRZuJJxFDJTQStwsZ53dIkwn5IHEFY3V1D9uw0um78WW/J2GkW18c9RrgTDkQbUcF3Yh5DNlHbrysudY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=WChB+XRaOxgANHepwvTGWiVVHykHY+u/59ssII1wqatdzT69VenKh7UYMqJadNSSS2FYMvHcSoIcBgXWjAevWIkdpDbE5B0VsFrsLJbvQqPJhpQrvm+yP8wp8gnlXGopi6eDXEzG5oEYVesdZPY/gFZKNTLiC0LlKou0rgJwBgY=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ejjHHZ+3YKuUHvJ/OETODfy+Pkn6qyh8xuScLZBb+dQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797416845547667.5044756420624;
	Wed, 16 Dec 2026 15:57:25 +0530 (IST)
Date: Wed, 16 Dec 2026 10:27:16 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 20/22] dt-bindings: arm: qcom: Add Camano and the
 OnePlus Nord CE 4
Message-ID: <ayJmpthtWoVCUucb@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-20-05cf157bf454@inferno0230.in>
 <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179741558089.18224.8584241042442924455.b4-reply@b4>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.380.65
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022812_433882_240F2D6D 
X-CRM114-Status: GOOD (  11.46  )
X-Spam-Score: -2.1 (--)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:06:20AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-14 11:06 +0000, Aditya Choudhury wrote:
> > Document the Camano-based OnePlus Nord CE 4 smartphone, and add camano
> 
> Here "Nord CE 4" but compatible "benz". Please explain the naming
> reasons here.
> 

Nord CE 4 is the marketing name, benz is the name OnePlus uses for
the device in its sources, e.g. its devicetree [1].

I'll add this in the commit message in v3.

[1] https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm7550/blob/7447cf6fa218387da96be52e1592b26f30f4ff93/kernel_platform/qcom/proprietary/devicetree/oplus/Makefile#L17

> With this addressed:
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>

Best regards,
Aditya Choudhury


