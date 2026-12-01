Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5E3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kgx+eMza;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV424t96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DtQ9frrCLWAGPrCQ5FEhKWs2XsvCcKqxPHD03KPnQ/0=; b=kgx+eMzaox2RDls1VA8I+LewAt
	nR2ksvXhb9o8zmAdeYEnZqk+/N6LPOXK+vxLdSH0xScWcVmRJ4IWKPCcvvRASuQ4SIlnUsq16aSEm
	2ajtrBwbtt49YF/z4TAMQYoZ/KouM7HqVXtTMo2y02/Mlf9BFZ38TCrDl1Pbx3D8CwttVdWvgG92L
	xOL7RkfjhBd/zSJbYxGZk7/+8/7kP8mtWpwdK6L1+uP+n2y6/mJvTZikE0t0WfTRGSbyJK6612c/w
	sn6ybCfY2CASu3Z/+50hxghmuThiZnJG9otIVhFSU/VTSKs5pn0S888ruKbhqT9S3OTEvXXO4cmno
	Yd5NXoUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGGS-00000006htp-1cI0;
	Tue, 01 Dec 2026 05:18:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGGR-00000006htY-2thn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:18:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 252D541746;
	Tue,  1 Dec 2026 05:18:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F211F00893;
	Tue,  1 Dec 2026 05:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102331;
	bh=DtQ9frrCLWAGPrCQ5FEhKWs2XsvCcKqxPHD03KPnQ/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JV424t96XHB1N6cpxi8hq1XUjOhQsSdsjlTFhQMwwlwdd91EGZFV2WWn3Gr3qyYs8
	 YCbkFrdHL8tRCsAObQpw/hniVAkNoAAKu92IAnU1wIr1psN94FfitC99jBomsf+xVi
	 +owm6xhwLipWmAq+OtCmkEXu8vbZgW5OmhRv4o9+7slqefQihzVpwX2woDK8mdzJY+
	 vGqbb+aRyz0H1HxxRzRpxotvPuyI+80njudwX3e4HrLzQG2N36ebSOqZVAjfn4CPLV
	 x5e01JSwHXxNiLiOIyztR6tvlWBni7Fnxd2sqBBysv6xsVlpI1hQi7Gbr0Ap0kHZVX
	 +LDCNhe17UU0w==
Date: Tue, 1 Dec 2026 06:18:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Junhui Liu <junhui.liu@pigmoral.tech>, Jerome Brunet <jbrunet@baylibre.com>, 
	Pablo Mazzini <pmazzini@gmail.com>, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, 
	Lukas Schmid <lukas.schmid@netcube.li>, Cristian Filipescu <filipescu.cristian@gmail.com>, 
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 1/5] dt-bindings: arm: sunxi: document Radxa Cubie
 A7A, A7S and A7Z
Message-ID: <20261201-primitive-augmented-oryx-10b18c@quoll>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
 <20261126-a733-cubie-a7s-dt-v6-1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-1@gmail.com>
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:35:33PM -0500, Enzo Adriano wrote:
> Document the Radxa Cubie A7A, A7S and A7Z with their Allwinner A733
> SoC compatible. The initial device trees for all three boards are
> ready to use these entries. Radxa's Linux 5.15 A7A DTS already uses
> the same compatible pair.
> 
> Link: https://github.com/radxa/allwinner-device/blob/6d911d1582dcccdb5a4c38be8d3c1ee851019795/configs/cubie_a7a/linux-5.15/board.dts#L5-L9
> Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
> Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since v5:
> - Fold in the A7Z compatible from Vinicius's binding patch.
> - Drop Alexander's Reviewed-by, which covered the A7S entry alone.
>   Krzysztof acked the A7S and A7Z entries separately. Leave the Acked-by
>   off the combined patch since it also includes the A7A entry.
> 
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
> index 7da84e2de748..7a7f96f21f57 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -857,6 +857,21 @@ properties:
>            - const: radxa,cubie-a5e
>            - const: allwinner,sun55i-a527
>  
> +      - description: Radxa Cubie A7A
> +        items:
> +          - const: radxa,cubie-a7a
> +          - const: allwinner,sun60i-a733
> +
> +      - description: Radxa Cubie A7S
> +        items:
> +          - const: radxa,cubie-a7s
> +          - const: allwinner,sun60i-a733
> +
> +      - description: Radxa Cubie A7Z
> +        items:
> +          - const: radxa,cubie-a7z
> +          - const: allwinner,sun60i-a733

So when patch is combined into one you can spot the redundancy. This
should be just one list (items) with enum, because you have same
fallback.

Best regards,
Krzysztof


