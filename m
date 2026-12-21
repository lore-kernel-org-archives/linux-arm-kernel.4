Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5D1606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jd7i+eQA;
	dkim=pass (2048-bit key) header.d=manjaro.org header.i=@manjaro.org header.a=rsa-sha256 header.s=dkim header.b=Km4nkLwH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Subject:Message-ID:MIME-Version:To:Cc:Date:References:Content-Type:
	In-Reply-To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Xf1/30sFcai7oaCDifpab5tLJs/rTQRgXid5VhJl2Q=; b=Jd7i+eQAlfYA3r8w56xolfW0wN
	gfy7l+Bv6wcfMlFJhTy+EQckaksVEeVc//HbSwK5crNUgSXKtky06vy+q3FawWAci36fZnFESbHzA
	fTudFsXKlnoYaoVrfE0bjjDqZg/1Rm+JJ18lr6kEEHEFT+ikgXpAgNuPLUKgFJq0yd7yuc7VCbcbH
	+3i3EsGJldZx78+RjWPPo6D7gTO+2sjbawBKaoHLQDhQcQkAzqlRjpulZ8ebucHLgOx1LWFTdD71c
	JGPaaFTDGdm/HCYowwTfRctOwwXitSY1FelHOK+Fn5/gk6vaVqwbBOTTaoBwHEVNmF7YrqB8t46gX
	OMcNbjIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtq-00000008DtR-1QEm;
	Mon, 21 Dec 2026 13:58:02 +0000
Received: from mail1.manjaro.org ([2a01:4f8:c010:b6e8::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdtn-00000008DsI-1VQr;
	Mon, 21 Dec 2026 13:58:00 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPA id 783DE3F15E;
	Mon, 21 Dec 2026 14:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=dkim;
	t=1797861473; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+Xf1/30sFcai7oaCDifpab5tLJs/rTQRgXid5VhJl2Q=;
	b=Km4nkLwH4oXoUpHKj4xsrsRJ66OHq4LwzLm8J8h7NyLTcM684k/Qm9Ou6D2NnoRyXOwrDo
	LIYLeAxmzgTkt5HKnn54PPhq1g0pkfz2sZYdsNZdR3kVejkDJOxHoRG28jrZBWcBPOCQdW
	+ZJ7sdayWoOlIu2EW88cyQL5W4ELO3Q7zYcibGA0Sg/8YeeW0YbcaYQGKDcPy5IOgybyDH
	Kznmuq9mvjlbt5u+fgfz/vhSF0tYe4PlwKdSC5WPSM98yxzjjZ4bwTgTHhPGNvzXuSXudM
	M4C0wq2xttj0vNVT3vv81oRu2t769Nv7RF4RCQJgcZ+wzDqMVbFiBMBiqC4tkw==
From: "Dragan Simic" <dsimic@manjaro.org>
In-Reply-To: <20261221115714.99826-3-midgy971@gmail.com>
Content-Type: text/plain; charset="utf-8"
References: <20261221115714.99826-1-midgy971@gmail.com> <20261221115714.99826-3-midgy971@gmail.com>
Date: Mon, 21 Dec 2026 14:57:51 +0100
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Jonas Karlman" <jonas@kwiboo.se>
To: "Midgy BALON" <midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <e1a31f6b-4c24-3202-7256-36e02cbc17ed@manjaro.org>
Subject: =?utf-8?q?Re=3A?= [PATCH v11 02/05] =?utf-8?q?arm64=3A?==?utf-8?q?_dts=3A?=
 =?utf-8?q?_rockchip=3A?==?utf-8?q?_rk356x=3A?= Add the NPU and its IOMMU
User-Agent: SOGoMail 5.12.12
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_055759_833717_0123C90C 
X-CRM114-Status: GOOD (  16.32  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Midgy,

On Monday, December 21, 2026 12:57 CET, Midgy BALON <midgy971@gmail.com=
> wrote:
> The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
> fde4b000. Add both nodes (disabled by default) and the NPU power-doma=
in
> child under the PMU power-controller, in its own VD=5FNPU group.
>=20
> The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
> SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
> otherwise inherit the (disabled) nodes.

The RK3566 also has an NPU, which is described in the RK3566 datasheet =
and
in the RK3566 hardware design guide, which can both be found online as =
PDF
files.  Thus, a different approach is needed while adding these nodes, =
until
this applies only to the NPU variant that's found in the RK3568.

The NPUs found in the RK3566 and in the RK3568 seem to differ, based on=
 the
information available in their datasheets.  If these additions really a=
pply
to the RK3568 NPU only, then it's fine until the RK3566's NPU also beco=
mes
supported, but I'd still suggest that a comment is added to describe th=
e
nodes a bit further.

> pd=5Fnpu also gets PCLK=5FNPU=5FPRE: PD=5FNPU contains an APB NIU
> (SRST=5FP=5FNPU=5FNIU) that needs this gateable non-critical clock.
>=20
> Besides the SCMI compute clock, assign the CRU CLK=5FNPU to 200 MHz s=
o the
> NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
> default (ACLK=5FNPU=5FPRE/ACLK=5FNPU are pure gates fed by CLK=5FNPU)=
.  CLK=5FNPU
> is listed BEFORE SCMI=5FCLK=5FNPU on purpose: =5F=5Fset=5Fclk=5Frates=
() applies
> assigned-clock-rates in order, and CLK=5FNPU is a writable mux, so
> writing it after the SCMI clock could reparent it away from its
> PVTPLL parent and clobber the firmware's clock configuration.
>=20
> The power-domain deliberately carries no pm=5Fqos: qos=5Fnpu sits beh=
ind
> the NPU NoC, which is gated until the domain powers up.
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/bo=
ot/dts/rockchip/rk3568.dtsi
> index 2f42bf26f..1801202f9 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,36 @@
>  / {
>  	compatible =3D "rockchip,rk3568";
> =20
> +	rknn=5Fcore=5F0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
> +		reg =3D <0x0 0xfde40000 0x0 0x1000>,
> +		      <0x0 0xfde41000 0x0 0x1000>,
> +		      <0x0 0xfde43000 0x0 0x1000>;
> +		reg-names =3D "pc", "cna", "core";
> +		interrupts =3D <GIC=5FSPI 151 IRQ=5FTYPE=5FLEVEL=5FHIGH>;
> +		clocks =3D <&cru ACLK=5FNPU>, <&cru HCLK=5FNPU>,
> +			 <&scmi=5Fclk SCMI=5FCLK=5FNPU>, <&cru PCLK=5FNPU=5FPRE>;
> +		clock-names =3D "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks =3D <&cru CLK=5FNPU>, <&scmi=5Fclk SCMI=5FCLK=5FNP=
U>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;
> +		resets =3D <&cru SRST=5FA=5FNPU>, <&cru SRST=5FH=5FNPU>;
> +		reset-names =3D "srst=5Fa", "srst=5Fh";
> +		power-domains =3D <&power RK3568=5FPD=5FNPU>;
> +		iommus =3D <&rknn=5Fmmu=5F0>;
> +		status =3D "disabled";
> +	};
> +
> +	rknn=5Fmmu=5F0: iommu@fde4b000 {
> +		compatible =3D "rockchip,iommu";
> +		reg =3D <0x0 0xfde4b000 0x0 0x40>;
> +		interrupts =3D <GIC=5FSPI 151 IRQ=5FTYPE=5FLEVEL=5FHIGH>;
> +		clock-names =3D "aclk", "iface";
> +		clocks =3D <&cru ACLK=5FNPU>, <&cru HCLK=5FNPU>;
> +		power-domains =3D <&power RK3568=5FPD=5FNPU>;
> +		#iommu-cells =3D <0>;
> +		status =3D "disabled";
> +	};
> +
>  	cpu0=5Fopp=5Ftable: opp-table-0 {
>  		compatible =3D "operating-points-v2";
>  		opp-shared;
> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm=
64/boot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df2..76ffb110b 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,15 @@ power-domain@RK3568=5FPD=5FGPU {
>  				#power-domain-cells =3D <0>;
>  			};
> =20
> +			/* These power domains are grouped by VD=5FNPU */
> +			pd=5Fnpu: power-domain@RK3568=5FPD=5FNPU {
> +				reg =3D <RK3568=5FPD=5FNPU>;
> +				clocks =3D <&cru ACLK=5FNPU=5FPRE>,
> +					 <&cru HCLK=5FNPU=5FPRE>,
> +					 <&cru PCLK=5FNPU=5FPRE>;
> +				#power-domain-cells =3D <0>;
> +			};
> +
>  			/* These power domains are grouped by VD=5FLOGIC */
>  			power-domain@RK3568=5FPD=5FVI {
>  				reg =3D <RK3568=5FPD=5FVI>;


