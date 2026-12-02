Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0858606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loT34PQS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs++NRxw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A1iJvnHwMx1nN6jJmPjOM6T44zy0rrdonBbTaYOHCVI=; b=loT34PQSMk7JL+ORLewn///GIq
	R4tQaFbGZUMBRpBXGpnlx8tnlYkkZd74R5q2HFABrY0u+pzIaNE8eqnnZUqXR/W/n6cxG9vH+9Abj
	+voeBlM8tJ5sfsAXcOOXPYexmDsfgp+lLyTkjm+5/ztCE3t6a1GneLUE2SmyjLqGm0iQCnKnih7/n
	gVFB0pLZaQxg9JaPL1htJg9wSBHpP5vJpDp+SEUTW85RbrEN8FG3GqdDmnpOO/4tFhocMAtSRIbZ3
	HciBPWc5ON0VFc2RK2K0AuYrSn1up14eZiVMDCaB9tRjVaN8zGEzvZIvvkFKoyMb8n0jo7+uvffCq
	JCrLNjGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAP-0000000Bii2-3MlW;
	Wed, 02 Dec 2026 14:18:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAO-0000000Bigy-0OVX;
	Wed, 02 Dec 2026 14:18:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F05943BD0;
	Wed,  2 Dec 2026 14:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2451F00897;
	Wed,  2 Dec 2026 14:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221118;
	bh=A1iJvnHwMx1nN6jJmPjOM6T44zy0rrdonBbTaYOHCVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bs++NRxwehZEVZ3/AncFY1kVqrWVj40k9VcQdFilgwyBqHtPgZINOvtX5oYnHfmnI
	 ohczwWhYI5cUU3qyP5MCOnOb2eCbembezcj45/YBPYVMcvD5wYWwgXe1DcQQ6cKYB/
	 id4I7EXOgIrt6XSGetjE4x4TKJ0zXbOy67Vxrl4g9/+Zn8ahss4bAJIr+AzJ6Y4jRv
	 0uXsX5LU+KVp+uZId7gUIMOZg9Mvnl5t3+DFuhlmt0K3iMICagVYTLqM53BHbSo+8v
	 J17mLMpSU+vm2UL1/T3m3sngOtEidOY3G9nBj4hiRsigzLyDZHW9nPkAIvDdleNd3P
	 c9N0TXixzQaxw==
Date: Wed, 2 Dec 2026 15:18:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gary Yang <gary.yang@cixtech.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Fugang Duan <fugang.duan@cixtech.com>, 
	Luo Liu <Luo.Liu@cixtech.com>, cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <20261202-vehement-mellow-caribou-0df12b@quoll>
References: <20261202112955.4189591-1-gary.yang@cixtech.com>
 <20261202112955.4189591-2-gary.yang@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202112955.4189591-2-gary.yang@cixtech.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:29:54PM +0800, Gary Yang wrote:
> +  resets:
> +    items:
> +      - description: PHY core reset
> +      - description: PHY APB preset
> +
> +  reset-names:
> +    items:
> +      - const: core
> +      - const: apb
> +
> +  orientation-switch:
> +    description:
> +      The PHY handles Type-C plug orientation switching.
> +    type: boolean

Drop type, already defined by usb-switch

> +
> +  mode-switch:
> +    description:
> +      The PHY handles multiplexing of the USB and DisplayPort lanes.
> +    type: boolean

Same here

> +
> +  cix,usbphy-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to the S5 system controller
> +          - description: PHY instance index within the system controller
> +    description:
> +      Phandle to the system controller used for Type-C plug orientation
> +      control, followed by the PHY instance index.

usbphy-syscon feels like handle to itself. This is USB phy, no?

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports

Best regards,
Krzysztof


