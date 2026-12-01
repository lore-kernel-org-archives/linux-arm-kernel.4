Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D22D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 06:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1p/zmhf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBoSULSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fTQFprBArgEL8YVZJjrtj2gMfbtYoR6a5atkXT0+ttA=; b=y1p/zmhfxjSiSEfBfcCw62oTlN
	xE2i/83yvo+Am2N+kSEUuBdwkjITJwTVZn1QIiLSuyzLniIwPhdDoaO7BeNeyi+Fvh8u+8l9l262J
	7y/uk2S1sWq1Kd6vlH4QxiySPTOX47fJb0KnETRSoelxY8a1uVeUHQ6WfPwEPL3izTzv3W96Kt7dk
	jL6utozJAUBb52x29FFGbQ7sbftAz05/z1o81EppNqaphZkkro1N+jwi6nDMPTlwg56tJjj67V/dw
	HJO1anu+NtRvmNvnWRjRRTP7+dkKVMNVN3a+5n+dxy49mXk7PqjydovrHk05dK39Xm3Gnx+yaNL7A
	L4ZSB2YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwq-00000006lgC-1Yrd;
	Tue, 01 Dec 2026 06:02:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwo-00000006lfK-1rDF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 06:02:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C717962340;
	Tue,  1 Dec 2026 06:02:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5491F00897;
	Tue,  1 Dec 2026 06:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104957;
	bh=fTQFprBArgEL8YVZJjrtj2gMfbtYoR6a5atkXT0+ttA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IBoSULSnhTAPICMfviGX9lkXjbU1zwpCAo3lygx0F+pMvfza7TR/gYL/So1JtvTw1
	 Jh+egs03OO9MkeFTIPw62btcJDpdCttq/uQvuGT1HJBkm4mn7ZPSHi/TgNORyNpzAs
	 ShEPk7Wfo+O+Re21urEyV92SsmnolTNVGq27yoPSKu3LwaDXW1ajFQsmEnkhBH/kRf
	 sLVBHr4vUnhGfFdgDh0kBHge/4Bt+UlqJnMP/AStDNsGlkyV120/cfpP4PXjWSXeCQ
	 rDru1NJmpK70eqOjxns/jP9dyKSnKiPWnoKPYkRq5yZhudL6og1Z/wMZkVxG3GKHN9
	 FhBV4KYQpWXeA==
Date: Tue, 1 Dec 2026 07:02:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: arm: stm32: Add clock inputs to
 STM32MP2 SYSCFG
Message-ID: <20261201-great-chubby-baboon-8cdc9d@quoll>
References: <20261124-ups_mp25_clk_syscfg-v4-0-894d95dffec4@foss.st.com>
 <20261124-ups_mp25_clk_syscfg-v4-1-894d95dffec4@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124-ups_mp25_clk_syscfg-v4-1-894d95dffec4@foss.st.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 02:41:07PM +0100, Gabriel Fernandez wrote:
> The SYSCFG of the STM32MP23x and STM32MP25x SoCs is the provider of the
> LTDC pixel clock, which it selects in its DISPLAYCLKCR register among
> the LTDC kernel clock, the LVDS PHY pixel clock and the DSI PHY byte
> lane clock.
> 
> This clock is only used on STM32MP235 and STM32MP255, which have the
> LVDS and the DSI: the LTDC of STM32MP231/233 and STM32MP251/253 takes
> the LTDC kernel clock directly. As the SYSCFG compatibles are shared by
> all the SoCs of a family, add the "st,stm32mp235-syscfg" and
> "st,stm32mp255-syscfg" compatibles, with the family ones as fallback, as
> done for the LVDS of these SoCs.
> 
> Describe the three inputs of the mux with the clocks and clock-names
> properties, required with these compatibles only. The existing
> devicetrees thus remain valid.
> 
> The LTDC kernel clock comes first: the SYSCFG node being a syscon, the
> syscon core takes its first clock as the clock of the SYSCFG registers,
> and the RCC always provides this one, while the LVDS may be disabled,
> which would defer all the SYSCFG users.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 40 +++++++++++++++++++++-
>  1 file changed, 39 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


