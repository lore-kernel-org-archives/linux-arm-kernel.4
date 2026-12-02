Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE190606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYE6LMe3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F94WYKmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cmey/v9f87MlyCYszzshKkGR1apDg2INI2bVktJJuuc=; b=KYE6LMe3n2VILxGmZXNbFcuoPF
	YbO+3sPrijzM6KhxRBIm/8+PXdOFxO1yM/dXNZLo+SQbYd4zlImNEx3dfksaFBO1YE9FrSFviotnQ
	LnPWVl2zY37QJiW6Zcqiw4Srf0cW82xlxHilo+Z7nT6PXhnaMP9yjsk13idSP7bZwrZv3rDNr48hR
	+58VG7e6Up+wD7PK3bk3EljclVvJamhuOuHEy6+F3OVVL3TwgH/GME+jVZoN07cI+dn9wjDbHACmr
	joWReW/nvVMYzhmGxfCC/eJd5qkfj8HuGt/QfGr9k6RkOZD2YniyK5QCI3Iz4slvgfb3z4en6+4RB
	vs3Z/Q4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj9A-0000000BQwJ-1RIn;
	Wed, 02 Dec 2026 12:09:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj99-0000000BQvO-0QQU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:09:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BAC662420;
	Wed,  2 Dec 2026 12:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669BC1F0089F;
	Wed,  2 Dec 2026 12:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213353;
	bh=cmey/v9f87MlyCYszzshKkGR1apDg2INI2bVktJJuuc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=F94WYKmKo/rLeFLjJw8RDSG6mRcKZB1UUN9JnfbnCN8jHsDqoZA0sRjk/5IVYySqY
	 Pk+II3UzlJsSA7yxxXZqPdqYgBfCxb8DZDg63oZBsn3covzp0dLEGK9ZuzcI0WX3cE
	 t1qGeVB54Numn1kpuwrSe5K2sdX0GjfS4xB/ShNDk9yskCIn+wU5gE0F3+vH2Agf8S
	 Vu2Q2sKaSSPx/F4OSleNf6LCrNABxFkF/4y6Kw6d0TL/CWHIAgyWg/95hC40AiOlGR
	 2Ce89BeRnu7iLDSOsLIK3XY8EHbK16QsOnHcpL0QUIcTLFdyPSvm7dCZMlmceL6Air
	 xQZRaFCrfTqrA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Xu Yang <xu.yang_2@nxp.com>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 jun.li@nxp.com
Subject: Re: [PATCH v2 2/6] arm64: dts: imx8mp: switch usb controller to
 flattened model
In-Reply-To: <20260427082728.3641872-2-xu.yang_2@nxp.com>
References: <20260427082728.3641872-1-xu.yang_2@nxp.com>
 <20260427082728.3641872-2-xu.yang_2@nxp.com>
Date: Wed, 02 Dec 2026 13:09:11 +0100
Message-ID: <xhkdbcxrj51g8.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xu,

Thank you for the patch.

On Mon, Apr 27, 2026 at 16:27, Xu Yang <xu.yang_2@nxp.com> wrote:

> Switch to use flattened model for all USB controllers. To enable USB
> controllers with restricted DMA access range to work correctly, add a
> simple-bus to constrain the DMA address.
>
> Note:
>   This changes the USB controller compatible string from "fsl,imx8mp-dwc3"
>   to "nxp,imx8mp-dwc3". This requires a kernel with CONFIG_USB_DWC3_IMX
>   enabled; otherwise, the new DTB will not be compatible with older one.
>   See commit 76fc9452a6bf ("usb: dwc3: introduce flatten model driver of
>   i.MX Soc")
>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

I've tested this on linux-next (next-20261130).
I've applied patch 1/6 and 2/6.

On my toradex Verdin iMX8M Plus
(freescale/imx8mp-verdin-nonwifi-ivy.dtb), I can list usb devices:

[root@localhost ~]# uname -a
Linux localhost 7.4.0-rc5-next-20261130+ #1 SMP PREEMPT_RT Wed Dec  2 10:42:27 CET 2026 aarch64 GNU/Linux

[root@localhost ~]# lsusb
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 001 Device 002: ID 04b4:6502 Cypress Semiconductor Corp. CY4609
Bus 002 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 002 Device 002: ID 04b4:6500 Cypress Semiconductor Corp.

We can see that the new flatten driver is used:
[root@localhost ~]# lsmod   | grep dwc3
dwc3_imx               20480  1
dwc3                  221184  1 dwc3_imx
udc_core               90112  1 dwc3

So:
Tested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

Some review questions below:

>
> ---
> Changes in v2:
>  - add note in the commit message
> ---
>  arch/arm64/boot/dts/freescale/imx8mp.dtsi | 113 ++++++++++------------
>  1 file changed, 52 insertions(+), 61 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> index cc0246a9c003..8b3aab14ccf1 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> @@ -2229,67 +2229,6 @@ hdmi_tx_phy: phy@32fdff00 {
>  			};
>  		};
>  

[...]

> -				phy-names = "usb2-phy", "usb3-phy";
> -				snps,gfladj-refclk-lpm-sel-quirk;
> -				snps,parkmode-disable-ss-quirk;
> -			};
> -		};
> -
>  		pcie0: pcie: pcie@33800000 {
>  			compatible = "fsl,imx8mp-pcie";
>  			reg = <0x33800000 0x400000>, <0x1ff00000 0x80000>;
> @@ -2390,6 +2329,58 @@ gpu2d: gpu@38008000 {
>  			power-domains = <&pgc_gpu2d>;
>  		};
>  
> +		bus@38100000 {

Why do we need an unit address here (the @38100000 part)?
For the imx95 equivalent, we don't have this (it's hsio-bus instead)

Looking at the commit history, adding the unit seems to add a warning
and it was explicitely fixed by Frank via
commit f49ad4b40070 ("arm64: dts: imx95: rename bus@4c100000 to hsio-bus")

Can we do the same here?

With that fixed:

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

> +			compatible = "simple-bus";
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			dma-ranges = <0x40000000 0x40000000 0xc0000000>;
> +			ranges;
> +

[...]

