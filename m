Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E956606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T/PeXxzc;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gJsSxcyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=74/PAUMFHIIVMZGYPIYSB8Qx/ZnDNik1iJRq63REK/w=; b=T/PeXxzc38tkam
	pJ1dZjFL7dN14/24cjYnLHUsh+1pUt6Jl6Y42XsLTBANveEfWJsxmNv0KRtXcQraVabJYXERe9N7x
	BXuWYD7YWO1af0XuJkH9FsbElQNi8HD1OSC6yLl5+z8K1GQhTvyhFiJ886zMVSRJheCVeA+fwIs+Z
	sKEOjxwA89Rbaja33wYJ+HcNnhjV/a+SbiXO+WM55Ft5eFD68eb/EV6B92IrORcBT+BvhFs9xjBoo
	SQcdHUr9xsAdTpOxE1tvXhqpvaljmCslQA+EdPInquyaUBCPC5x2NjxZxBXG3eCoPJuFk5YucmpvL
	2sie2VIWKP/S1IVbbjUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnPS-00000002KgE-0WlJ;
	Sat, 05 Dec 2026 10:54:30 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnPO-00000002Kfu-3yLJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:54:29 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB58F2F;
	Sat,  5 Dec 2026 02:54:22 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D62FD3F632;
	Sat,  5 Dec 2026 02:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796468065; bh=HyI8UdhoCGHjSAI3OKKNxH9xybA9ZwkeGyPuOfbiWXY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=gJsSxcyh/cF96n16NxvmYxZQDhIGnRMSwzrrcw/Uos51R2nPii9cck2dLpVDvANAo
	 BOtR7Di6xprtiNzAINQGEApOU7fayfvW3j2oq+YGVyIzpRkmVtOdI59Gne4HDOLKX0
	 ndfj32of2XA/ehK+s7jk+JDzmmBow8E4jQSSrk+E=
Date: Sat, 5 Dec 2026 11:54:06 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Cristian
 Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?T25kxZllag==?= Jirman
 <megi@xff.cz>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply
 to all CPU cores
Message-ID: <20261205115406.57dfeddd@ryzen.lan>
In-Reply-To: <20261204171319.745792-7-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
	<20261204171319.745792-7-wens@kernel.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_025428_252711_AEF273D4 
X-CRM114-Status: GOOD (  16.52  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 01:12:56 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

Hi,

> All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
> supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
> sun50i-h6-orangepi.dtsi so every core describes its power supply.
> 
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.
> 
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Btw: what was the story with just describing CPU0? I guess the kernel
figured that there is only one voltage and power domain for all cores,
but were we just lazy when just specifying the regulator for core0? Or
was there more to it?

Cheers,
Andre


> ---
>  .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index fbf881ccaadc..f77a6c496a75 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -74,6 +74,18 @@ &cpu0 {
>  	cpu-supply = <&reg_dcdca>;
>  };
>  
> +&cpu1 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
> +&cpu2 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
> +&cpu3 {
> +	cpu-supply = <&reg_dcdca>;
> +};
> +
>  &de {
>  	status = "okay";
>  };


