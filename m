Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE4606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AEpF8B3f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSjCGw+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+HumwplEC4doaW6MbdxMO9A3RX/wbQsdflperNf3Jk8=; b=AEpF8B3fp2tKaE7PIRtlAEg/NG
	XAscibY4TfoeY8BuHswBhIeSIxpB6bVKr9Ds5X+Xw+yPYLPz3eJJv5KFiaQnYigpHhUdL0CKsszi8
	Es8s2D4pt12oCVADl3JVnKRhIZGpssbQDO+xTQpTO1mS7XtZcl++5bMYmu5DKdLCtel/i3mrfNllQ
	qTwVwVVMfS9TlTaTQ4k0FaG9hR75LpZXC4fdYDFX6iFOEDkrab346WKicSCveKt4bl3vaUkeeIq6X
	LTLvM2eGs9oZfPKIHvktbrqWL3+ZBBCag4VBCrUYgRi6rueo6x8gGoNsHyj/a1EMFBong5kEEVCUX
	Te7ypf6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFS-0000000D7OZ-1gvY;
	Wed, 23 Dec 2026 12:15:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFJ-0000000D7LD-1gOE;
	Wed, 23 Dec 2026 12:15:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1A9861F1D;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CDD1F000E4;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=+HumwplEC4doaW6MbdxMO9A3RX/wbQsdflperNf3Jk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HSjCGw+U2OAKn+C/EJ4c2PiY2JPTHaLBmMKWSntSq6epWBdUFkSd6FUXa0kgk2VL2
	 TaYrlEMZx7UFYuUuSdgMfR7f1qg+Ojd8KSZQKeVb/dx7FWN/aoEH2zAAkyhDAW39Dx
	 JPSDYeqUT7nFYpalGZgTkTlEbJmvUQr4+umj7714IUtNK+fVPzvQflzD64CFBizA+z
	 lZkOoeaAE9KgK3lQ+HHxwNgkSugthqooFc0h28UyWBbdV7BKq6xv2KBFnhJO/OmKd6
	 J/NuFxu+1nXFVfMbma+u+wLaKl+f9fAlt7ALfzzyGwvK11XOjmLhjQR17PzVSDix4/
	 8OeZrMSIj0gUA==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Changjie <liuchangjie1228@gmail.com>
Cc: linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Tronlong
Message-ID: <20261223-blazing-fascinating-cockatrice-b0d563@quoll>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
 <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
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


On Tue, 22 Dec 2026 23:54:27 +0800, Liu Changjie wrote:
> Add a prefix for Guangzhou Tronlong Electronic Technology Co., Ltd.,
> a manufacturer of embedded modules and evaluation boards.
> 
> Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





