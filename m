Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8189606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BqivDzEv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZj+DEeh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IW9joBtMKGAuxp0TiO18sVF7renw9P7hv8ShotpQiTE=; b=BqivDzEvDZGP00
	nygHI7BhkH62i5PpXhDwnR8jPbQQwkjTqMqUT6bocu20O+tOJtJF5JKitdqbTegJGMRCHNhGLneRJ
	fGQcVRDjLVzsDq/BRD8sggLf7xdUOqUYaOJpgfOosiKeajhqFMLPfft4DAcp12psWUyvoA6l09MTM
	ECfSSQOvdaed9sg2j+0rnO7rjfIXw9BaBWAyPx26t7MpAs8RNgeDExUav0qiVZMTeti9XMMXqguyh
	D1zybt2seClXh0DT5/1LB1z7sZB5/LxAnBI0scV1OOoCtYtGdKFJR88lT4/l8zsHrjzIz4VB+26J2
	1McSxmIN+95mYKwrkw+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQL5-00000004bXB-2eha;
	Mon, 07 Dec 2026 04:28:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQL3-00000004bWX-3cnS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 04:28:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 516F6601D4;
	Mon,  7 Dec 2026 04:28:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BBD1F00936;
	Mon,  7 Dec 2026 04:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617713;
	bh=IW9joBtMKGAuxp0TiO18sVF7renw9P7hv8ShotpQiTE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oZj+DEehJDM2mu0P1cVSh0zrzjCphuNyhgR69NLjffftYVjkFP82JfM6TAc7knA7K
	 +15Hxj0JY/DRGsMFCc1k1nxv3EHf+VUK79gcw8ZEc4PKXvnCp+LxjVSOowHkErVPrk
	 FJn0Iqh0ib1m5MNZgxkrxbytkuSRzBjbJMeT/ld0yhx5iwIzZuX7GSJ1bfq59oizhA
	 r0h+RsPElGNCGTU6Dxi+i+5O1ZxqOz0KkjkOCvVSN3ZojOlz2/wlhWgPG600Y1jjtB
	 plJxJIZQCCa5GZgrU9oLVAvFSGyvd8BN0s9dwXcCrus9IJNuZGRuC66lRlv6wXoYhn
	 u+8pF259dIOfA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3
 board
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zunyi Hu <roberhu001@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261206024746.6838-1-roberhu001@163.com>
References: <20261206024158.31959-1-roberhu001@163.com>
 <20261206024746.6838-1-roberhu001@163.com>
Date: Mon, 07 Dec 2026 05:28:29 +0100
Message-Id: <179661770935.531324.15521577899827993978.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-06 10:47 +0800, Zunyi Hu wrote:
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.
> 
> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
> 
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
>  
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian

Google gives me cosmetics company. Commit msg tells (helps) nohting...

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

