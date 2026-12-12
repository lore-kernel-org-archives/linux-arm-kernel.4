Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01E3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a0n/eth9;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=fLlzwJnE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Subject:
	In-Reply-To:Cc:To:From:Message-Id:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qgziXCmYBiYyo36KGH0Fh3zB6AqoaO6wTJOttuUQiNM=; b=a0n/eth94q6z+qsYF1X0c8pKP3
	J62NhFucGl28bUe0NtvTMGIPpSO0gOzcipDyD+uZ7a5TUXOV5lzw7I3AxikWDb4ZFWcU8mZF6itEp
	UcLajqwpxuxe3VfVXOEWBq5AxKFzjRXe1ugiIYaP+9xRJhMm65qSb720e1//qTC2zP4C5RTmok12s
	xfQN2p3/9CDyYHTsZ77eG0UEO08wjOe5Niei3i+4kA0lKaYulR3mjmcspEfL+Kdw9glcAt2+gEYwb
	aNo+Lp9xf4iz360lNoYjWqXH5DswTXOuLnPBc56AGW56kXIxHKtRQlKklxQwOzWgI+qg0ZRN0yT88
	RoYp/QFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLPA-00000002yCy-33xR;
	Sat, 12 Dec 2026 11:36:45 +0000
Received: from ewsoutbound.kpnmail.nl ([195.121.94.168])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLP6-00000002yCO-1StQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:36:42 +0000
X-KPN-MessageId: 499ab7db-f620-11f1-b8d4-005056aba152
Received: from smtp.kpnmail.nl (unknown [10.31.155.38])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 499ab7db-f620-11f1-b8d4-005056aba152;
	Sat, 12 Dec 2026 12:36:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=subject:to:from:message-id:date;
	bh=qgziXCmYBiYyo36KGH0Fh3zB6AqoaO6wTJOttuUQiNM=;
	b=fLlzwJnENB2ENYLjVFukoljGaKA7TB3zwSzDzR5wMjy0F/ODvIaLdwGPhVUGpQ6XcWULWGIG9p/av
	 KqJKzBHaddt3Fvgc1dlsL2aGeB2EBDJrrWCsdQNgNWz/cMOxVheTc81ucyJHydlOT9/my4igO/MpIt
	 1N7J0aCUPUUydDm+Yda3TZ3xdF62l78GB3Tq6laBTe5WWXvcsF411i1LiGh2gQJAZGQAUodD4SvL2P
	 ZKNzJVuWCcn7BW/joM4m7tfS/GGSzii/BpjNB5A//bvBPJjz0o2uIvsf0RwxVADMLBlU68IjO7+kQQ
	 fNzSgBSzjseZ+3G53ezH4dSCMimt34w==
X-KPN-MID: 33|wOUkdA/gLX4AYGFk+KLh78erN7C5VL0RqcHSkUy91Ga+oNrhlW5Awg/9kbepu+A
 GvKNuW+e/ungHeU8oEW/mukt1ZH72n78MdH82Ur/SIG0=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|swCGSzsAKmxTT5FPrGcB0pHlWVVCBzHDJYQ1ldvpBiMaCZQgJr6Jk+yUIPUs7mp
 0AHDyvpnHzDlPWZQ21XHrzA==
Received: from bloch.sibelius.xs4all.nl (80-61-163-207.fixed.kpn.net [80.61.163.207])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 4921a289-f620-11f1-bf29-005056abf0db;
	Sat, 12 Dec 2026 12:36:35 +0100 (CET)
Date: Sat, 12 Dec 2026 12:36:35 +0100
Message-Id: <87v74yg27w.fsf@bloch.sibelius.xs4all.nl>
From: Mark Kettenis <mark.kettenis@xs4all.nl>
To: Ryan Murray <ryan@aurorasilicon.org>
Cc: sven@kernel.org, j@jannau.net, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, neal@gompa.dev,
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	dj@aurorasilicon.org, ryan@aurorasilicon.org
In-Reply-To: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
	(message from Ryan Murray on Sat, 12 Dec 2026 22:00:07 +1100)
Subject: Re: [PATCH 4/9] arm64: dts: apple: Describe the full UART0 window on
 T8140 and T8142
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org> <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_033640_989184_5474C686 
X-CRM114-Status: GOOD (  12.75  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

> From: Ryan Murray <ryan@aurorasilicon.org>
> Date: Sat, 12 Dec 2026 22:00:07 +1100
> 
> The Apple device trees give UART0 a 16 KiB register range on both
> SoCs. Describe the whole resource so that the last three quarters of
> the window are accounted for as well.

Why?  Is there anything there?

This would potentially just waste page table entries to map what's
just a hole in the address space.

> 
> Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
> ---
>  arch/arm64/boot/dts/apple/t8140.dtsi | 2 +-
>  arch/arm64/boot/dts/apple/t8142.dtsi | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
> index 8d79c9f8a..091b65df6 100644
> --- a/arch/arm64/boot/dts/apple/t8140.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8140.dtsi
> @@ -341,7 +341,7 @@ i2c2: i2c@385018000 {
>  
>  		serial0: serial@385200000 {
>  			compatible = "apple,s5l-uart";
> -			reg = <0x3 0x85200000 0x0 0x1000>;
> +			reg = <0x3 0x85200000 0x0 0x4000>;
>  			clocks = <&clkref>, <&clkref>;
>  			clock-names = "uart", "clk_uart_baud0";
>  			interrupt-parent = <&aic>;
> diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
> index eb0ffc6ea..b331865a6 100644
> --- a/arch/arm64/boot/dts/apple/t8142.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8142.dtsi
> @@ -477,7 +477,7 @@ fpwm0: pwm@3a5040000 {
>  
>  		serial0: serial@3a5200000 {
>  			compatible = "apple,s5l-uart";
> -			reg = <0x3 0xa5200000 0x0 0x1000>;
> +			reg = <0x3 0xa5200000 0x0 0x4000>;
>  
>  			clocks = <&clkref>, <&clkref>;
>  			clock-names = "uart", "clk_uart_baud0";
> 
> -- 
> 2.56.1
> 
> 
> 

