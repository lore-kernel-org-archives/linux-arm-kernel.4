Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC9C606A687
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 11:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yX6x9S7J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKnobHHS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=siRxcxBQtnUvOxe9YiwAs430BYvHQ8oiDpjv4rJauzk=; b=yX6x9S7J8SLa41eT0TP8GQuqrJ
	BDtuX0QDl6tWmaddFEDn/kh+hXWGv+TgcyKp8SSO1BfZso/ajcETsMz3AWygauJmx2zJr6JUmGuo3
	PlIWLiGgoH6UIZJ61fMFn1E3qKb3IOeKbsKFe+ctBC0O3+okwVuMcSW0a6OA6zsrcj2K8YcyS+JT5
	ya0UNOytsducr0sXagFPUyUnTPp/Is/Zn7OhqBZ/VwYekPZ4DdIommBGU1aQ7vvCHlx8u1B9y4djE
	p4M2yEWDYEZykaiMzDOaWkJeF14zww/3dcSr/wXLOp3+7QCUqgA4qNmSECxEXQeQA0cLnnoOmLguK
	c61AiRzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjx5y-00000002RZw-1E5Z;
	Sat, 02 Jan 2027 11:16:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjx5x-00000002RZl-05hu;
	Sat, 02 Jan 2027 11:16:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 582D9435CC;
	Sat,  2 Jan 2027 11:16:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D08E1F000C4;
	Sat,  2 Jan 2027 11:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888580;
	bh=siRxcxBQtnUvOxe9YiwAs430BYvHQ8oiDpjv4rJauzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MKnobHHS+3CtFpVnIorRDDorjHHr5oGqQCEWKSP7hJDpizGBlFQiuZhfyfRc1E+lp
	 PqytkKzysCQ2sTzyoFLx0emoaLzlTtQI+/kTOuL3uHva4KqU6+5PY7zGwVERPbg6fM
	 valaoAqUkOgXQjwlPpQkS8wlOZq62ciE+RpZenQ2Sqvlp/+sxmKhV8XJrAmQraZK70
	 4WUsN6Q/JiTGLWLKNNSBY9k/hw6/wgX4FS9GfkOdjb7Q0pz5UF3n2TIXXl8MeubzZg
	 bs9uczpFA399nyF27XljgVdTUuHz6LjUO6WavVz79OGy0oUExXpqwnKXBKZX+eVbQq
	 2aDRw+NiZoFXg==
Date: Sat, 2 Jan 2027 12:16:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: HaiFeng Zhang <3168522529@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: rockchip: document Firefly
 AIO-3399C
Message-ID: <20270102-furry-silver-prawn-28cc3a@quoll>
References: <20270102042755.113414-1-3168522529@qq.com>
 <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 02, 2027 at 12:27:54PM +0800, HaiFeng Zhang wrote:
> Add the compatible for the Firefly AIO-3399C board.
> 
> Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
> index 687823e..889f5ce 100644
> --- a/Documentation/devicetree/bindings/arm/rockchip.yaml
> +++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
> @@ -178,6 +178,11 @@ properties:
>            - const: firefly,firefly-rk3399
>            - const: rockchip,rk3399
>  
> +      - description: Firefly AIO-3399C
> +        items:
> +          - const: firefly,aio-3399c

Why isn't this simply enum with the other entry?

> +          - const: rockchip,rk3399
> +

Best regards,
Krzysztof


