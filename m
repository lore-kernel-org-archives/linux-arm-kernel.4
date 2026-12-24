Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D45B606A326
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nLhOKyDj;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=i4j/qc2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tCzGvv4IbtmAmH6W6z4O3sukcN9PTCH5VhXWh+jZFB0=; b=nLhOKyDjv4G+0uELqxDSEr7cyA
	fqTf2ihxNU28ZYqA02Cg8Tz+SrWIP/S+8lvLWn4YEfsLm1InpnKPLi/ikxnMBLaMsYShRuZHxtEb1
	qwwOJNUOuzcJEjfFKfPBMDMO8Aox3Uq4j8luPsO396YMSSq8KevHQ8gguGpJ7/iXdGt2eDKcz1kaO
	qz4/x1FZ94Nz5hFEm54MODLiwAwyxBg8ve2dWH7bGAuCFQssBZFjLiH0sedBKdu58E1UeG+fOuitZ
	7xCDA+hNfwy/5JPziFh79+f/H6Zxn9MtVoBQx0spYA5GmncCkzx3EuQa7HvZKjwcoSO3pL4Cj7CO7
	mTdGaO3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZW-0000000EwgB-1E1g;
	Thu, 24 Dec 2026 11:01:22 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggZQ-0000000Ewe4-0eG8;
	Thu, 24 Dec 2026 11:01:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=tCzGvv4IbtmAmH6W6z4O3sukcN9PTCH5VhXWh+jZFB0=; b=i4j/qc2ZgpcB1s2cHGDhtF1675
	mbb78qE2afleGhpoKSl6SuEB8qAi0f77MXUPma42Clzv3H+4SOPrhp7B/zTap3wRT5eHBwF/JEA5S
	FVZstqA22jSFaWITXG812Ep6Tf0sXujYcezvdOKCg+9xJqbcwgCSXhdihjyJOHPTZDIkZrWd/VMRw
	ClAj/rbyk9zyHYztZqX0td5iVaxf5CxjGmbHvwPZkYVJ93mVx8zWxEF99fpk/h4E+4z2N7jAgZRTJ
	XzdNmTMkfslfDHYm+INdwC5mbkCVy10ApfpYwVi5EH3FjWkS0sWBDtQ5cLUvjKwbDKm1WPxKI4mrh
	E+mUAJwg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Ruiqi Liu <Pnut@vip.qq.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF and UMS
Date: Thu, 24 Dec 2026 12:01:02 +0100
Message-ID: <rM0231b_T_WPMuaO-FiSIQ@sntech.de>
In-Reply-To: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
References: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_030116_217861_4A194825 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Am Mittwoch, 23. Dezember 2026, 18:27:58 Mitteleurop=C3=A4ische Normalzeit =
schrieb Ruiqi Liu:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
> reboots by the BootROM and U-Boot.
>=20
> Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
> include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
> grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
> defines BOOT_UMS with the same value in
> arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
> arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
> mode on "reboot ums".

Adding the mass-storage mode is a separate change from adding new
compatibles, so please split this.
(General rule of thumb is that when you have an "Also..." in your commit
message that indicates a split might make sense)

Also, please use --cover-letter when sending a patch-series so that we get
threading in mail clients.

Also please look into using the b4-proxy sending method [0] when sending
patches, because tencent/qq breaks Message-Ids and therefore threading.

Thanks
Heiko

[0] https://b4.docs.kernel.org/en/latest/contributor/send.html

>=20
> Testing:
> - Verified with "make ARCH=3Darm64 DT_SCHEMA_FILES=3Dsoc/rockchip/grf.yaml
>   dt_binding_check" (0 errors, 0 warnings).
> - Verified with "make ARCH=3Darm64 W=3D1 CHECK_DTBS=3Dy" and explicit
>   "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
>   rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).
>=20
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).
>=20
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>




