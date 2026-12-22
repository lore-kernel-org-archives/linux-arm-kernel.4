Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA98606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGDMe1eT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfvoAxpD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=; b=rGDMe1eTXUGxkY62L+H4mnhAI7
	yq7Hp1F5sBH3vP0OhoYB9B/Z+22E+CHZZOfZjnCLzJDXuylCFBMMuR0hTLar+R6NDN6hYEwP12XsZ
	Lm+biDrduNw7fuPSP/U6UW4r3IihvvHzu6BLLwg0WCSU2L21LEfCNKfDfNIz+ED37KHau8YFsfBGl
	9Add+t2qp9aOTfmtJLq+qUzIIOKSq3G3t5VZZE2ulWmFYAvXCXqbn8BZy9HeH5Lr9XKjmio6wbHv7
	SjoS7CTZ8VgCPGJvIu/t0PLjCiftYD3m5ZboOWv3jq1arbnJqNHkIUlokI6rpyd4KyaO/zwVACSkV
	CpKhwn2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx5S-0000000AOhk-1BrL;
	Tue, 22 Dec 2026 10:27:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx5R-0000000AOhT-0S8Y
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:27:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5711943C74;
	Tue, 22 Dec 2026 10:27:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DCB1F000D9;
	Tue, 22 Dec 2026 10:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935236;
	bh=6poFszGMHiF1nMGHaw0x875Trb98sRZqCPYMef4CTyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GfvoAxpDqxmdw90LrF9GUuJ3+/od8M/cXhHwRR8vAmKZZQhe6iBlLQe7PwTHUyUdz
	 2SWIVG26Rr+8xrRyaMyYb5KQn/7x8S6Vyq7d6XJwhBc5kiU77RJ0GE10ZOr/zBr5se
	 LHbEr81RTQt92f55NO3mTBDH4jwAH/arnNZYnaxQiPEycELvmzWkU/A3laNI7i2Ml/
	 AXx6jAC9xlIc9FHBanz/CF0smpQtvNrIPirhCtlf/IwvzscyOF/tWVdk1GJt3VADSH
	 czw8haR8dULtDGzctrBM2dBPfcpNBMkkI0aPBoE3+6JmWH3f9FMPMe2IFyQk76OkYZ
	 ocpgRnBF/xpWA==
Date: Tue, 22 Dec 2026 11:27:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Message-ID: <20261222-antique-wolverine-of-abundance-e7ea67@quoll>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
 <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:58:17AM +0530, Prasanth Kumar Padarthi wrote:
> +properties:
> +  compatible:
> +    const: aspeed,ast2600-swvic
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 15

You can drop minItems

> +    maxItems: 15

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


