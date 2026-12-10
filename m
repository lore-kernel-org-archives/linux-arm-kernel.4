Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A152606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2Ljq3LX;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GpKdQz4E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=; b=X2Ljq3LXAk8fZJlZCnIz3g2j0S
	vmDIOKr4DjCB9nfiNUC2BdAC43OY+e/NnZvzTOWSyjAZ01/rIN3Sn1GY738ug5wX9U7OAkg/lAvbx
	xnGDR0fNf+pjIHgKH93cdqCd2GLC8YOgfNQAQRMjfC4dO7yS2RcedfLeV2IIImhWJAIHS+7DBtKtR
	uvXcMPDF7+DQcWi58859hanGWpGQkmveAV9nc2m5puWaxaEG4FOzu4JdC9gW9a6d8yPXaKKIbEd0I
	/ZtGKcspgFCuNLGSmk9K6s8jZDyvQmhwiD884dMLvqt9PxSEQnLTxVlk20ZbYxPVYTfceEvtZP12s
	tPW6cpjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSAN-0000000DZ9o-0HS6;
	Thu, 10 Dec 2026 00:37:47 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSAK-0000000DZ9Q-0pPq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:37:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796863062;
	bh=JLsW0n3A0EKEFS8FCTMpeYrEn06a7kbAK0P6mF/SFjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GpKdQz4EB9zKtn9WWgakPacdHOwIbOgoGlg5okfdKkzCkrjoKcTbBVaqPvH0kIaKB
	 zUtH7OqiE/Yvhqdtw+fCJ2gwc7w0Mu97guiKP/Za4vHk5oVflBpzR0YDz6VzYv7+NY
	 x3gWSwYVti/LMYJS63ZOiRq4xrxqJEe9xYKsEIqNgA1EmNw3u08FN/Dh7GjzrNGW+k
	 zRfG176JL9+SKpO4NuPdDhaHmpLRTM2CzISJoG+8QPmWz7mWLZK6WodnpDKi2U1TF3
	 VhTkg36a35vbsY/gLrETkTkBOurJ/o0jBIGCkWz1jYM0hn6zw0aClAFtEmZnKvyhk9
	 yv05mtaJvfyIQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 70CF56017F;
	Thu, 10 Dec 2026 08:37:41 +0800 (AWST)
Message-ID: <cc9214efabf9b4c8b1fde7d5db79af57db2d7fc4.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: sanmiguel: Remove HSC nodes
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Potin Lai <potin.lai.pt@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Patrick Williams <patrick@stwcx.xyz>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>, Mik Lin
	 <Mik.Lin@quantatw.com>, Potin Lai <potin.lai@quantatw.com>
Date: Thu, 10 Dec 2026 11:07:41 +1030
In-Reply-To: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
References: <20260730-upstream-sanmiguel-remove-hsc-nodes-v1-1-f0308eb8a00c@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163744_440679_16BD2B3D 
X-CRM114-Status: GOOD (  12.26  )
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

On Thu, 2026-07-30 at 21:11 +0800, Potin Lai wrote:
> Remove Hot-Swap Controller (HSC) power monitor nodes from the DTS.
>=20
> Due to design requirements, the HSC driver probing is moved to userspace.

Can you please elaborate on these design requirements?

> Removing these nodes from the device tree prevents kernel-level automatic
> driver probing and allows userspace to handle HSC device instantiation.
>=20
> Signed-off-by: Potin Lai <potin.lai.pt@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts=C2=A0=C2=A0 | 44 -=
---------------------
> =C2=A01 file changed, 44 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> index 3cc6e772cc8c..98f224d2c091 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts
> @@ -442,50 +442,6 @@ &i2c8 {
> =C2=A0&i2c9 {
> =C2=A0	status =3D "okay";
> =C2=A0
> -	pdb_mps_hsc1: power-monitor@10 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x10>;
> -	};
> -
> -	pdb_ti_hsc1: power-monitor@11 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x11>;
> -		shunt-resistor-micro-ohms =3D <1000>;
> -	};
> -
> -	pdb_mps_hsc2: power-monitor@12 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x12>;
> -	};
> -
> -	pdb_ti_hsc2: power-monitor@13 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x13>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc3: power-monitor@14 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x14>;
> -	};
> -
> -	pdb_ti_hsc3: power-monitor@15 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x15>;
> -		shunt-resistor-micro-ohms =3D <321>;
> -	};
> -
> -	pdb_mps_hsc4: power-monitor@16 {
> -		compatible =3D "mps,mp5926";
> -		reg =3D <0x16>;
> -	};
> -
> -	pdb_ti_hsc4: power-monitor@17 {
> -		compatible =3D "ti,lm5066i";
> -		reg =3D <0x17>;
> -		shunt-resistor-micro-ohms =3D <500>;
> -	};
> -
> =C2=A0	pdb_ioexp_20: gpio@20 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x20>;
>=20
> ---
> base-commit: c2b9fc3f7091157518a3ac2282a0a8bc797c227a
> change-id: 20260730-upstream-sanmiguel-remove-hsc-nodes-b99c93ec0d9b
>=20
> Best regards,
> --=C2=A0=20
> Potin Lai <potin.lai.pt@gmail.com>

