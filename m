Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D9E606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yqPq3pNn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z495j+DJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pG9qc4KsTdQ1LHGQ7S94EZH5uzcvcDAOkUvh0MNtKbk=; b=yqPq3pNnDrw9BI6iR82osP6NeY
	b9blUveMC/260osmCBy3lRLTUlWKvswuayuJ5KJoil2Ady4qAbNtM/ZZ+1hxveWMD/2IPNKkwvviH
	7UpZEat7pnhxYWTMH4d5xSA9wshkC7rnfac8Hxjk20CfH4Zg69/5RzbI5U+/g+ob+Dd1srdnd2TkM
	C9YN6K3Bv7jIguQ4lqtyQG508Jhcbcw+Ly/tIjRwf3pcbblM4kaxPG/jGKr2iWN/2jDK/d65S7q7F
	zwbgYcasPLmV7iMK43FrCgEeJd2QxnfCVSUjIV64duTcXo+1Xio39u/l6Xiv8dfnLKZPhDDAuloRE
	C9GdBLnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFJ-0000000D7LZ-0ukG;
	Wed, 23 Dec 2026 12:15:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFH-0000000D7LC-07Xk;
	Wed, 23 Dec 2026 12:15:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1D5643D1A;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5541F000DB;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=pG9qc4KsTdQ1LHGQ7S94EZH5uzcvcDAOkUvh0MNtKbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z495j+DJYYxkVfeXX3lUvuZZPy9GeG/lmpzpDXmHaosK8AfCnlMr5HT5O7z3weAH3
	 YIGb81eFM09SL6F+sHmdYj/1CLCRCf5Z61rn5ra209rdvrRkrz+NgpsbE+7GCLl7Qn
	 CC3KD1NLphL8WCmI/Z+v7t8uIEGQ4B4LjMj0lphQo3rXMU1/VHzBHoK5O01co1bfZX
	 KVofcZns6H/Zgs+D0EgEvQK4/MShAn4TOvaYxU/ej3aMpSIZpGLVF90aSNzvrcZaw+
	 AmYO6um5yNGdNjrv9RuBFAJ0ehDw/xJdsrDLEGLEVDKZBxWx1zxnCXv9JljXNl4rBL
	 CU2uetYcN4RmQ==
Date: Wed, 23 Dec 2026 13:14:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: arm: rockchip: Add Tronlong
 TL3506-MiniEVM
Message-ID: <20261223-auk-of-easy-happiness-eb1aae@quoll>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-2-c48bdb63d136@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-b4-tl3506-minievm-v1-2-c48bdb63d136@gmail.com>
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


On Tue, 22 Dec 2026 23:54:28 +0800, Liu Changjie wrote:
> Document the compatible for the Tronlong TL3506-MiniEVM with SPI NAND.
> 
> The SPI NAND module routes SDMMC to the microSD slot on the carrier.
> The eMMC variant lacks this interface and would need a separate
> compatible.
> 
> Link: https://www.tronlong.com/productinfo173.html
> Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





