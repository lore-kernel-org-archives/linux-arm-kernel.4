Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PzImmBCg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2KZJ9uw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/boLZ0K5rb4qW/Qh42xPwbNigNXwtDGfAiAw91kp5PY=; b=PzImmBCg29B21j
	NTKRb0dS4SgsvDAqfcGAoS7t1+GNieYeV6WX8fzOjwGvesDoq16jrgbsvMyoFSq0+Jy0Lw545wQRx
	K1IWjW5JWoa79UgoSvsH69uAUOVXxIaS5XaOduECqbimWFf/pVdxt+BNZLlqAd67KRGvk+lnLRq1w
	DfKt9XuLbBhinjMhdfPeF5xXz/sASow9pY3HCGM8NyTCFGiHATtLDA6zV5fsL2aOK9U29QIsVGwm/
	Y7ve+8pbfKm2mT5ovQNbAyV1q6wGPYlX9Sz97c95zjNEXvfKan4LM7ySrnepfMysKffrJvONk24Ph
	zi1Qv+jp0lN2PDk0HOEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg21c-0000000Axwv-1wSF;
	Tue, 22 Dec 2026 15:43:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg21b-0000000Axwd-0ob7;
	Tue, 22 Dec 2026 15:43:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F186620DC;
	Tue, 22 Dec 2026 15:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4311F000D9;
	Tue, 22 Dec 2026 15:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954217;
	bh=/boLZ0K5rb4qW/Qh42xPwbNigNXwtDGfAiAw91kp5PY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=h2KZJ9uwU8yNdFSaV9H/Iz2KY11v+Bsguy6DdJjkO8tMk6DmFF0wCpy5PxMYHDLWc
	 cuI9mWjIuSGIv3Hvn7zBMRE4mVfr4BhP9dX3YdnxAkMdYD64P+2+PUcHCzLN1VGkSt
	 RElNH9mKC2Lca/cfDd9QtO7HAloPovjXsf8Y4AG8FnIjRVKyoL4IQDZ4CqKV9kwWSl
	 uoxIUlopGVCOaVmIlYIRn6F5qP5rBrBPB/m1hlxJUKEG6e6J/UxIaROW+761jozZK9
	 LzLZk4GpbhZkcjtj9Vobnrh7GUFqj37uLuGkE7KKC1QU0D47zgrDmlhZwOnhQS3Hbf
	 fbdGvPvq3AsjQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add
 rockchip,rk3576-rknn-core
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, ddrake@baylibre.com, royalnet026@gmail.com, 
 sidong.yang@furiosa.ai, ulf.hansson@oss.qualcomm.com, 
 abel.vesa@oss.qualcomm.com, sebastian.reichel@collabora.com, 
 chaoyi.chen@rock-chips.com, shawn.lin@rock-chips.com, 
 finley.xiao@rock-chips.com, diederik@cknow-tech.com, alchark@flipper.net, 
 leonard@lausen.nl, vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 iommu@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
Date: Tue, 22 Dec 2026 16:43:34 +0100
Message-Id: <179795421476.221401.13470484182166941515.b4-reply@b4>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 18:29 +1300, Jiaxing Hu wrote:
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 4
> +        clock-names:
> +          maxItems: 4
> +        resets:
> +          minItems: 2
> +        reset-names:
> +          minItems: 2
> +      required:
> +        - sram-supply

All this will conflict with other patches in-flight, so be sure one of
you rebase that part correctly.

> +    else:
> +      properties:

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

