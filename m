Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02485606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gR8Nkcz3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH6aALL8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZV9yRXuFJfarDPtS2fwYiyqYP47fb2dRaaKkBGndatY=; b=gR8Nkcz3MorLwOd07f2T+fnB8H
	rjWCL+RzAcID8a/FYczvo4KsZtpSzjpVfSgh9TkZyrBnmELn1LRcO7xISDOB/l6tYqHh/2N7K1+aY
	a1YhNhPaqCIVlTmWcplNpRHOg8cgjnk+J09Qv/03DX65vjhBRWKZ4xVvkMld5bz1vP/3KQyWGGMyZ
	RqPHWxOQv+kOFUt8b/j4PFHlLcMOgp+++7ko9qZVvqTf0BFifq9rTb+SvHfcNPmc07U9RFZA5veKb
	M3dmKN2slOqiz9vPNZvPFs09w4hX396iWsg6UufVWb0RSkN74LUdO/tO2E9zVWi6SrJOnEGbBWO3k
	QDTezfpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggb0-0000000Ex6g-0CBp;
	Thu, 24 Dec 2026 11:02:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggay-0000000Ex6W-0sTq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:02:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D4D4612B1;
	Thu, 24 Dec 2026 11:02:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0971F000DA;
	Thu, 24 Dec 2026 11:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110171;
	bh=ZV9yRXuFJfarDPtS2fwYiyqYP47fb2dRaaKkBGndatY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AH6aALL83c4BfLYtC+f3DxUZ7rPilF+HODYU7ZV2zT03PFEOFPYvBqPrIH32AI0jY
	 Sipi7K12Nx2whp1WN4DjbujIijiDpzyfVZXaSknx9xzznyjcfJlVcVnZ7LBJbwY4Wh
	 C7bD+eADXcomefp0Hf/rYuFbG3suExILKj3pjszhOTUMV9agXRllIgnTaQHXcDC6tq
	 Rg0wO1dLZAkkAFLH9QRBwYqkY+0lZNLBwQI9msDfaKmXlq53RCoPcHM0CulUeLhfxe
	 HuIIHujwJPp33exOhZMlKmpYqBJZylfLhAFLG/mhyN10TkyYMteS4Nzre3Z5CJ+3Vq
	 twPaw46zcP/KA==
Date: Thu, 24 Dec 2026 12:02:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
	linux-bsp@toradex.com, imx@lists.linux.dev, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Frank Li <Frank.Li@nxp.com>, linux-gpio@vger.kernel.org, 
	Sascha Hauer <s.hauer@pengutronix.de>, Linus Walleij <linusw@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v1 1/3] dt-bindings: pinctrl: imx8qxp: add ENET and
 GPIORHB COMP_CTL pad macros
Message-ID: <20261224-spectral-wakeful-guan-fcaa1f@quoll>
References: <20261223104142.130916-1-francesco@dolcini.it>
 <20261223104142.130916-2-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223104142.130916-2-francesco@dolcini.it>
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


On Wed, 23 Dec 2026 11:41:37 +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add _PAD macros for the ENETB0, ENETB1 and GPIORHB compensation control
> pads, as pads-imx8qm.h does for its ENET ones, so that a devicetree can
> configure them by name in fsl,pins.
> 
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> ---
>  include/dt-bindings/pinctrl/pads-imx8qxp.h | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





