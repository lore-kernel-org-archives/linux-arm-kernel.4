Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3977606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DV1yyxTe;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=euGBOoyB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QycNNjeADzeAQctU6VxP3RsOpDwQGxX4drR/Qb4fUzE=; b=DV1yyxTeC/1Zk9KDDaQyyrDV30
	bhF6ZLZd6/Hh/ucGOKqjgQIGDX05MtPyo3SKK0Mxyxjmu4zoXjRiclMI2Fd65ln33Aw6jXO6RMhZR
	4u9YgyR6IUw9IvrevwBni3Bs49ZhNuI8jA4+Ma9GtJhAgP9CHlv4YIf0JW5ux/OHiePf+ob0lO6Sz
	f41grmtCezVxNsROqbu/KWV8Cb2bgWARNCg7Pqerby9ke30O/kOOfOZa7f5P+BHPSLYp4A2dr9cGl
	AR/cVTvCW31zSKDODr4PXJaFgUBIe+6+TVeCiBtdK9RDAZrtmolzy03XBWeDeSIsTQuMVvvAo0INV
	J9XOe/JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSBi-0000000DZKv-13WF;
	Thu, 10 Dec 2026 00:39:10 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSBd-0000000DZKS-3sse
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:39:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796863143;
	bh=QycNNjeADzeAQctU6VxP3RsOpDwQGxX4drR/Qb4fUzE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=euGBOoyBTKKKoR0OWaTPdHRCj5Dj5nURM9DHkEgLPgj3zC10EXXqYBfomzXye37N6
	 Ca11NKmnPSPiGMKfPiEM/QxByitbGpj5uOvqdcLewLVugOZk5zHIhAh8dV8sZj2Tvx
	 GhpXL81HQx0kp3xUZIzCXeja+ouj0bxiTL8DZDUqGexmPE8Uq65UG6Pwo3JEVgyTOT
	 h5Fd4y6o+pAxAsCsd+tYtUMZ49BR2JTqdI9jqGBhjHq+BiiAXBd/97dOEkHxD3ncrV
	 xmcs18i1QKdgoB1MMK1j3PcWsckeZ0F9aimoILLe9xlLkzlep/F57LL2iFspt3bc/z
	 DNPNiAwo/QpHg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 6760D6017F;
	Thu, 10 Dec 2026 08:39:03 +0800 (AWST)
Message-ID: <b8bce7818a7e3fcdefb6eeb7045b4b256324dab8.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2] ARM: dts: aspeed: sanmiguel: Disable HSC nodes
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Potin Lai <potin.lai.pt@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin
	 <Mik.Lin@quantatw.com>, Potin Lai <potin.lai@quantatw.com>
Date: Thu, 10 Dec 2026 11:09:03 +1030
In-Reply-To: <20260731-upstream-sanmiguel-remove-hsc-nodes-v2-1-6a954ea49ba8@gmail.com>
References: <20260731-upstream-sanmiguel-remove-hsc-nodes-v2-1-6a954ea49ba8@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163906_165064_175C13A9 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-07-31 at 21:33 +0800, Potin Lai wrote:
> Disable Hot-Swap Controller (HSC) power monitor nodes in the DTS.
>=20
> Due to design requirements, the HSC driver probing is moved to userspace.
> Disabling these nodes in the device tree prevents kernel-level automatic
> driver probing and allows userspace to handle HSC device instantiation.

Alright, but please see my request on v1 too.

Andrew

>=20
> Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> ---
> Changes in v2:
> - Set the HSC nodes status disabled instead of removing.
> - Link to v1: https://patch.msgid.link/20260730-upstream-sanmiguel-remove=
-hsc-nodes-v1-1-f0308eb8a00c@gmail.com
>=20
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Joel Stanley <joel@jms.id.au>
> To: Andrew Jeffery <andrew@codeconstruct.com.au>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-aspeed@lists.ozlabs.org
> Cc: linux-kernel@vger.kernel.org
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts | 8 ++++=
++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> index 3cc6e772cc8c..b4463533d2d2 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> @@ -445,45 +445,53 @@ &i2c9 {
> =C2=A0	pdb_mps_hsc1: power-monitor@10 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x10>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc1: power-monitor@11 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x11>;
> =C2=A0		shunt-resistor-micro-ohms =3D <1000>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc2: power-monitor@12 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x12>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc2: power-monitor@13 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x13>;
> =C2=A0		shunt-resistor-micro-ohms =3D <321>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc3: power-monitor@14 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x14>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc3: power-monitor@15 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x15>;
> =C2=A0		shunt-resistor-micro-ohms =3D <321>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_mps_hsc4: power-monitor@16 {
> =C2=A0		compatible =3D "mps,mp5926";
> =C2=A0		reg =3D <0x16>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ti_hsc4: power-monitor@17 {
> =C2=A0		compatible =3D "ti,lm5066i";
> =C2=A0		reg =3D <0x17>;
> =C2=A0		shunt-resistor-micro-ohms =3D <500>;
> +		status =3D "disabled";
> =C2=A0	};
> =C2=A0
> =C2=A0	pdb_ioexp_20: gpio@20 {
>=20
> ---
> base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
>=20
> Best regards,
> --=C2=A0=20
> Potin Lai <potin.lai.pt@gmail.com>

