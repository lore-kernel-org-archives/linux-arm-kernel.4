Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11481606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3HDS14tX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWqGvAkd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yfxlMNsiMvdXv4gb4UpR5IDojILl/gETDuRSHavf78o=; b=3HDS14tX4DuqMQU6mQuWfVbR4C
	AmSrWlPZuVcZJzoABRZlRBIxHDri2/w3hB4K43xZyHUxsLDYU9aT8gynYF7sepnDv2K3dBmxONTsE
	McB/axAJQXYuZ/96heMfkAW69M3VmiQv/KoehnaeybJiN/GznyL+/xyd63dQUcNqmUnuTihGwcY9j
	/dCIBBMjoBI0vDrqTNzGfu1VCeYcLeDB/LbIii8vJ/YIngAmMmA04Z8ZDhPOA+aS5YDSuRPqDEFF/
	KGH3xEtJbQHcexuEf6WYi0U5NvQxjxrXTNzigdUvP1K/M1O9zoOhnAERJY+F+8VAltKae07zcexo/
	G2CExvFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Lo-000000076tk-0VSI;
	Mon, 14 Dec 2026 10:32:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Ln-000000076tP-1Hro;
	Mon, 14 Dec 2026 10:32:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6834E60D31;
	Mon, 14 Dec 2026 10:32:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF521F00936;
	Mon, 14 Dec 2026 10:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244330;
	bh=yfxlMNsiMvdXv4gb4UpR5IDojILl/gETDuRSHavf78o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MWqGvAkd+hKImVqMYIW03nQcVa7+m4uli9zSl7ByGRtC3/NaICtd5Uj9xc2dz5POj
	 BkqFnxb4nEhdmI3jOsGJMtVzJv7OG0mNWkcBslJOLuQl9tj1UjHNp2uH//0JlzwFxz
	 hkAlJs+8zrLmScttxZoYrnmaUG1SayGwWct7dxWTCk3uZp95slI9JrkFvTGJ+4EXE+
	 gRnMAaqNVCvRQHi5K/X/fn8EiXRRUEFdJOP/ySVx6jWN7f+Cph3M65aoJYkU66ekBT
	 8pzQ8xKUgSXCp7r8abrUoZ9KKXB0fHGNPXjmwdeJUYJMoznELg/UT3yX+kL8pM5gVN
	 mixNyaR4Wvzsw==
Date: Mon, 14 Dec 2026 11:32:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Alastair D'Silva <alastair@d-silva.org>, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0
 PHY
Message-ID: <20261214-vivacious-glaring-ladybug-6877c2@quoll>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
 <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:25:55AM -0300, Vinicius Pedrosa wrote:
> The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
> PHY, but intermittent USB1 enumeration failures were observed on a
> Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
> the OTG bus gate to be enabled for PHY0 register accesses.
> 
> Use an A733-specific compatible without a D1 fallback.
> 
> The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
> block. With the OTG bus gate off they read as zero and writes are
> dropped. Add that gate as a third, "bus" clock, required on the A733.
> The other SoCs keep their two clocks.
> 
> Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> ---
>  .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


