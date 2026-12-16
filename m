Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E10606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N+NP9+Kb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzuG+rrI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LoE3ZgTV09LPtJkhwErE8wA9QsrDy9WPUHl+9EX7FCg=; b=N+NP9+Kbujb3p3
	a19+V+8/zW3uVSpUrq5R2jSCFsCLgTxGBImFibgDs8U7E3D1Zt7qWXc7cZQU817+Ka+TDN+8SY5ck
	MBcOup+JGf/c2ziLOMwf/4OUenHYJ38FnNaxnhCslCRcom5NATffyYaQCnlCIG96euLj35Qg9gwSs
	SDw5aMLLQbNJfEawNGJaKx7WnMuXAo0W1RJhK2w06PVEIeNZBiDyw6n1TNWfExHtDTlfYu1cUYcqp
	fbjUzw4gs7Cu0m+kwKlFwNhHV8l6PL8KBcjj74UyjZYh07lOppkGyRr5IWfp7AUP5scpxD24VrgOs
	ByvM8q0Q5xjB+oM+8HPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtYz-0000000EjAC-2NCZ;
	Wed, 16 Dec 2026 18:17:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtYy-0000000Ej9W-1eA3;
	Wed, 16 Dec 2026 18:17:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2ACE440CD;
	Wed, 16 Dec 2026 18:17:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E095E1F00936;
	Wed, 16 Dec 2026 18:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445035;
	bh=LoE3ZgTV09LPtJkhwErE8wA9QsrDy9WPUHl+9EX7FCg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fzuG+rrIHRCBnEe2te3qdNtb+prdsV3oIsIuQuIs+V2Vr+gi8QXFKZti9ICmvWlvx
	 mxrufWkl19bCueZr48+fraAVkyluDxET0iBFhn93ilcjh3WF944NdUb3ubQvuvk1nV
	 01TmaaflTDiwWgwXcbpIogzox7/0n93+uZ5VvENeTCKIgR1uzQz1iKf4ziWIKHMKZi
	 Atal3+X1pMVoC7yqaq1k2QaHMfQMIKoDCN8I3cROXYYUOmL1B0hy78SudxJ63MsKnD
	 vHJMMdLWR+rpD9duiM2zCqnhmW3CrYv6XeiG/8oikjqTzajxWhAjHzLPyQgWCRpLZa
	 jxOo2VK0j68Rg==
Date: Wed, 16 Dec 2026 10:17:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: xianwei.zhao@amlogic.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Igor Velkov <iav@iav.lv>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 1/4] dt-bindings: net: amlogic,g12a-mdio-mux: add the
 T7 compatible
Message-ID: <20261216101714.4264352f@kernel.org>
In-Reply-To: <20261128071610.27855-2-tanure@linux.com>
References: <20261128071610.27855-1-tanure@linux.com>
	<20261128071610.27855-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 07:16:07 +0000 Lucas Tanure wrote:
> The Amlogic T7 has the same MDIO multiplexer as the G12A. Document it
> with a compatible of its own and the G12A one as fallback.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../devicetree/bindings/net/amlogic,g12a-mdio-mux.yaml      | 6 +++++-

Applied to net-next, sorry about the delay.

