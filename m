Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ECF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F8RziiFm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APQ36gDg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k/Kz5bxZAOT4KTqtT+GhKE5WqdsOI09C2tHZa1/uVKo=; b=F8RziiFm3CyyYfAtSlVcSvTvaW
	MMKoct3LGfpzGK7ltxmj10t6SdJA+4XJzAc1ssLjO3lsGsEwD8cS5VDmS9hztr7iUDaWtfDDzzxAE
	NSPkePJQic8O61T3qMDL03FjA184FSR+OPSAiztbIuKJaLe9bDHZ2LRskgsd1WLmsm/mwtIxEDI7b
	5iIjholI3wWuxQ/sXkRPcFJTgSpm/AE3Rqnz1J/VNMF/ziPL+cTzfVPrzKnZSkyf42w9u7MCm87Dx
	I9U6YQyLsbShS7AKZmnMHL34XRbITAON0niPXRhYp7XyVo7ECAgbjY4thiJU4TIAXhMKzxhqXn9YF
	xMmRWTjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayAE-00000009e8W-2jg1;
	Tue, 08 Dec 2026 16:35:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayAD-00000009e80-0INC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:35:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DAA84443E;
	Tue,  8 Dec 2026 16:35:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E2C1F00936;
	Tue,  8 Dec 2026 16:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747736;
	bh=k/Kz5bxZAOT4KTqtT+GhKE5WqdsOI09C2tHZa1/uVKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APQ36gDgzbJ0DLe8s2VHvAmH12zg0tQf76perjxaOsHH7mir8Vo49b66FhVeZlY+V
	 KTR/Jp1+FIMb8jWJHhsZaO8LAYMUyH8LQddMlSv6IY+mEHneBhWTbLtRusLQT0ZBh6
	 q6FZ9HDqj0cLMv4BEZDaTlmfvY7rtdMY5qorOIvHVYy3N+hDSUQNkH4Dg+hZFxcOIL
	 QKDROieDwRYj8B5ISBv/ZtiVb93Y015uzsMF6ZZ7IBm70Dvmd5KS7ftQ+LXgUbIlw2
	 aI9iKBQO5lwiM7/gToyOvrYRvNY2E4QXmVlIIlWPr7bG/d0G/GJ1ZW69cqV7DRuK26
	 Z0ukVnTYd6gcQ==
Date: Tue, 8 Dec 2026 10:35:34 -0600
From: Rob Herring <robh@kernel.org>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@pengutronix.de, f.diener@pengutronix.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
Message-ID: <20261208163534.GA449882-robh@kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
> The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
> the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
> configuration that the mask ROM evaluates to select the boot medium.
> Software can rewrite it prior to a warm reset to boot from a
> different medium next time, e.g. SD or USB DFU.
> 
> This readily matches syscon-reboot-mode, but lacks a binding for
> its parent syscon.
> 
> Add a dedicated binding for the register with an optional reboot-mode
> child. syscon.yaml isn't extended instead, because it allows neither
> simple-mfd nor child nodes. The AM62L gets its own compatible, because
> its ROM supports a different set of boot devices.
> 
> [1] https://www.ti.com/lit/pdf/spruiv7
> [2] https://www.ti.com/lit/pdf/sprujb4
> 
> Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> ---
>  .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> new file mode 100644
> index 000000000000..1a9b5d2fc68e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> @@ -0,0 +1,54 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Texas Instruments AM62 DEVSTAT Syscon
> +
> +maintainers:
> +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
> +
> +description:
> +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
> +  boot mode configuration that the mask ROM evaluates to select the boot
> +  medium. Software can rewrite it prior to a warm reset to boot from a
> +  different medium next time.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - ti,am62-devstat
> +          - ti,am62l-devstat
> +      - const: syscon
> +      - const: simple-mfd
> +
> +  reg:
> +    maxItems: 1
> +
> +  reboot-mode:
> +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
> +    description:
> +      Reboot modes selecting the boot medium for the next warm boot
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    syscon@30 {
> +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
> +        reg = <0x30 0x4>;

Looks to me like the parent of this is already some form of 
syscon/simple-mfd. And with a single function defined, this is not a 
*multi* function device. 

So get rid of this intermediate node. If "syscon-reboot-mode" doesn't 
accept "reg" instead of "offset", then make it accept that.

> +
> +        reboot-mode {
> +            compatible = "syscon-reboot-mode";
> +            offset = <0x0>;
> +            mask = <0x3f8>;
> +            mode-emmc = <0x48>;
> +            mode-usbdfu = <0x250>;
> +        };
> +    };
> 
> -- 
> 2.47.3
> 
> 

