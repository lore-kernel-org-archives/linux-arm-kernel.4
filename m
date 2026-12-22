Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DA9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E91+Hirq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ4E2/vo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r0k1wFc6zZNC57X9sh0ak2l1Fq8yH5cxblic1z71fBs=; b=E91+HirqwTftY2toTuNP6C6dwp
	ARWVxg7xXpW749ZqjCm4KhqWHuftKC8YQxiWGoM1PSklXAaRD+mczqpXHGZuJiBk+Q9pH6c0o1qoS
	WlyN/zWjUWr+HKMLktNl0KWxTtWAeNty9d+1D8VUMQ5hbN8FWQKiNBWe9Vx9q0y3VsRdQ+YlVYLf1
	6Wc/d1ZoN7++i9OSCnbEG6SgMsWogYzUAVSz+mjoHGJbeTXs8BCkxjTQNNGE7S/A6KzYqn2EEvwYf
	ll3RfgctPMvUiiE3k4XRNIf1gvuzf09OOrN4XyjroLIsjVq7KU7+k6kLnjVUEOKe0r5yGQMx9wEot
	8pKL+OLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwwS-0000000AN0f-2FVv;
	Tue, 22 Dec 2026 10:18:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwwR-0000000AN0J-2By8;
	Tue, 22 Dec 2026 10:17:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35CD8429FC;
	Tue, 22 Dec 2026 10:17:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7254A1F000D9;
	Tue, 22 Dec 2026 10:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934679;
	bh=r0k1wFc6zZNC57X9sh0ak2l1Fq8yH5cxblic1z71fBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJ4E2/voVhHFGXLTHfKYjSBjNhaCdZH9cCnZcsUeoKXPToYXN/QaLwn2QR4gVpTb6
	 dt0pSPQe7kB1YuQpQ1wvL2hTqs81EYNEYuAiI00JFpB9XRlTUXZhD8oyVyWI9gV78q
	 rYtRQBNrYt/OiRDeqcpJXGoPyIREnAZy0ceZDe6AIq2btvv9W80uhskMRqeAk1wLwN
	 RUOzTGpeOwcrDnGHIoq70VC7Znt97FuPDS1xlu5fqJk8vjwaUDGKqedo7E2kh0VXsT
	 Z9HQtem2HnEiZd7U0uVkYNrcaFWl3tS0/naTYwPbp9fcd5SaqhXKC0eAf9KDIOcVPf
	 d9yv4Z9m/BW1w==
Date: Tue, 22 Dec 2026 11:17:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Yue Wang <yue.wang@amlogic.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jian Hu <jian.hu@amlogic.com>, Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Message-ID: <20261222-capable-elastic-coyote-0bfefe@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-5-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215230037.460215-5-tanure@linux.com>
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

On Tue, Dec 15, 2026 at 11:00:34PM +0000, Lucas Tanure wrote:
> On T7 the memory controller blocks DMA from the PCIe controller,
> except into one region that the secure firmware opens for it. All
> device DMA must be bounced through that region, so a T7 node needs a
> restricted DMA pool in memory-region.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> index d67cb7a850a3..7565371cb83d 100644
> --- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> +++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
> @@ -15,6 +15,17 @@ description:
>  allOf:
>    - $ref: /schemas/pci/pci-host-bridge.yaml#
>    - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,t7-pcie
> +    then:
> +      required:
> +        - memory-region
> +    else:
> +      properties:
> +        memory-region: false

Please move entire allOf to the bottom, before
additional/unevaluatedProps

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


