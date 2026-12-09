Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1191E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pAWg6nFb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfVfnoEl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=; b=pAWg6nFbmJIwqyKABLQWzjS7CK
	w4J8Bv8KfsS1mb4xBKwYjjVfQWf++RmitoQROELiY1hl/mmEtqQSKyr7pw769D8ZP6R2X07hrvUAN
	dsaZ3FuxO/ThCOExQLoOpQBZOuek4GfkXoladivXqjR5GgFsHGXlz+G6E0pmVGYtKvQUMBYnTePwD
	6Aa2vU8jsesiXuxH+nQ+RvZulHjpf+GsU8/NI88VGJVUFvT5fM9snfJrKJUHLeeSo6LqSuQNZE9iL
	UtBz84MXbYfvFRlY5RdzLycmHwA/adSSpmDkpAObcPfbS7yCi3as/bqHMZLdcltot3Fj4Pf/PBfpe
	YhbkEyOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJux-0000000CUtz-0rVg;
	Wed, 09 Dec 2026 15:49:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJuv-0000000CUts-23Rv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:49:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0CB04042F;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABB91F00936;
	Wed,  9 Dec 2026 15:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831355;
	bh=Yt8WfAVukAlhEIFwTORkCIhcLckjsTtEIwfihD27Dh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AfVfnoElbcho1SN1IePv2+z+yNhdC/S5fcdL48F1cKZZlgjyjo2EKdrnIT9jYebAU
	 DEnrz5VyidKUlnb2mnHDah+Nyd7P9RtU/4M76lGZL54K+7NOnlSp+eQlUNR2QrcB7h
	 nD142X+PvK+a2sgrkpHcG2xppQWjfNJlbNyV4wyp/ChqXBUhvBTPODr5kfDUvm/rm0
	 c6n/AMqmaE3BxwdAbC7h+eElp4sXuDOkT3EAJK5UlbYR4JPxv2rQlYCvaYqhGTqnHx
	 FmvcyvaGPzQ+94lWyikexFb9DjXHtqV4rkz5W7vdYQt/oIE3k98LW7Ow5NhSkwLe8y
	 PunRIdzsyrniA==
Date: Wed, 9 Dec 2026 09:49:13 -0600
From: Rob Herring <robh@kernel.org>
To: Swark Yang <syang@axiado.com>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
Message-ID: <20261209154913.GA2774510-robh@kernel.org>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
 <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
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

On Tue, Dec 08, 2026 at 09:57:57PM -0800, Swark Yang wrote:
> The Axiado AX3000 SoC integrates the Cadence I2C controller.
> Add a specific compatible string "axiado,ax3000-i2c" to support
> its hardware features, including SMBus Quick command capability.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Swark Yang <syang@axiado.com>
> ---
>  Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> index 4dc69d54f75d..a850b9e3e2cf 100644
> --- a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> +++ b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
> @@ -18,6 +18,9 @@ properties:
>        - enum:
>            - cdns,i2c-r1p10 # cadence i2c controller version 1.0
>            - cdns,i2c-r1p14 # cadence i2c controller version 1.4
> +      - items:
> +          - const: axiado,ax3000-i2c
> +          - const: cdns,i2c-r1p14

Combine this with...

>        - items:
>            - const: axiado,ax3005-i2c

this. IOW, use an enum with both compatibles here.

>            - const: cdns,i2c-r1p14
> 
> -- 
> 2.34.1
> 
> 

