Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F28606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QmfNaR7u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkoMs8qF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EqBILl/1dJaEJrmG1bV4X6pSTjO7hmEiE34fir14ipg=; b=QmfNaR7uJqy9EDQ1LO94OzDZaU
	YxQ7a7bwR5wcLQEsOk+ANa6uLGM3qoWXBNHfxg1qT5IRWhydvvkIdJ6dSX5CtN4RwzgiRXtxC7BsK
	rijLr3tqlQN9g+9Iuj9N2EBzdFiRoHDo9iLU5wqNbGR9bh2uOG9vId0lvgQE97fInMDXwSnCWrBJF
	X+ORAxXBzUIK3G6YgT+6Xa3Aj2KBublEK2dnNdms/BRJnAHLmwHPF9dldD3I7A0r0cuVPs5Htlx4B
	WibElDCBFF/KQtDQzbDB93iWYAjd0cbKcq9rGceyJUVh8SrdzUC+tzZcyMbRdmC8bfL//wJmTMHMz
	APCU0YOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbS1-00000001mSJ-0VN0;
	Sun, 29 Nov 2026 09:44:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbRz-00000001mSD-3Hez
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:44:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C43B40161;
	Sun, 29 Nov 2026 09:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1DB1F00896;
	Sun, 29 Nov 2026 09:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945443;
	bh=EqBILl/1dJaEJrmG1bV4X6pSTjO7hmEiE34fir14ipg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RkoMs8qF4YLHPQmMdwd4Wk8q9SJxCopmmbHtKJCbVNQcXZC2W8BZCjNCRjVWidPgK
	 cqARaEPxOuOAIhtcQtUrw0k2DKf3tsTpk9g7VZ5Rr7OCDlepsVCrTr2PB9hB/JxkIs
	 0gIA9+W1x/mX0t/R9w2MQFu81JykDjuN9rv6ne7s2nW7MHA14RC9rJEZ0tW7HV6/ML
	 Gmmh7EjryVh7ZXgwB5KMb9dHd53Os/snHvvrQXPeldPcnLizRpXJJOwVukzq3P08o8
	 NVVZ/bas/jrXjHjKGVk8srot2oMeJWJvY1Q75OCDV/tIAvDhS7x2l9IRcKuILLxaHZ
	 YzQv9SqhcMjbw==
Date: Sun, 29 Nov 2026 10:43:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Michal Simek <michal.simek@amd.com>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, naveen.gaddipati@amd.com
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: xlnx,audio-formatter: add the
 AXI4-Stream clocks
Message-ID: <20261129-talented-basilisk-of-warranty-ab8fdf@quoll>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125114839.3642735-2-katta.dhanunjanrao@amd.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 05:18:36PM +0530, Dhanunjanrao Katta wrote:
> The formatter has four clock inputs. Besides the AXI4-Lite control

Here four, a bit later 3 or 4.

> clock and the audio master clock, each of the two data movers has its
> own AXI4-Stream clock. Only the first two are described, so a device
> tree that lists a stream clock fails validation.
> 
> The MM2S and S2MM movers are instantiated independently of each other
> and a design may have only one of them. Let the third name be either
> stream clock, so a capture only design does not have to leave a hole
> where the MM2S clock would go.
> 
> The descriptions of the two existing clocks are wrong as well.
> s_axi_lite_aclk is the control interface clock and not a clock for the
> data stream, and aud_mclk is the audio master clock.
> 
> While here, move allOf below required to match the layout used by the
> other bindings.
> 
> Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
> ---
>  .../bindings/sound/xlnx,audio-formatter.yaml  | 22 +++++++++++++------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> index 82fa448bd2e9..a9463f3bf864 100644
> --- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> +++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> @@ -13,9 +13,6 @@ description:
>  maintainers:
>    - Vincenzo Frascino <vincenzo.frascino@arm.com>
>  
> -allOf:
> -  - $ref: dai-common.yaml#
> -
>  properties:
>    compatible:
>      enum:
> @@ -38,15 +35,22 @@ properties:
>  
>    clock-names:
>      minItems: 1
> +    uniqueItems: true

This should not be needed.

>      items:
>        - const: s_axi_lite_aclk
>        - const: aud_mclk
> +      - enum: [m_axis_mm2s_aclk, s_axis_s2mm_aclk]
> +      - const: s_axis_s2mm_aclk

Looks like you use source clock names, instead of actual inputs.

>  
>    clocks:
>      minItems: 1
>      items:
> -      - description: clock for the axi data stream
> -      - description: clock for the MEMS microphone data stream
> +      - description: AXI4-Lite control interface clock
> +      - description: audio master clock
> +      - description:
> +          AXI4-Stream clock of the MM2S data mover, or of the S2MM data
> +          mover in a design that only has the S2MM one
> +      - description: AXI4-Stream clock of the S2MM data mover
>  
>  required:
>    - compatible
> @@ -56,6 +60,9 @@ required:
>    - clock-names
>    - clocks
>  
> +allOf:
> +  - $ref: dai-common.yaml#
> +

This change does not look relevant to the commit.

Best regards,
Krzysztof


