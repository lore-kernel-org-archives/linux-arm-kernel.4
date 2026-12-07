Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C941D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FL8p9Hz8;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eahH1A9d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=; b=FL8p9Hz8eIt3lo+jm7G7nGGjER
	8aR6lKIJSBLeBigrZt8qYCn9QglGKsWQsbB2J2SGNDwkHY35d/fzMxb9GKW4X+Agtvob76PIa9A8G
	W7q5lnnQ8DWAcWuELhoaimy227cmXdv93o5ameMaqF9jUAT0YRdOm49zSmyFhRwQbkdLRnX8i7YfB
	MHfHmRetNVEZ8HBdU5VHIjnn/lBXUDzaZU1tgQOXZKefc20y/SnXG50PScYMfyO+Ny0pczgbZgcGl
	cVteMpXc8oRTUTqVWQ/JpDAdaU0gVv9N1tjs38kpMTicMJKCH+hAP2D69B/jXAHQV2wXfHfP8xIht
	Vi0HkNsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSOD-00000004jIQ-3yR7;
	Mon, 07 Dec 2026 06:39:58 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSOB-00000004jH2-2THE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:39:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625593;
	bh=s0QO2HJoKVAofbnNKl1L2dTntQH9QGoGSXyrzA8yRiI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eahH1A9dpF1r/Wo+HCRFZflz6g1AeH5/krGj9gGTwh73vpvJS2nLidzjJu4TuJU9O
	 jLg/Pd7z8VEje/1moj38AGx1588ePciRSrNa7xT/48Oc0nBoOqb7JOEJMiJjZtJsuS
	 RZAgB7AbfkKdePKH8w2cfkgdpQrrnB8EsW1SpLrzXh6qERwJpbtV8G0BkvHvDjDGj5
	 PXkRqMIqk1QEM1rY9eOxSiKuCER9Dmfz6AzhW9U8MHKeX722FhEf4tE1AeJ47z1lEj
	 oqJ7oRJj+74EJF7s+phJdwKdHWosuJ+bJG4fr+QT56/Q+V0k3NlHcOyeE9vObYXf5q
	 SIn5Qnwn/EqYg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0027960349;
	Mon,  7 Dec 2026 14:39:52 +0800 (AWST)
Message-ID: <35fd977cd009eca0541c077dda6fa7414513b574.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 2/5] ARM: dts: aspeed: ventura2: Add ADS1015 ADC
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:09:52 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-2-bce5b5dafc1f@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223955_826998_3E421BAB 
X-CRM114-Status: GOOD (  13.06  )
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

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has a TI ADS1015 4-channel 12-bit ADC at address 0x48 on I2C
> bus 10.

Please don't describe the details that are provided by the patch
itself. The commit message is to explain why you're making the change,
not what the change is.

>=20
> Describe the ADC so it is instantiated by the ti-ads1015 driver.

Please don't discuss drivers in devicetree patches.

This commit message doesn't explain why this ADC is necessary in the
system. Please fix.

Andrew

>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts | 7
> +++++++
> =C2=A01 file changed, 7 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-
> ventura2.dts
> index 50e652cc37a1..21c40dd4bb84 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -2405,6 +2405,13 @@ power-monitor@44 {
> =C2=A0		shunt-resistor-micro-ohms =3D <500>;
> =C2=A0	};
> =C2=A0
> +	adc@48 {
> +		compatible =3D "ti,ads1015";
> +		reg =3D <0x48>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +	};
> +
> =C2=A0	gpio@64 {
> =C2=A0		compatible =3D "nxp,pca9555";
> =C2=A0		reg =3D <0x64>;

