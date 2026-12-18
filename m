Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E28606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cz55yERK;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MUguf6Im
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UCAyYn6Ia22vN+mqwwevqm88xuZs6AkPCNa7YOEAgnE=; b=cz55yERKEvMsS03um6JnupI03/
	xenD6CM9EEEABozh4zizcI5yTXjNlu6FBzApa6QQawyqDXQJM5RfyCxxxPEyB9tkVNoddESxvZTs5
	szKauu7MHmNmer+5rKcJwMdfMxrGz+y4pxtKIqozHsTmj5tUA+4e8pd9BtcE7rAhf4kp4ee4pIsBV
	Co0REaSLy0usErzxxAkopqXdZ7q7SO/U8QRcHoJCEm6wnQ7KOHy/W8sF/vr7G9vIHF0hIkuw+8dD+
	KISKrEfsOS+9VWh9keds4LmljJpYytKihgZwfZPgIr7Ad0U/+1NhFfm2hGg1FrDVER5JYqcZk935J
	Rm3fQZDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWbx-00000002JL6-0kSm;
	Fri, 18 Dec 2026 11:58:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWbu-00000002JK2-35SV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:58:56 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 594171476
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:58:51 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D2E353F632
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595134; bh=7eTtgnUnnvb/VdYzYyR/3epzB1OGgmBaBKXPvLzChnU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MUguf6ImGgbG4+XvsuZZ6813LEkaqFZy7cnqWTnucVMhnQF3CBkOURMSVnnEqSymm
	 5q3cwJQfY+qIX9qP6ZhNEm4NKvKSel4Oy8jnAp9w53jaKydcjrRpOJcUBDZHSPxT4q
	 4ocHNHrN2SnM1pXwm/abvt9syVTFp3wjk8FMy0zo=
Date: Fri, 18 Dec 2026 11:58:34 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUf6gUYQ3f6jLoq@e142607>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035854_867199_CAFF12B9 
X-CRM114-Status: GOOD (  16.83  )
X-Spam-Score: -4.4 (----)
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

On Fri, Dec 18, 2026 at 07:32:45PM +0800, Cunyuan Liu wrote:
> Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> external reset and GPU power domain.
> 
> Keep the node disabled in the SoC file and enable it on Orion O6.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Do you want me to include the patch if I push the rest of the series
via drm-misc-next?


Best regards,
Liviu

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

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯

