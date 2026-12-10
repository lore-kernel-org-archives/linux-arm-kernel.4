Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79625606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CkKM9hp8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwrdy7hB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ydNzCBUQ/XqzQ+LVzuSGzzX2EIBPM8gI9OAASatMDLw=; b=CkKM9hp873q2H7pDvWHnGXtbFZ
	YaFBWAqybiiPGNT4rgVX7x0gaVktzJTC5AjmvFH09kvbSuCAPokrbDfbMlw8TzQDdns3Y6fpbalwK
	u5ElyBJ9ddKEfpIDDtlyQKQpu/yTo7C7z7bpdonoSXqJW7RqhC9kP6g9WKk2TCZOjnmuvTfkXi/dg
	ffgsJqkvofy71QNhdVNKXH8+kQ/1N0TKueMlTo5OpqHkgLhE4JJELseisdOg3AOOvpdFKduFaOQDy
	7TPOc2pSDdUsU86wAbrzFEKQPYqKUSUuz/WydIbWx242lirB7O1T7xRf3/v9wkmbXxhTIFi8kzdnE
	MD01EYfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblDh-0000000Gc8l-119o;
	Thu, 10 Dec 2026 20:58:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblDf-0000000Gc8c-3foo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:58:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A9BA45896;
	Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10C221F0092B;
	Thu, 10 Dec 2026 20:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936307;
	bh=ydNzCBUQ/XqzQ+LVzuSGzzX2EIBPM8gI9OAASatMDLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kwrdy7hBdBiwHkoxVBmEMZSAXMlhJs252CVdor0QJ5/Otap5TbbqW2ex7+p2TBnOk
	 Y4Elu3YVxPtDfmJRVNF0YvbqlezP02EDFLGclIxmYFO0tnaYAET0CndS+JKvQkLXEd
	 Ra1V4wBnaRFEsZbwH/p6YSj5fnb5Mz3Noi0Ow0iNinsCCHYRFt7sI2C/R+jYTjrMAQ
	 zQ7o81txrQk/oA/5+koM6AFzPiuFQo6KdmHwmgqcyI9n+w9HMG0WuaH8nAyRXSJ6L9
	 9Bdyaqr25DnRNePiuBryzHBuzRudPN8OvnZS4ayefshQZeYCiLwZAuYZb+gvEWcEwT
	 Zrp+iwk6xFegg==
Date: Thu, 10 Dec 2026 14:58:25 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 2/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
Message-ID: <20261210205825.GA1900678-robh@kernel.org>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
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

On Tue, Dec 08, 2026 at 09:33:10PM +0300, Fil Dunsky wrote:
> Describe the CS7542 syscon, its clock and pinctrl children and the
> individual reset lines. The clock child exposes the three rates
> selected by the boot straps.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/clock/cortina,cs7542-clock.yaml       | 32 +++++++++
>  .../soc/cortina/cortina,cs7542-syscon.yaml         | 79 ++++++++++++++++++++++
>  include/dt-bindings/clock/cortina,cs7542-clock.h   |  9 +++
>  include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
>  4 files changed, 138 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
> new file mode 100644
> index 000000000000..49ac9ec7f7fe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
> @@ -0,0 +1,32 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/cortina,cs7542-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 clocks
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The clock controller is part of the CS7542 global control block. It
> +  provides the APB, CPU and AXI rates selected by the boot straps.
> +  The output identifiers are defined in
> +  dt-bindings/clock/cortina,cs7542-clock.h.
> +
> +properties:
> +  $nodename:
> +    const: clock-controller
> +
> +  compatible:
> +    const: cortina,cs7542-clock
> +
> +  "#clock-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - "#clock-cells"
> +
> +additionalProperties: false
> diff --git a/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
> new file mode 100644
> index 000000000000..427c0311974a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
> @@ -0,0 +1,79 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/soc/cortina/cortina,cs7542-syscon.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 global control block
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The global control block contains the boot strap status, GPIO/peripheral
> +  mux registers, reset controls and the secondary CPU release register.
> +  It also contains controller reset lines. Individual
> +  reset lines control NI, FE, TM, scheduler, QM, NI XRAM and the entire DMA

Odd line wrapping.

> +  block (LSO and SSP). The network engine consumer must acquire all seven
> +  lines exclusively; it cannot run concurrently with a separate SSP DMA
> +  user. The flash controller has a separate reset. SDRAM is excluded.
> +  Reset specifiers are defined in dt-bindings/reset/cortina,cs7542-reset.h.
> +  The pin controller uses the same register map through its parent syscon.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: cortina,cs7542-syscon
> +      - const: syscon
> +      - const: simple-mfd
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +  clock-controller:
> +    type: object
> +    $ref: /schemas/clock/cortina,cs7542-clock.yaml#

What sashiko said...

Rob

