Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44715606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yq/Oo7o;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=CG0++QMl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=; b=2yq/Oo7owafscE4xn8TdkyhO4B
	I3IZseZLZWosp7/0vWtg4csOEyUHyVaV7p1Mos4MHnnSKZf0JyUqpz+ldAtuNOErIjCiNeR+lS+8+
	a0rg107tuRPHms8fhBxke2yEmeH24fPTWE1vWaiePaHSeo7cfmf058SxpUKL2zUGVFKXaUCFeJP4j
	In6/BRks9zR0lcx2VwILI025y8fT0ivf6Jc/Sy9UGrePXb//zNKKwFM/h2LC9iJUuRj/nYtL6I+AB
	47OZh4G+em7dLj6kBJI4Of8C9+EkQyLw86lXC6gTEumZZY73NBOfzHNdKuefIrKfr2ayaatC5JQxw
	UjWl4G/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaomR-00000008IWr-23II;
	Tue, 08 Dec 2026 06:34:27 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaomP-00000008IVy-0zti
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 06:34:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796711658;
	bh=v5riitbomrNesP2/6wuaZDsGShryCfN0vCOsa23Iahg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CG0++QMlBxAH6j8P3/KiHgJXw7Xc+43mpDIZfBFumZDna1TXX4THhfEpV6ZXbj1CD
	 je90UWDH2qRvEEzv9k6aVCRKJUkFVQizVo8sVC+eul5mJjFeW/ys4Sm/SJJAhboDAS
	 0vmOZAMnAq85SwstPJvImqIGvnwnLg/5o6T4U7Qzmz1g9J943mTu1819nwEdOmFj+z
	 YftvIjGQ8hnAb0eIQ1te/ChJMOIWgfn10LisDM7sbJMBcJHAUgDnKgT04cLh0GCzPQ
	 VemYBPUSFCDvHyFV7xge4g2K39cO4+SsDdYhDyI7ZSK+/0mNpA8uYPSyZDiDgyEWXQ
	 Za91Pv7HJj+EA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 7E2F0601B3;
	Tue,  8 Dec 2026 14:34:17 +0800 (AWST)
Message-ID: <4bfc55e55aaa4bfc231cd544e85f49ed2f11a58d.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 13/16] ARM: dts: aspeed: anacapa: Remove LTC4287
 power monitors
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Carl Lee <carl.lee@amd.com>
Date: Tue, 08 Dec 2026 17:04:16 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
References: <20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-13-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_223425_479680_6DF8157C 
X-CRM114-Status: GOOD (  10.46  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_SUBJ_WIPE_DEBT,
	WEIRD_QUOTING autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> From: Carl Lee <carl.lee@amd.com>
>=20
> The LTC4287 power-monitor nodes in the Anacapa DTS overlap I2C
> addresses used by other devices on the same buses.

This needs elaboration. Why were they added to the devicetree then? Is
this another problem of variation between hardware revisions?=20

Andrew

>=20
> Keeping these nodes may cause incorrect probing/binding attempts.
> Remove them to avoid address conflicts.
>=20
> Signed-off-by: Carl Lee <carl.lee@amd.com>
> ---
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi=C2=A0=C2=A0 | 42 -=
-----------
> ----------
> =C2=A01 file changed, 42 deletions(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-
> evt2.dtsi
> index f546a7b5786a..5c0d874fa24a 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi
> @@ -83,30 +83,6 @@ gpio@24 {
> =C2=A0					"RPDB_FAN7_PRSNT_N_R",
> "RPDB_FAN8_PRSNT_N_R",
> =C2=A0					"", "";
> =C2=A0			};
> -
> -			power-monitor@42 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x42>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@43 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x43>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@44 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x44>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c@1 {
> @@ -177,24 +153,6 @@ gpio@24 {
> =C2=A0					"","",
> =C2=A0					"","";
> =C2=A0			};
> -
> -			power-monitor@40 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x40>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@41 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x41>;
> -				shunt-resistor-micro-ohms =3D <150>;
> -			};
> -
> -			power-monitor@45 {
> -				compatible =3D "lltc,ltc4287";
> -				reg =3D <0x45>;
> -				shunt-resistor-micro-ohms =3D <250>;
> -			};
> =C2=A0		};
> =C2=A0	};
> =C2=A0};

