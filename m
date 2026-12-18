Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE017606A696
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rWoumjzy;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=H4hTOSSZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RCHYEN8LcRBzeMkDMXqDAP3ZeNUeRkuWfOc2KZvtDSY=; b=rWoumjzyxlA08S5K1Fep4RU2iZ
	88mdN4HGM67urfjs9nrk0xRHWYIW8JAmza1dYtwCJvQ4Bm2G+cWLiGyQ6lVvpFn/Qmaiu+RI0fal7
	iOZK93WUGlkdM+IILjm8jWH3KuBCmtw2L901U2Y7IXUaU3smCaZN1f4N0Is3U4pIyZ10mk8rv7l0p
	K1EtKDeWB/5yD6s2fc+gvAi1gRXivCXhKerWfw9kHe7YKwb4hLJabvsJANBGl4G7yxPQ51sJmgNwI
	fhMidU4wNGcFkRH3XyhnvPFr0nL9voGot70euoq+REDMcTAgmK1CUkEVFGg51u4oL/8TPp5aRLXLL
	5jhmSCbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXJM-00000002RX3-3Rzj;
	Fri, 18 Dec 2026 12:43:48 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXJB-00000002RVS-31wm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:43:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797597913;
	bh=RCHYEN8LcRBzeMkDMXqDAP3ZeNUeRkuWfOc2KZvtDSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H4hTOSSZYw1qhuATtlHBkAQe3Sr+A7SZGex/1lrH20XL7EPQVgqc3/Jr20tn4pVBE
	 NPSlR8i1Sw9GC5HMPfDOVz/pEJs5edtYyq32xUE8i3jk+vEpDIRKuX9F8WeZOqzkUb
	 oqo9fuI3uPp0HFSC3qFOxa61u3qEXOVJFx/3Ga+rZBTHMKOELFwQD4gttgwKWSrDRX
	 Mz0hDwyrMKsneY/Mo1dVcN8JGCzxtMnHNDOwNiwCPWPMjtRg/cuy5pa6A2smFYkmYa
	 PHQllV0+YCYHSubYMoN3dj+TuVm/Xvyqp05t5qtzmNevU5r0GsmF+csk48SPEW9+6B
	 kHdQ57+1SDSTQ==
Date: Fri, 18 Dec 2026 20:42:55 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org, akash.goel@arm.com,
	karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUqT35vCO0mxnt2@gary-System-Product-Name>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_044339_111177_0CE7B0C0 
X-CRM114-Status: GOOD (  12.35  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 19:32, Cunyuan Liu wrote:

> Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> external reset and GPU power domain.
> 
> Keep the node disabled in the SoC file and enable it on Orion O6.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Gary Yang <gary.yang@cixtech.com>

> ---
>  arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
>  arch/arm64/boot/dts/cix/sky1.dtsi         | 16 ++++++++++++++++
>  2 files changed, 20 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> index e39c87774c12..853c9c6f202c 100644
> --- a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> +++ b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
> @@ -52,6 +52,10 @@ &fch_gpio3 {
>  	status = "okay";
>  };
>  
> +&gpu {
> +	status = "okay";
> +};
> +
>  &iomuxc {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_hog>;
> diff --git a/arch/arm64/boot/dts/cix/sky1.dtsi b/arch/arm64/boot/dts/cix/sky1.dtsi
> index 0a820f45feb9..d5d347964ad7 100644
> --- a/arch/arm64/boot/dts/cix/sky1.dtsi
> +++ b/arch/arm64/boot/dts/cix/sky1.dtsi
> @@ -762,6 +762,22 @@ ppi_partition1: interrupt-partition-1 {
>  			};
>  		};
>  
> +		gpu: gpu@15010000 {
> +			compatible = "cix,sky1-mali", "arm,mali-valhall-csf";
> +			reg = <0x0 0x15010000 0x0 0x480000>;
> +			interrupts = <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
> +			interrupt-names = "job", "mmu", "gpu";
> +			clocks = <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
> +				 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
> +			clock-names = "core", "stacks";
> +			resets = <&s5_syscon SKY1_GPU_RESET_N>;
> +			power-domains = <&smc_devpd SKY1_PD_GPU>;
> +
> +			status = "disabled";
> +		};
> +
>  		s5_syscon: syscon@16000000 {
>  			compatible = "cix,sky1-s5-system-control", "syscon";
>  			reg = <0x0 0x16000000 0x0 0x1000>;
> -- 
> 2.53.0
> 

