Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4BD606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ba1Twrha;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQSFOZTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=foX4KZH0BKf14O3Tu93w711eK4ulRL6vU6WdLzGbweU=; b=ba1TwrhaH7W7L1lqjxIVE3sKrT
	1JF52mELxR+1qpqJVaqPh6Lsq8dUC2dRpMS+6lclmjAY1sLTrnM5JtDu4Rsv4Ozczm4MpOngCgTvB
	cqUGi5rE6JNjuswyTc2HALxpXV8faFIOtkKT3sANus18WjhAAiRmKpWXygjWTz1AE3C3FiIHL9mtp
	sgdBLbVsbmS4tO8PKtYZuGNS66DvMv3GTF9VLMIcmjWAEWSXRWW3T5bd+nZArHCmX+Jq813W/cC3l
	HMMw9QFPEfr1OtbnBVttsZyUk56R/drFVfY8A6pbGJDQRUFe0jG8zHwlXxtZN+F3F/MA9LqIlBJYz
	QEumtOGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcQJ-00000001rAl-0ypi;
	Sun, 29 Nov 2026 10:46:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcQI-00000001rAW-1tVa;
	Sun, 29 Nov 2026 10:46:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE34B44281;
	Sun, 29 Nov 2026 10:46:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE02C1F000C1;
	Sun, 29 Nov 2026 10:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949181;
	bh=foX4KZH0BKf14O3Tu93w711eK4ulRL6vU6WdLzGbweU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kQSFOZTFmSCels4UKODR7l+5gTK84I0eYk5ZeXcyteFYuPOmPh9gS4hBkYwl0+YdJ
	 zEpRdUN1YEoB6+jo++nB33y3asF1QEUNh/sBkhBGiAh6iaPt2jYAlHMuL+amwGjo3L
	 t8ISHbUJkM4WDYt0vpVix4u6EQtdvZeZN/ZDzJiBLBpZEt0BoZOAJ+5AUQj3ytbP37
	 JavVd/dAT7UZ9B4q8fM+MuYS1ileFfRLkeeKalwTNka0wpSzbpbTLxLy4/U/YA4tFP
	 N7OPtgSe9ksnYQdK5KtGuAbb647PvEroPQVKNtrDRtulM8f/NSiJ1W2UBMdyNOGpn9
	 TydcHm0godWUg==
Date: Sun, 29 Nov 2026 11:46:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: Re: [PATCH v14 01/30] dt-bindings: crypto: amlogic,gxl-crypto:
 correct clk and interrupt lines
Message-ID: <20261129-adventurous-wine-binturong-47dda6@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-2-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127120103.1532882-2-jnieto.alaber@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:00:34PM +0100, Jose Nieto wrote:
> From: Alexey Romanov <romanov.alexey2000@gmail.com>
> 
> GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
> Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
> engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
> field from schema: name "blkmv" is invalid and "clk81" is confusing
> and sounds like something global.
> 
> Also, GXL crypto IP isn't connected to the second interrupt line.
> This binding is useless, there are no users of this line.
> We must remove it from dt-bindings.
> 
> Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
> Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


Incomplete DCO.

Best regards,
Krzysztof


