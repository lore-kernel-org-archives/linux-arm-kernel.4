Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5B5606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vgT7DAUq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0CD5A3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xAOQO7B95Yo1xdFa4X557sC6+fDkRw00al6iRanj/AA=; b=vgT7DAUqAjPtdKfGbuUNQRKrh0
	y5II3LBGHcRsxkjpj7pk1biWQlcaddCHs8SXI77PWW2GyJ2R+5kTCna9UsFzOQvfVyl2IBP2Py2GY
	6v+Yf7aXxxy/edpOL+b9b/S0R7bUWsHx8ccxZ9FvrQ4MQWh1kSkmVdWfkU9oOcMYL34p1FR/PpJxp
	6oV6TQk+XeKBs29STVuba4ch2QsRhwf+lV7S2iwExCegxWjPpb+2JV7fwWl88YCFbiHevtXl9LMlY
	qk1pOxzXr+/FVgS6EYL17qLoOJjaFQeTm9An/zqQd2qVKqjTwcNsNYC5AA2BrMllrfivpWP4hFwnR
	jRz77zsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy2m-0000000AV3L-0Yf0;
	Tue, 22 Dec 2026 11:28:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy2k-0000000AV32-3o2q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:28:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A820744856;
	Tue, 22 Dec 2026 11:28:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00AA61F000DA;
	Tue, 22 Dec 2026 11:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938914;
	bh=xAOQO7B95Yo1xdFa4X557sC6+fDkRw00al6iRanj/AA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ll0CD5A37xtfSkFgJ7vjj5FDYC3qQZRZS/hgPzabtlbX9CHnQ8Z71sWxZDy8b4PnQ
	 rAK1mkWwJUsOLc6fF/64AfkiYspttd9jq33oh3ktT9tSMrCrYbpOwkLjNWPKxwP2ld
	 s6aLQuEO1iwFOf4Exvw2HZRvId4haHLKAu8FOSOfF/TryfJQhhcnV0bo7R8f7tJKg4
	 x3asvTgMIgwpSq+4+WvQVfoKb+2GFk8Ye8P9CJ7KZjUA0Xy6Le7YjdisClqlht26xG
	 AR87ZYN9w5vD1bHaM10Dbt1GJ7fZPTBZC5cQ/aARB0HMQvNwWno2dzPCywomTXWPs+
	 EtHAV0zLC52mg==
Date: Tue, 22 Dec 2026 12:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Message-ID: <20261222-huge-tidy-chinchilla-9d4c6d@quoll>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 09:32:04PM +0100, Alexander Sverdlin wrote:
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sun50i-a100-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/sun50i-a100-ccu.h>
> +
> +    codec: codec@5096000 {
> +        compatible = "allwinner,sun50i-a100-codec";
> +        reg = <0x05096000 0x330>;
> +        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
> +                 <&ccu CLK_AUDIO_DAC>,
> +                 <&ccu CLK_AUDIO_ADC>;
> +        clock-names = "bus", "dac", "adc";
> +        resets = <&ccu RST_BUS_AUDIO_CODEC>;
> +        dmas = <&dma 7>, <&dma 7>;
> +        dma-names = "rx", "tx";
> +        #sound-dai-cells = <1>;
> +        avcc-supply = <&reg_aldo1>;
> +        cpvin-supply = <&reg_eldo1>;
> +    };
> +
> +    sound {
> +        compatible = "simple-audio-card";

Drop node, not relevant here.

Best regards,
Krzysztof


