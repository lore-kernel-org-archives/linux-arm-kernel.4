Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D5C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T3G1v6tK;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YaYLdfgT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BD8MbL6HUv9RHzIuT4ngueO1DGd97qjEjsy/dYys3Lw=; b=T3G1v6tKsn5gdm
	2Hay652UGgCiKeTZlI7nVCqUBDGGsBdcSRlTp6PxEYRxgRbnIPvPTu/CWM3kGcLV7ScrNNi8fQcA7
	J/50XlYBG1enqkTJf1NB/5MhOJFxRH7qZIkFrRV/kxROEEMdFbWppZfBzcKuHN50LruExkrMTyi1B
	2iW1dAqjQFXPPm04+Vvxoyyz1RRDui6NLeihrLxQxd0gEu4nKmz5p151ybek9uWUW/ensJb7sHAlC
	S/VXOj6nNxrrLC4RpavbVZAi7sWEjbdhUVMYxKAIc+FwzVMzPf8gwU0snhnOwV3t7LeHxoZP3x+fr
	Gc5JeftEDLA57Ynt/j9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdW5-00000001nO2-1jWB;
	Sat, 05 Dec 2026 00:20:44 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdVo-00000001nMf-1KDS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 00:20:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A782814BF;
	Fri,  4 Dec 2026 16:20:20 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF0BF3F7D8;
	Fri,  4 Dec 2026 16:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796430023; bh=T+wXMWNRgbLo+uSg3Q5LfCdCIk46gGLZUrSdgMlr4xg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=YaYLdfgTdlWFRvpvDf9+MjCy4TLiN1LaMK7bacHCx6KjBZxxbxS/7KGGH8sp2Fw0G
	 Irou1rHmeT9FF7M5DAhtWQP/1oeCJaElyxSJmt2/uUTbSxB87MLPmoQkMu8x5B1E0o
	 ME1g9QXTgFWGtJVLHYWIfA8lYSmrvIw2ajNwBja8=
Date: Sat, 5 Dec 2026 01:20:05 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland
 <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Cristian
 Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?T25kxZllag==?= Jirman
 <megi@xff.cz>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 8/9] arm64: dts: allwinner: h6: orangepi: Drop board
 model and compatible from dtsi
Message-ID: <20261205012005.7cde7879@ryzen.lan>
In-Reply-To: <20261204171319.745792-9-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
	<20261204171319.745792-9-wens@kernel.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_162024_600232_7590FF68 
X-CRM114-Status: GOOD (  13.85  )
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

On Sat,  5 Dec 2026 01:12:58 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

Hi,

> Every board DTS including sun50i-h6-orangepi.dtsi sets its own model
> and compatible properties. Remove the leftover OrangePi One Plus
> model and compatible from the common .dtsi file.
> 
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> all four DTBs are identical.

Yes, all boards define the model and top level compatible string, so
this patch is fine:

> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
> 
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index 7e97d72a7bfa..de8f570249d7 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -11,9 +11,6 @@
>  #include <dt-bindings/gpio/gpio.h>
>  
>  / {
> -	model = "OrangePi One Plus";
> -	compatible = "xunlong,orangepi-one-plus", "allwinner,sun50i-h6";
> -
>  	aliases {
>  		serial0 = &uart0;
>  	};


