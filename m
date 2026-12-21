Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DD8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kzv9ri5z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=flVWJvLj;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jSpUUaOs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58/3NXaR6GdKGSMUMkU0C4uFEYelQZhQLZp8ZXWhXks=; b=kzv9ri5zA7hmIt
	TOVF1VhHCipFUKPbGjAJkUP/yzmbrKqq/upy6Xmbbdun0Q8YE917puzBA+4yokT8WYD6Fdi9EqEEO
	vYs37Ow27i1jBcSwjdFvRabXYsMbPWBIBaevfaVYOKG9wm8MFHfTEs/ytC7oQrDFmcTBMEJ0YsEpd
	Oqvh9tXm2oiRBzPj8yVoej2rCApY2XtZttqpxw4IV8VxO1kuHOdEduD5IjwTVGCZ1e/jxRNdjhu+6
	pJcibDnyV615+zPBb83g/cagkP3MmVexw5yzT0gK864PhIznYtHMkwM+MOdbn7uheaX7QY1xkViTq
	GGeLA0r2tzXQv6uKAl1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2u-00000007uy7-49Ip;
	Mon, 21 Dec 2026 11:59:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1G-00000007tQ6-0TOv;
	Mon, 21 Dec 2026 11:57:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=58/3NXaR6GdKGSMUMkU0C4uFEYelQZhQLZp8ZXWhXks=; b=flVWJvLjyasaen+1c9bXCkYPjX
	3pzayCFEh+wvW/O4vmGKkT8VjGK0oTRZrGL+9iaHDTEbOy/wYoU//SItryeJOn+vyLESG4DAhIcJm
	qMTQA9rIzjWHzJSnCYghGKto04ihggeew250sOSpnViQf04TuwqPTy3MJ7ZnGSSgwJqmISg42kCAX
	TEmzkxs/YTvirNnplocrwOfFyogVFadjJ5693EkEBXGucmHUdowtzEWJob0MFuc4mEtwdgZL+Zze4
	/WRwCg73Dxfb29HcZSbNHrrOBdWQvNAeQqcJkyUON9oFxmTbemXRKlP/GQjFfqS0AYYQnp723BfJZ
	iSMAkX0g==;
Received: from bali.collaboradmins.com ([148.251.105.195])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc18-0000000AQAk-3648;
	Mon, 21 Dec 2026 11:57:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854240;
	bh=P/j7C+E1KMfHXUPllwWNrf+LGCs0V4PYLvJMaRqSXC4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jSpUUaOsySsQmqgf7SiJizTcQHAIMec80wb9oNqgtPKYw4AEFJr4noF6Z8qP4DnvW
	 v8gQyXZtNyTizQXp61u1B7k8W6mw0de1cnVouHfBvnZ19vIKxTh+45gew+ONUrfp+I
	 pDSG9MVPqB4QGoU5zhCD0x3wY3bZzLHcLbUoRKXk8xBVc1SaUFeB00pPMSstEVnnKm
	 rTauqoi9O2vzNaykdqWUpm0ek8gakEz8Y7TW+X7+7mbEDATt+8Mfpo19Qzx3NvdA79
	 HyHNOZT37TguQiqv4A4+akGBJ+d8TkyN6oULtM1zAzRDMA7u0weIS5UgwEDC2GgYXH
	 Km17+8v8ToOcA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3563C17E034F;
	Mon, 21 Dec 2026 12:57:20 +0100 (CET)
Message-ID: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Date: Mon, 21 Dec 2026 12:57:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
To: rva333@protonmail.com, Chaotian Jing <chaotian.jing@mediatek.com>,
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_115727_168721_632530BB 
X-CRM114-Status: GOOD (  18.44  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string for the mt6572 MMC that is compatible with the
> mt8135 IP, but doesn't have a source_cg clock input.

I bet (and I'm 95% sure) that it does have one and that you did not find it yet :-)

Please add it along with the other ones that have it as optional - you can thank
me later for that :-P

Cheers,
Angelo

> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
> This change was tested on Lenovo A369i and a few other devices. eMMC
> successfully reached HS200 mode, while microSD also correctly
> initialized in SDR104.
> ---
>   Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 19 +++++++++++++++++++
>   1 file changed, 19 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> index f2687a1f4812..129a332c93b4 100644
> --- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> +++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> @@ -30,6 +30,9 @@ properties:
>             - mediatek,mt8189-mmc
>             - mediatek,mt8196-mmc
>             - mediatek,mt8516-mmc
> +      - items:
> +          - const: mediatek,mt6572-mmc
> +          - const: mediatek,mt8135-mmc
>         - items:
>             - const: mediatek,mt7623-mmc
>             - const: mediatek,mt2701-mmc
> @@ -257,6 +260,22 @@ allOf:
>           reg:
>             maxItems: 1
>   
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: mediatek,mt6572-mmc
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: source clock
> +            - description: HCLK which used for host
> +        clock-names:
> +          items:
> +            - const: source
> +            - const: hclk
> +
>     - if:
>         properties:
>           compatible:
> 
> ---
> base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
> change-id: 20261215-6572-mmc-a81a3629c145
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>


