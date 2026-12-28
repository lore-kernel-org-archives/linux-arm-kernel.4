Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71412606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aq3Zf5Lk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXENwg8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vBDKyezxd7ab97CJbhwvaJhvntsCp5Dd9kopK5FZ9qc=; b=Aq3Zf5LkHb+UBfrnSCC2qZnPyf
	3o8Jx5PdntcikPXJFTNFVbuBnbIIVcYqnHIBQ+0UYoje9C9aM7gADluQtTT60DaVTMjf/t/kxTPpV
	E8UjKMPWYKq+JTmB7BUynrcl+ErGliRBr4tN2bInn+G5VEyTyG69jltez7g8dERWwo1j9Kn2hbYZO
	OQ60Wy5V8DXTBzyjga9JE39p7v8GOe/1/yKWGazTCB12w78aPA0a72tBYcJbRpW66lIw4z8T9xFF4
	QYuaB0j7a/42wK2zlW5Ayy4er4aI1YdLBApiwqBU4cFJRyXCL0xEY5U+y9hlCsOuJjhhohQFz70Wa
	FGIu/qbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCCB-00000002V3x-2phQ;
	Mon, 28 Dec 2026 14:59:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCC9-00000002V3p-3DHG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:59:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D658160E45;
	Mon, 28 Dec 2026 14:59:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4881F000E7;
	Mon, 28 Dec 2026 14:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469968;
	bh=vBDKyezxd7ab97CJbhwvaJhvntsCp5Dd9kopK5FZ9qc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fXENwg8dNuRsmP0NjAnN1p5iq/Sem6VIQzXyr7+yjyFlSjJXroohsx7OmCmmA3xp9
	 5oL8cocol2JuYDnaJGlQKLJQbn2pt2fKk84a6A8di0tuntizFT42T0x0AFGYCAirh2
	 ce/jI0CYLYcp1uv2rKWENuU3o83itKpu1PzRFmJz5TlOHUgZqjpsvigmwaPVcRVa84
	 KM838hH8hscFTfwO8P2piK7BKUMMtbzlwoCnY39AojF0cXc+qewD71/jHTRtzcorOA
	 h4AbE1VTdnmIJ+ZSwDvn+cX3VZDqMmzVGB2T8yS7GKgUmVFtRumzlW7h9iRMx3sFn8
	 chZSbw03V9C+Q==
Date: Mon, 28 Dec 2026 08:59:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: arm: samsung: Document preferred naming
 convention for compatibles
Message-ID: <179846996619.4182155.3707141271250993235.robh@kernel.org>
References: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 25 Dec 2026 10:06:25 +0100, Krzysztof Kozlowski wrote:
> Samsung changed naming of Exynos chips around 2020 and SoCs released after
> that have marketing name which does not match product ID register in
> ChipID.  A few chipsets were accepted with such marketing name for the
> compatible (e.g. Exynos850 reporting S5E3830), however preference for
> new devices being upstreamed is to use compatible derived from the
> product ID.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---
> 
> We had different opinions and different choices recently. See also
> discussion at:
> https://lore.kernel.org/all/CADrjBPp+fyNoPdix6=Wp4cDCRFq2Mui8NS6WENejcHn+H1M-jA@mail.gmail.com/
> 
> Latest accepted SoC was by product ID name Exynos8855 (marketing:
> Exynos1580), so shall we continue this?
> 
> Currently upstreamed is:
> https://lore.kernel.org/all/179818892435.33409.7695376578219695679.b4-reply@b4/
> ---
>  .../devicetree/bindings/arm/samsung/samsung-boards.yaml    | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


