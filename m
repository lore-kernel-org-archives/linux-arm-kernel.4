Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF724606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HjVY+HjI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzQXjjqq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pwHFAXRcMVh6VwoARl6EWu77aw2ncjrUswBx+VXF4g=; b=HjVY+HjIL7DHpTht7Y2d0L5xIL
	p328ifJpn0Gw5gYXPdc4aFDk+2tcvvOstR4DMuOYC9n1JVMEE6L7yReWigauHLvlTXn1uSn4q4Siz
	CtY11RnJ/bI8W3r7315YO1ea7rjZwkjsZ3iCFyM1mZPy6ozTV8e9lrfAgsESRDte0HB5gy4VK/pLc
	8erO5lLWkpAlsQ0VIHfIeurvqVJZdG6hRotsnVSSRILHBHO/I7kySV9AwqxxutFr2PfYe17q/qfje
	39hI57878nuQ8RIZYIhPq4WbmryB9iUSZNAMGIbCQaT9KSXjAbzNpY3eE6zoQs73/bjbjOeaOsbqz
	whmqTn/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZg-0000000EwmR-1zYX;
	Thu, 24 Dec 2026 11:01:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZd-0000000EwkK-3eSM;
	Thu, 24 Dec 2026 11:01:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4A1543252;
	Thu, 24 Dec 2026 11:01:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56391F000DB;
	Thu, 24 Dec 2026 11:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110086;
	bh=/pwHFAXRcMVh6VwoARl6EWu77aw2ncjrUswBx+VXF4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SzQXjjqqb1voVUCefr/vioZO3Y8/1mTuW2Gij+Nq2aNcVU4Y8KWr8YWBKF5cWZGNo
	 huQPFY6+kH3mH2jNsytocwZd5eArF5kTZ2sG7IW2KJ69J3l+RIWMJTWoaoWAvK7Uri
	 Xt7hj+gViWVr+bOSSrMjgyPFeeT4bicyiUhveT0ahCF05gzmUvxjV9goKLTLwnq6GU
	 e2O5q7V/o8cskPlMK8TeuaSYU/d1Ro07gXcULXNeTzDU4p1gzTPWWy7+YF0mdoSTbI
	 y02Nq34AXppRRMF2bL7RnbW/fbbVqbzUY5emldYCMpPRp1DcA+lpK6GFWJBrAL0Hf9
	 olgJCrXD46yZA==
Date: Thu, 24 Dec 2026 12:01:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF
 and UMS
Message-ID: <20261224-sly-chowchow-of-glamour-3bc344@quoll>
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
> 
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).
> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 4 +++-
>  include/dt-bindings/soc/rockchip,boot-mode.h            | 2 ++
>  2 files changed, 5 insertions(+), 1 deletion(-)

And this is 1/2, so where is the rest?

Best regards,
Krzysztof


