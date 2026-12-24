Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAD3606A324
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MIyfrMzC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAr3MGMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zgGIOEfZjzXBSIIjV4fJD1b5VWTgA+Y8d7Bo21DONYE=; b=MIyfrMzC7VAPEpUJzu95Wz5Mt4
	pK0nlUcC9Ve+jFKAORAnwoBZIevl2rgx16FngKZnouxYL6MIOmbxlfjYqgzFY00O3R2Z6GV4NNzSo
	szDjlI79iaiyVUCs6PZgBgarOXlXgOEBHXUT9Y6eSf9TUCI+OizFQudVtRRAzI2Qerve08zljjm0u
	7KIGxr+6oMTA3odxeEOcg1y7rzqTztvsPPJrtWSd1BO3Bj551sfHa4VEJXCbHDaec1+Pw0p1oCHd1
	VJf4aKe5wMkoHTkCIF1nk7m7AU0xJkS4p0w48GBbT/qgQrFJr0mJswrJfTecPgr/vc3BfpPGFp/eO
	OAMdthuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZW-0000000Ewfp-0S2F;
	Thu, 24 Dec 2026 11:01:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZM-0000000Ewdy-3gX8;
	Thu, 24 Dec 2026 11:01:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 451F4410EE;
	Thu, 24 Dec 2026 11:01:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46DD81F000DD;
	Thu, 24 Dec 2026 11:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110072;
	bh=zgGIOEfZjzXBSIIjV4fJD1b5VWTgA+Y8d7Bo21DONYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAr3MGMpZ8iqALyptrhCnC/CVpnkoWyNpDBUuktkWQ+8j+sT83dnOYykqhGsyCwV0
	 5O6ikjkiUyMwW8eJqsAjClGSWHQ2V05Mffvm1jq+PwWYzzON7TL8Hv5HIMupQ4vD00
	 U+a+r4PT6sdhdBTf00r+4bsPp1Omv+6c5Ba6lNSe0HoK7pyxsGNsj0/NysPWuZGw4v
	 Rv+VL/Dc1wywpOveEjELy8iIs/g58x9HvDjOhCA/pmdY7bREHnIpSnqfl9FwoknzEz
	 uKZIEmHojsAF3dq6WCM/3JoAwwnH/fFE4WSexf9qCdqBAVXF/k/YRjQPUA6Gv9OWhr
	 2K/AcxNiJbHrg==
Date: Thu, 24 Dec 2026 12:01:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF
 and UMS
Message-ID: <20261224-spiritual-turquoise-dolphin-f8155b@quoll>
References: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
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

On Thu, Dec 24, 2026 at 01:27:58AM +0800, Ruiqi Liu wrote:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
> reboots by the BootROM and U-Boot.
> 
> Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
> include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
> grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
> defines BOOT_UMS with the same value in
> arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
> arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
> mode on "reboot ums".
> 
> Testing:
> - Verified with "make ARCH=arm64 DT_SCHEMA_FILES=soc/rockchip/grf.yaml
>   dt_binding_check" (0 errors, 0 warnings).
> - Verified with "make ARCH=arm64 W=1 CHECK_DTBS=y" and explicit
>   "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
>   rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).

Please read other commits first, before inventing such stuff. This is
never part of commit msg.

> 
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Neither this.

> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
>  include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> index e94c83d7c138..b781f8a7189f 100644
> --- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> +++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
> @@ -99,6 +99,7 @@ properties:
>                - rockchip,rk3576-ioc-grf
>                - rockchip,rk3576-pmu0-grf
>                - rockchip,rk3576-usb2phy-grf
> +              - rockchip,rk3588-pmu0-grf
>                - rockchip,rk3588-usb2phy-grf
>                - rockchip,rv1103b-pmu-grf
>                - rockchip,rv1108-grf
> @@ -234,6 +235,7 @@ allOf:
>                - rockchip,rk3036-grf
>                - rockchip,rk3308-grf
>                - rockchip,rk3368-pmugrf
> +              - rockchip,rk3588-pmu0-grf
>                - rockchip,rv1103b-pmu-grf
>  
>      then:
> @@ -246,7 +248,7 @@ allOf:
>            patternProperties:
>              # Negative look-ahead to disallow unsupported modes. The '$' has to be
>              # part of lookahead group to work, instead of trailing outside of ().
> -            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$))": false
> +            "^mode-(?!(bootloader$|fastboot$|loader$|normal$|recovery$|ums$))": false
>  
>    - if:
>        properties:
> diff --git a/include/dt-bindings/soc/rockchip,boot-mode.h b/include/dt-bindings/soc/rockchip,boot-mode.h
> index 4b0914c0989d..6d4f55613474 100644
> --- a/include/dt-bindings/soc/rockchip,boot-mode.h
> +++ b/include/dt-bindings/soc/rockchip,boot-mode.h
> @@ -12,5 +12,7 @@
>  #define BOOT_RECOVERY		(REBOOT_FLAG + 3)
>   /* enter fastboot mode */
>  #define BOOT_FASTBOOT		(REBOOT_FLAG + 9)
> +/* enter usb mass storage mode */
> +#define BOOT_UMS		(REBOOT_FLAG + 12)

REBOOT_FLAG + 10? Upstream u-boot uses upstream bindings.

Best regards,
Krzysztof


