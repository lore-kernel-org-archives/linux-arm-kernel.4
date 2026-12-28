Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B717D606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v2CgVoTm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuGAaDRo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JUBrO+3geZo+zkCUw2gNYBVVjU5Od+EF4+bI2y/DDHg=; b=v2CgVoTm5KGBcas6g9qLgyKluK
	1qdxJrOmOrYCgNyXm3PQCU/qyiwg7xhOTejoABW766kkUyRhiF+Oa/R+pBLs+nD4iyy9a20mU3Prm
	tHPBqhi3AbRytlIphVcHMql1ZqOVZZMs3JixpxyYbYKK1l3BF0WwojpMyJv5D1rdUv7wpl0hVXSQi
	1zAJuF5VXHe4ntepVJke5R3vVNg98kOBlXW0GUbbjW5dNlD0yriQ8JCW/OHyiWX2JWnj+zI42G0Rf
	bFMNSvnvRHlwAc1gzwT1f4Nm948boebnrR1th3JV0CHQkbvqU2SEdP4/E/k9Tj4FDre+xaTa3X4Pr
	XA1093PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Hw-00000001mHg-3OVw;
	Mon, 28 Dec 2026 07:37:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5Hv-00000001mHa-0NZi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:36:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C28B60AA2;
	Mon, 28 Dec 2026 07:36:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38AE1F000DA;
	Mon, 28 Dec 2026 07:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443418;
	bh=JUBrO+3geZo+zkCUw2gNYBVVjU5Od+EF4+bI2y/DDHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VuGAaDRo8XBPkh3quC/2x1Aip0EAdrwmUwrdAumyKmsXYFx7VemQMOwQOar6uG18A
	 NBn+/Cp5/uPO2QeDmHhZWwGS7hQFM3teD7wGMEj/O7mX4GInBTN2w6mBACQIUtRmF6
	 HwQ8fGvpGKt6aLfeBuk8S2stWhJR9pRVRKa+lZXrVCPsriZMNCeDjHjNjnfvpH7dYQ
	 OmNU8crPoTY+r0AS479QuOLal9JZlPvAc5UIDYYIejqZmgwpIeXEHIkVVxsmj8mvKZ
	 gu3Yp04zisWmaprtHAT4YxB3ZNcgS1bbmqVhepbqLmUTYtixmF3lVGECR3CLna502s
	 qb2r0esIrd48Q==
Date: Mon, 28 Dec 2026 08:36:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
Message-ID: <20261228-deft-neon-cuscus-84ef8c@quoll>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> without reading a version register) retains both the LPASS TOP
> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> 
> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.

I do not see how you kept sfr0_ctrl untouched. Or what is this even
about. Your new device does not have sfr0_ctrl, so are you speaking
about existing device? But how could you even touch existing binding?

Sorry, this does not go to the right direction and LLM gives you all the
time wrong hints.

> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> 3320-3332 declares the enum entry without a gate). For Exynos7420,

Drivers are irrelevant. You describe here hardware.

> describe the sramc clock and the reset-only dmac clock (briefly
> enabled around the DMA software reset pulse so ADMA can clock-gate
> independently afterward) and provide a full example with power-domains
> and child nodes. The example uses literal clock IDs corresponding to
> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> validates standalone.

I understand nothing from entire commit msg.

Best regards,
Krzysztof


