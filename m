Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18662606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YykxoGYX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsqgYRyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W3oDPa+uNajTAirsUUIPMsEHRkc82OejJkj0U5x0Qzs=; b=YykxoGYXg6id7FPaOMOcTrRUad
	X4PVcw97o45gqXKAIvam1gWfyjcYO4v5Eq8Xxlxm19f/e1sptu/Lv6FJxcu1BqaSMh6rI6tGtuXXO
	168aYojvhFDynsPKlIPCaaUz5y7Iiuv6TaUzGiHvUY3Vwu72HcCV0b8VDOm1Fnq5NlwFYVgyyBW7D
	SM4p7fgQ/ckbPeU2SeOAd4fthOJyxGR5atnbqhApAPYagSYfVyJmmO29RSDlaH+8NNQYLJ48kP0ox
	k+r1V0EKCUIBQEHoykxLkGFrZuuPG8aWGBcB4cSNz1qbIjURsfxVe2dST9T6LqiiV/eN9goCGDEQB
	lSUmrFcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTqR-00000001iVe-14hy;
	Fri, 18 Dec 2026 09:01:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTqL-00000001iV0-2VCd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:01:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3BD360CB5;
	Fri, 18 Dec 2026 09:01:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EF81F000D9;
	Fri, 18 Dec 2026 09:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584496;
	bh=W3oDPa+uNajTAirsUUIPMsEHRkc82OejJkj0U5x0Qzs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GsqgYRyqCuuD/4p6BM54OTmj2UJTmp5EVp7yPGVXBTpo3VUjPMqn3wAr4Me8wt1Jb
	 yby3ScCkMLqaxVF5OtEK1YdO0RZ3uIEWmXBAPt+uSgJq9Qdw9BB8bJ+vPIo9wMtVPt
	 XtOITlxs1NRdrfsLBdsDXSbUn3OaaHOFFialq7HPvXV26KVo485AhqwZnYx0/mK7lp
	 I1BjuLOnoU0ba6H++tpXgiGF1ZQi3fXGI+XpL2qipnghKKIlI75xkq9nJ2tluLmYlJ
	 K7sD/ScKmIcgTdzMlc+azmsoW9crFCxq+9g/+Tx2las69Y8OcLE+SJMuLp4YmQkWOu
	 e7hcVT2Kn1q9g==
Date: Fri, 18 Dec 2026 10:01:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 02/23] media: dt-bindings: Add Arm Mali-C720 ISP
Message-ID: <20261218-cautious-screeching-serval-126ee5@quoll>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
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

On Tue, Dec 15, 2026 at 01:26:10PM +0000, Anthony McGivern wrote:
> From: Anthony McGivern <Anthony.McGivern@arm.com>
> 
> Add the device tree binding for the Arm Mali-C720 Image Signal
> Processor.
> 
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> ---
>  .../devicetree/bindings/media/arm,mali-c720.yaml   | 137 +++++++++++++++++++++
>  1 file changed, 137 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/arm,mali-c720.yaml b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
> new file mode 100644
> index 0000000000000000000000000000000000000000..8cfc728f534a9aa7c2d01efa1e9119c1845bfdd9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
> @@ -0,0 +1,137 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/arm,mali-c720.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali-C720 Image Signal Processor
> +
> +maintainers:
> +  - Anthony McGivern <anthony.mcgivern@arm.com>
> +
> +properties:
> +  compatible:
> +    const: arm,mali-c720
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    description: |
> +      ISP main and fault interrupts. The fault interrupt is used for safety
> +      applications and may be omitted if it is not connected by the integration.
> +    minItems: 1

Same comments as last time. Your compatible does not indicate different
implementations possible (e.g. per SoC), so I assume this is a
standalone device and have this fixed.

Best regards,
Krzysztof


