Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00979606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wvIcgRL0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUccpEO5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TCgigwUaENSB4EF3IfxvEdXjuDAHuyf3G9frmqj586E=; b=wvIcgRL0HqhzOem+RdkklSrWO6
	ZPmy3zinS/unRVTy4yR4l1WNKdggM7Ps3rSK7B5mgP8oZErLZ71oag4sePM+9FdH1WccsV7di7W0K
	EoRmmvKsvpOrJB0mUaANbIyxCcnyJNh4RmDSCs+vgEQKnAEl+Oeo7FBnmOuTD2O8qiBFdhb8k1cYe
	qmiFlVGKf84eFpsX/yc/rZBVEBcswQsF9fVOZEoIFwxtZARphZMQNMre+HU4/xNa40m5YDwnFwSC/
	2LpLGcHE8v2pofIlVQhTmzu8NCqBu9q/I6dG7nHHfn6rTf8QVuBsEq6VZ2VurQCLk6NPaaACy2gcO
	0+PEWpaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZMC-0000000E7WB-1ofo;
	Thu, 10 Dec 2026 08:18:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZMB-0000000E7VX-1FD4;
	Thu, 10 Dec 2026 08:18:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60972621E4;
	Thu, 10 Dec 2026 08:18:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EAFE1F00A04;
	Thu, 10 Dec 2026 08:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890706;
	bh=TCgigwUaENSB4EF3IfxvEdXjuDAHuyf3G9frmqj586E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SUccpEO5wQhWq8hkiK3IvadoQ+nj0nLOwCZbqABSVrYicn29fqUqWZQbYcNPacP/f
	 APIbQqnxm3mpJT3f9jXE3b7QC8u75oPEH/Gwf6OkGBFlu1cgGYQjFF/CYUV8g3nhJB
	 tsRZcwxI0GcZV30mfJEppPSlRdtxBvzxpB26r70Z+oeu9upReKTU51qxuggZ1JD7eu
	 JBoFNtWl1H73pGBZqYvFXbHCfkeObtbB39aTSkZpu1aoAjmZ7RnR3MuqehL8FIJImc
	 HNCu6EE6BFiAZkAqIVOAyx4ED6sk7enw6k+JQhFfE9FLxkhL+4DzXjvsXndTBFDeUn
	 SyX7YX47/4X1w==
Date: Thu, 10 Dec 2026 09:18:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Alastair D'Silva <alastair@d-silva.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0
 PHY
Message-ID: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:40:23AM -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 USB 2.0 PHY uses the same configuration as the D1,
> so add its compatible with the D1 fallback. The A733-specific
> compatible lets the driver clear SIDDQ before releasing the PHY reset,
> without changing the PHY configuration.
> 
> The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
> block. With the OTG bus gate off they read as zero and writes are
> dropped. Add that gate as a third, "bus" clock, required on the A733.
> The other SoCs keep their two clocks.

So are they compatible or not? Does the device work correctly, when
bound by d1 fallback compatible?


Best regards,
Krzysztof


