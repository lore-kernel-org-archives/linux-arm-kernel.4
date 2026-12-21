Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447BB606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DP5wU62X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAtb3XMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JIVjaD/XoU/C6ANsoypUcanqcFyJFO/5DXNo3LYXRNk=; b=DP5wU62X0G8ZyEn3jyX6o3qI+r
	0WtnymKMHj44CUY9okUR7hDm6XBSehFF89t3Gu1ms/blMBbP30O/fFNbLIbg0WVTqRCNSZ6sxVmAm
	TifvBjZLW7o7JAMhGV/bO0KRR/cLwwboIkhHjSMAm9N3W302C0TYJksoknhgw2IG+xms5DkrGGxGd
	CVRUBIc0c+7SNbSndm8papmhw+iy2TdC/LTqaFdGk6cADSR4RnnbevJaqSLRy0YRkW6Rzl0J8sxoy
	pNMNy+Pg177MnJlD48gk2ylGbHo7nju96muJ1qqaVwJ+ZvqjdF5DoNSP7dHa2Ad1ZqjZK0MJqK8Pp
	MTwmWKHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfabs-00000007iQo-451e;
	Mon, 21 Dec 2026 10:27:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfabq-00000007iQJ-2Rid;
	Mon, 21 Dec 2026 10:27:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EAA4C402A3;
	Mon, 21 Dec 2026 10:27:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DFA1F000D9;
	Mon, 21 Dec 2026 10:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848833;
	bh=JIVjaD/XoU/C6ANsoypUcanqcFyJFO/5DXNo3LYXRNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAtb3XMwp2A42u+XMyfFLGwkHZlltMekfPFLDPl9RQefkQnpzdTvP4nszNhAc6pNG
	 kIqU65znhH3GoxaQtOPsladogfdlNiw7yBIoeYItCOtEgwyixs+QxMx7x2BGrI6VDp
	 bgVyii8hbpFzkJEKGGH+lbzV5dcSgstC5ZeYj5mj+B+pf/r2+gwxybRhhwWUTgCiXu
	 v/pKyhabsi+tR6i4/Y06wkey83DMA7mI7EXTchjpobJ67tkm4XMa+KZadw0g3WbmNP
	 C75FATGOq/r3PK5yu+EQiBce41GtpCBVJP4yaeGvt6mhAOseMPyODHPki7uYFkdsZe
	 DeGClOnT+Ls0w==
Date: Mon, 21 Dec 2026 11:27:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
Message-ID: <20261221-lurking-sticky-tortoise-aeaa7e@quoll>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:45:11PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Document the amlogic,a9-flexcan compatible. Besides the regular

Why in FSL file? Your have entire commit msg to explain an oddities...


> controller registers, the Amlogic A9 controller has a second register
> region for the top-level registers, and it needs a dedicated "core"
> clock in addition to the "ipg" and "per" clocks.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>

...

> +      properties:
> +        reg:
> +          maxItems: 1
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          items:
> +            - const: ipg
> +            - const: per
>    - if:
>        properties:
>          compatible:
> @@ -223,3 +258,13 @@ examples:
>          termination-gpios = <&gpio1 0 GPIO_ACTIVE_LOW>;
>          termination-ohms = <120>;
>      };
> +  - |
> +    can@3a8000 {
> +        compatible = "amlogic,a9-flexcan";

There are already three (!!!) examples. No need for more.

Best regards,
Krzysztof


