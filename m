Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F41606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uy36wXWP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=; b=uy36wXWPwW5mgdNa+eTnfjU85c
	pUEF8Pxijq7LNVu+zdjIiCgBO4Hm6vuMlQ6wqhylNjuLD3ccvA+vZAPbc8mG69dnYmDEBgh7De7oG
	FvCZQzl82wobhGn2w7zWR4WLHB8Ok9mr1w3ipYFAGRmOnpmmNCdBdslVhbgaKqYnrPwM2xb1o0sC/
	bwdJFRX+3WgKjJUS9rsTK/lPqqfvlLdHm/ZNQNqpN0Fyp++91T0aRXAqrkNum+n9xZd//zS+C+N4l
	5QZRwTM1jOjMybYXDVo4FWsQZLJCIuI9rK6NlSw2/PocihgZc/pyO2uy88jN47sPmOY+Ki+JPz9YB
	6lSqZdpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCXp-0000000H53l-3s8i;
	Thu, 17 Dec 2026 14:33:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCXo-0000000H53Z-3yMq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:33:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA9A9613AB;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568FD1F00936;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517999;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AZE7jb9mE6jVGUg+MhxA3hf4Bkqj5+RbXb1T51jeggAfFiufTPIIdKCTSYxyOPN5F
	 FysSPfKjShwIODpO3JBiGJwFvIe1nL3k/97P7l3kdf3P4mB+NIO8TUaBQdKGHG0lM8
	 B0xVGA9HGsUQ69PDASPP/4JY24d65MG3R5Aj0hcSOlbAz4v60QD1kfkgduClFS+HOS
	 KwXcRte8DFN27LNaPpd81YfqRuE316MLZiSo8HiBOJ2+OHX9Q/gT+h8NIWrkVhKuk5
	 6GdBpbLDZUi/iGGbd/QQWxuBkFrG4EEcHb3ogFl0TUX747ozvYDUPdr5SGwihtwdvd
	 gFu7/AnbPoKXw==
Date: Thu, 17 Dec 2026 08:33:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, joel@jms.id.au,
	ryan_chen@aspeedtech.com, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, andrew@codeconstruct.com.au,
	srini@kernel.org, linux-aspeed@lists.ozlabs.org,
	billy_tsai@aspeedtech.com, ndesaulniers@google.com,
	morbo@google.com, nathan@kernel.org, krzk+dt@kernel.org,
	justinstitt@google.com, llvm@lists.linux.dev,
	devicetree@vger.kernel.org, neal_liu@aspeedtech.com
Subject: Re: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179751799741.72688.8402936282395252045.robh@kernel.org>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
 <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 07:52:26 +0530, Prasanth Kumar Padarthi wrote:
> The AST2600 secure boot controller also provides access to its OTP data
> region. Reference the NVMEM provider schema and use unevaluatedProperties
> so common NVMEM properties are accepted while unknown properties remain
> rejected. Cell offsets address OTP data rather than controller registers.
> 
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Validation: dt-doc-validate and the selected dt_binding_check target passed.
> The binding target used dtschema 2026.4 with a local diagnostic lookup fix
> for trailing # in schema IDs. No validation rules were disabled. Two
> unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
> The valid example passed, and an unknown-property negative control failed
> as expected.
> 
>  .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


