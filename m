Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90096606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSV26pMk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIJ8hvpV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qSdibyNK0Iip5cDa7X2t03qk79Ku6FHci9zQXkLRARk=; b=aSV26pMkihudEQbaOcQ0cxwGHE
	c0V039Bl/HjQnU6jO2fEKAILS7+gZBWXCPetsN0+QRbv/NXM8I8hHlbvl5pLcEjQMR1FSYTDWNlvm
	qjBpoamlYZ56VJrzuZs2hdVJZ09eKSyvbqnuX87WP+ozxmG41xUo29WA9KyhZxvcCT4GmZaXzZENX
	SVIBdZ2fg1Rl1xu47fCvSMkytzLJC2GJoOSSN+VurFShzvWFZmm5H/0l8WzZh1mo/ahq9cYhabmcv
	SPSzxebnsHinos/C/p8L2PvnJpidEe9fPK1Z1C57As9raN+hw1Hk/IJOyHJnXCJgXos1g8LCPP9/Z
	bgsUOm5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa5h-000000063z3-2bEy;
	Mon, 07 Dec 2026 14:53:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa5g-000000063yk-2UZn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:53:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C931C60611;
	Mon,  7 Dec 2026 14:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC0C1F00936;
	Mon,  7 Dec 2026 14:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655199;
	bh=qSdibyNK0Iip5cDa7X2t03qk79Ku6FHci9zQXkLRARk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIJ8hvpVd+8YCuWJxMxX8yuMeae4nDdb3fPD/6K48Zj9kcnZ7tEe1arkxJ3AbaZzm
	 L4kxZxoBnu0/DhAQPLmvANw2CnI1EGGnArD2t8WKH7bwBYlWP85SsrVl7Bm04JaAPt
	 xfSZFhv/v/lXrTydWMwRZOP5aEHxRmLAiLj/XqI4VYjZ39LZ/HnEybTPc7mMkSxQc3
	 j5KD0TSywcQ91CXz3zMKzScK2SUkTlgBZSgHNrnkl6i10zt0tcgAKTFAS3zZlJjxrp
	 fQ+Gq8FYbWpENvowjy3/kZ2mC0CQrcoj/NvP4OdzH3vjS59UocRCkSdcSESVymU0KU
	 Hdl/cQmK+uDnw==
Date: Mon, 7 Dec 2026 08:53:16 -0600
From: Rob Herring <robh@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/4] dt-bindings: watchdog: hisilicon,histb-wdt: Add
 HiSilicon STB watchdog
Message-ID: <20261207145316.GA4042281-robh@kernel.org>
References: <20261124012755.328774-1-mmyangfl@gmail.com>
 <20261124012755.328774-2-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124012755.328774-2-mmyangfl@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 09:27:35AM +0800, David Yang wrote:
> Add Device Tree binding schema for the watchdog controller found on
> HiSilicon STB SoCs.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  .../watchdog/hisilicon,histb-wdt.yaml         | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> 
> diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> new file mode 100644
> index 000000000000..427225c9aa46
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> @@ -0,0 +1,56 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/watchdog/hisilicon,histb-wdt.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HiSilicon STB SoC Watchdog
> +
> +maintainers:
> +  - David Yang <mmyangfl@gmail.com>
> +
> +description:
> +  HiSilicon STB SoCs (Hi3716, Hi3796, Hi3798, etc.) integrate a watchdog device,

I think only Hi3798 is supported upstream, so drop the others. They can 
be added if/when compatible strings for them are added.

> +  which triggers an interrupt after a configurable time period. If that
> +  interrupt has not been serviced when the next interrupt would be triggered,
> +  the reset signal is asserted.
> +
> +allOf:
> +  - $ref: watchdog.yaml#
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - hisilicon,hi3798cv200-wdt
> +      - const: hisilicon,histb-wdt

Drop the 2nd compatible. I doubt we're going to see more chips here 
given this one barely sees any activity and isn't really maintained. 
Plus, "generic" fallbacks are not best practice regardless 

Rob

