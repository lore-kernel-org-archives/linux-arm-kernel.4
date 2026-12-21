Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F3E606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pVnOwA4s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iddHg5UK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=; b=pVnOwA4sVhEoXpF5WLij77NKFD
	iLK/qeNRhgjOH/qYwM293uThPYMI4kB1U5QZaEDSde45Nzqmxk7ycabrI8dHl/598foyYA6K1ueuR
	5uY/o0TGP1SpCKsss03Wx8DE3wDbWTI3WqqYlFOTFmmvvEDLgy4h6foyffEqVmXoSLDfY0eAyUeTA
	5daWYkORaUlmU2lyNfPrcNw8N2ojXXtKodCbg6zSvwCQa8MiCmY21NImqUFr1cw1RuR6UC8BdOaVY
	Pv/wHInH2bqTXHisGxs6WRvXlujxSxXgTcf3nV+Mamq8SFYmuCVzMU/AeTeX/zWGIyDQaAZwJ8785
	qnl17SgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb9t-00000007nmX-0oo7;
	Mon, 21 Dec 2026 11:02:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb9r-00000007nmJ-24Il
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:02:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 042FC42EB3;
	Mon, 21 Dec 2026 11:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F13B1F000DA;
	Mon, 21 Dec 2026 11:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850942;
	bh=OJGPs82jsr+17dQHA9Vw4sbkfqB2itzT3nm89c5Z+pc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iddHg5UK7CYVERgJP6DdH7KbYusS+KRl0rVSuv4qdd3+B6tIsmasnb0IEyMBb8A1A
	 xUPjp8wyvIqW2Ul/Ct+2vweU/Mmdz1ZoAzyvgxZVlx3YFGPbYRXlMAcA5lLhvWZKg8
	 YLHHkueBts26AZLu+8Zxnuk2CDW1pUF9jmtZjy4/Pe+HYqnX+Eckikoyc2+5QwCdNs
	 NvEbyXc9oactsG6APnK2L2FVIeWWGEN+ZtCkzGQGAxQKmBckTt+takQB+9x0lnJC1S
	 ohx/EYlgbDuscuYowy50SF/aD3i8BOZc1268TS8NCl+bT/3TVFAiDcYfl3EPFmnvXS
	 BdIe9vj0XRYuQ==
Date: Mon, 21 Dec 2026 12:02:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	linux-aspeed@lists.ozlabs.org, Joel Stanley <joel@jms.id.au>
Subject: Re: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Message-ID: <20261221-celestial-juicy-serval-ee1eb9@quoll>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 18:28:20 +0800, Peter Yin wrote:
> Add compatible string for Facebook Baliisland BMC based on AST2600.
> 
> Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





