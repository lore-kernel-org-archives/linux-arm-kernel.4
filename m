Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA067606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ubs5kBkk;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TI+7jNZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=; b=Ubs5kBkk0/NLsdPtmkRGgNDxQB
	ZmbdUbCKzr5CCMCn4GZ1Mn2FdLXSDwZMLryz0jeHGvn1VK1hvzd7ETPTPPd57r7m8C61znu+MIDt3
	CRU5ofLFj6lDiN/ald/OZMaXNt1wLY5maUT/vqTbhHm2/He6OSCXgZIAcy4zrFQpONdJDQi4QpmWX
	zDPNJie8lmuiQEeF+yY2/ioz/Zx/ItEqoEDutYCx8OMz3LfW7b6yH8iFD54J33LxA38gVXGhAeukm
	R9Si0ocNvmXSFGhJUdtsO8YVVv9gg0zMgPsFsYIDc2cXe9DyoCNra4yvwFd8bOXmE1SN1DZNY5zxg
	b3rXeNrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaorQ-00000008J08-1dUi;
	Tue, 08 Dec 2026 06:39:36 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaorN-00000008Izk-3r3O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 06:39:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711971;
	bh=LlsnH8TQJLCGJCY0CflembJWqRC3AHAfXDQlNjLqIJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TI+7jNZDbLOCp5SNSOJsAhYgCnRQp5yBqV02SnZkI8VUuqEv7j1ad1B/d9JjvVGXK
	 iR8vCPMBxrWBzVls4qu/d9LtitjgKCbhn21/YHIKxDoJZtqTJiGPY48qKhkq9aqfjR
	 I57w0Lr529bQ28/9Ql3+RW2dqW6RYrC815COBjGQ7HiHocz4LPHYrclqE3o5/29iCA
	 GeQoDPFrzVU9zEzsOZhNDOM4Rvhfy8zn1wsv7ba/+m2k0Z2rrjs32TIQcBZYN0ItSP
	 NWEv57nlWwb16jLIc/sYddlVkeHJplX8fAXNKT5bVKySGls3dYcr+dNoEUqTJb53n4
	 9QCDErTdvsF7g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 43D0B601B3;
	Tue,  8 Dec 2026 14:39:31 +0800 (AWST)
Message-ID: <5b169db1022efa4e93f9f299b2ec6e85ed853ccb.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 16/16] ARM: dts: aspeed: anacapa: Rename
 FM_CPU0_PWRGD to host0-ready
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 17:09:30 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
References: <20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-16-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_223934_155555_00FB7E05 
X-CRM114-Status: GOOD (  14.49  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> phosphor-state-manager uses the "host0-ready" GPIO line to determine
> whether the host is running. The current "FM_CPU0_PWRGD" line name is
> not recognized for this purpose.
>=20
> Rename the GPIO line to "host0-ready" so that phosphor-state-manager
> can correctly determine the host state.

Why must this be solved in the devicetree? Can software not do a
mapping between the platform line name and the properties it provides?

Andrew

>=20
> Signed-off-by: Colin Huang <u8813345@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=
 | 2 +-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi | 2 =
+-
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi | 2 =
+-
> =C2=A03 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dts=
i b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> index 698308049c38..3685d47fb6f0 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi
> @@ -250,7 +250,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> index 7745802d3640..6a526a7de2a3 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi
> @@ -1084,7 +1084,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "",
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dt=
si b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> index 766aa26b6cea..f14985883291 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -458,7 +458,7 @@ &sgpiom0 {
> =C2=A0	/* P0-P7 line 240-255 */
> =C2=A0	"CPU0_SLP_S5_N_R", "NFC_VEN",
> =C2=A0	"CPU0_SLP_S3_N_R", "",
> -	"FM_CPU0_PWRGD", "",
> +	"host0-ready", "",
> =C2=A0	"PWRGD_RMC", "",
> =C2=A0	"FM_RST_CPU0_RESET_N", "RBB_CPLD_RISCV_RST",
> =C2=A0	"FM_PWRGD_CPU0_PWROK", "LBB_CPLD_RISCV_RST",

