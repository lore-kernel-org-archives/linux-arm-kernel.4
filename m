Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0078606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WqYMoviu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VE4fplxezRsvjCPuTN/GYl7AJmVj1MwEc18ViRR3HdA=; b=WqYMoviu0U6fjmPS9dgp57cLDM
	BjVMIeRn3rDyc6bWI4b13iA52YzstygSCTHmHlPDy7OSwT/LbkLY48LyMwnOzZsb2zlfGIdwPMjXR
	901uV6rHk/tuq5z7wWqBi1vOCB9Mzg39zKdu27nH3chisTakDklQe8RkXqe5bR7tfLdCugj3UnpY2
	CxeQLbOAsnB+3RdYstoXcVRGCydtgAtSVPt9lhrhz58uf8h/R8Fj1Gk3b7U0shRtrtasSAKgS9EcW
	CzqhXvFn+q6N/GIr7BjtHnpLbI2RgYGjnl6EUxD2gTBUMBoLRk9UjNlIQtWLbpUB+URJAQgnVupWM
	YIx5Q5fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFRF-0000000Biq7-0VP6;
	Wed, 09 Dec 2026 11:02:24 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFR9-0000000Binw-1Xug
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:02:19 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbDq5-000000000KA-35cf;
	Wed, 09 Dec 2026 11:02:09 +0000
Date: Wed, 9 Dec 2026 11:01:56 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable SPI0 NOR flash
Message-ID: <axk1JHtU1-m1AoXf@makrotopia.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
 <20261130031840.3709230-3-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130031840.3709230-3-alastair@d-silva.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_030217_939717_E4958E9F 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 02:18:39PM +1100, Alastair D'Silva wrote:
> +&pio {
> +	vcc-pc-supply = <&reg_bldo1>;
> +};
[...]
> +			reg_bldo1: bldo1 {
> +				regulator-name = "vcc-1v8-io";
[...]
> +		vcc-supply = <&reg_bldo1>;

as far as I can tell port C is not on BLDO1 on this board. The V1.3.2
schematic has BLDO1 (1.8 V) on the PE, PK and MCSI banks, and the
1.8 V rail of ports C and F on CLDO5. The vendor device tree agrees:
it uses BLDO1 for the camera pins (vind0, commented "vcc-pe",
"vcc-pk", "vcc-mcsi") and for PCIe 1.8 V and the I2C buses, and CLDO5
as the 1.8 V signalling supply of the SD card on port F
(vqmmc18sw-supply of sdc0).

Both rails are 1.8 V and always on, so the flash works either way
today, but the pin controller and the flash should name the rail that
actually feeds them:

	&pio {
		vcc-pc-supply = <&reg_cldo5>;
	};

	reg_cldo5: cldo5 {
		regulator-name = "vcc-1v8-pc-pf";
		regulator-min-microvolt = <1800000>;
		regulator-max-microvolt = <1800000>;
		regulator-always-on;
	};

with vcc-supply = <&reg_cldo5> on the flash node. The flash's own VCC
pin I have not traced; if your schematic shows it on another rail,
that one should go there instead.

Once the A733 DMA controller has a node, the SPI0 node can take
dmas = <&dma 23>, <&dma 23> (request line 23 in the vendor DMA map);
that is what our tree carries.

Thanks,
Daniel

