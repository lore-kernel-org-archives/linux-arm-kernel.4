Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603B1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M8iZmBrC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJjousPs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:Message-Id:
	References:In-Reply-To:To:Cc:From:MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/RzchYhGGnxbyzunv8VvDP7NG+98fN1UkDcvo5gExeE=; b=M8iZmBrCfc9zVP0V4RhhgQk+In
	xi31Cbnwj93TaRaYtSI8p/iE+ez4PD4Ox2OEGqVGI26thF1otnmpHXqluzKx0jkD6HYWfrl4l5QhI
	YVmssVXrMeEk+3A8ZsSFzAU/fZ7Cx5Di3CM/pXk1ElUkcmFSvuYAfClfJfxzu9j7awMr9iAmDRea7
	iNkpl91N8LfGuXLb93uj64vUTUz4h9X5yrmrregXe+mP/zMepah6fdk00TjVyWYBDjf4fpjzKYAB2
	wmVrz0E5lYKclB0i+KGmdL32jgUsVVXOT/DvzrvTF1dZjlQC2SsILoRRQOaXe5jNRPevk0BVCB/Hm
	u3xxw8gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY5x-00000005fHT-12P9;
	Mon, 07 Dec 2026 12:45:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY5v-00000005fH3-192R
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:45:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C589943749;
	Mon,  7 Dec 2026 12:45:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4311F00A13;
	Mon,  7 Dec 2026 12:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647526;
	bh=/RzchYhGGnxbyzunv8VvDP7NG+98fN1UkDcvo5gExeE=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=OJjousPsN2aLLn0KqNiZf7LCILmsJ1UlsMvHGwl9bYWUW9t3cbU4AGUy7e57qXu67
	 D3KuCTdYe3XsiX0XqsYe0sIBK3oOmP8ViILhLX81CELtZHSmygJsRNmfaUuDC+tkcY
	 retKfLnFPydMlXw96GQCkOnJ+ysfPnG/NfT+VRPkhQs9HDZFaPnTlbnZ97VOqTxuIS
	 0ombckHg2wqgxWlu7FGjNN0EJf+HksbVIkPU5Y9/u0nIQmdfFYxDQuFuq/zPlzJuQK
	 UNUK7CqrrcYx/aOtRqX5JM2G+wU7FkZBZOeZVL7t5g+tb4oQTpcbXQZX8RQzRfl6Wr
	 J/Aq6pnrh9azQ==
Date: Mon, 07 Dec 2026 06:45:24 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: nicolas.ferre@microchip.com, devicetree@vger.kernel.org, 
 mfd@lists.linux.dev, alexandre.belloni@bootlin.com, lee@kernel.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org, 
 linux-arm-kernel@lists.infradead.org, claudiu.beznea@tuxon.dev
To: Shaunak Datar <shaunakkdatar@gmail.com>
In-Reply-To: <20261204213115.366227-1-shaunakkdatar@gmail.com>
References: <20261204213115.366227-1-shaunakkdatar@gmail.com>
Message-Id: <179664749518.3211398.7580172672868007464.robh@kernel.org>
Subject: Re: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT
 schema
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


On Sat, 05 Dec 2026 03:01:15 +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT Schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
>  2 files changed, 105 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.example.dtb: /example-0/smc@ffffc000/ecc-engine@ffffc070: failed to match any schema with compatible: ['atmel,at91sam9g45-pmecc']

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261204213115.366227-1-shaunakkdatar@gmail.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.


