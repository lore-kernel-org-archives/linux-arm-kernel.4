Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33046606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sn9ZX5Gx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=njvoXtrc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cBCovaYjvtGVrYMlLjE7Xxzflxuicz3ZdS0OH+qMEh0=; b=Sn9ZX5GxyapWRY
	qy2YJ6UUzNE1Hj3drk3FAuj90Y/W3k7+tbFUMDYzzGb0bOCcwrlwSbOpCIXV9VuD9a/edhFvJSQyW
	zgXxz3fHJiXTGmEN1p6NxAe3iI0NxQJPWjijOWXvYZex1UphFtnX107HbuA7IR7R6JCApkdvZ/67O
	qVxMOsacqLCj6YUfV2elhoQnmazSmXQhdsafpT1T/9j2AmoM2SP6n+npbl1jm/NuV07Ij3u/3sHJn
	K8AhVH4kh2tmn5j2ESlIKlVFS6FwhPKMIHkuhP5+lXCUsSBXEReBryDwXKVjM9xvf+3f/d3bzU5q0
	1Ji2vOD+Z2P9MKUJTbkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXtC-00000009hnY-0cOH;
	Wed, 02 Dec 2026 00:08:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXt8-00000009hnB-29Ph
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:07:59 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4862B176B;
	Tue,  1 Dec 2026 16:07:54 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 44FD43F86F;
	Tue,  1 Dec 2026 16:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796170077; bh=uX/NfQkY2QidaDicZnKftTUEIsbvinrBIEYZH8/Lm3Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=njvoXtrcoR+NfF32i920vijtUJdaBFDjM5OKBhAWwAJ2Y0DmHEIzdFxGInO/K6Ylw
	 uN2jTgu8SFBNpZfFQgDgRvily/oOQBRn4zRXWYzkdJmXVXvSPP1XENtlvdPEnSg2fv
	 6dOKpg5owjKSJtq1F6SYwcJKAQBpbzisYGH44HLw=
Date: Wed, 2 Dec 2026 01:07:24 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
Cc: wens@kernel.org, samuel@sholland.org, Tim Douglas <me@timdoug.com>,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Message-ID: <20261202010724.2c385279@ryzen.lan>
In-Reply-To: <cACh7CoRTFCbwq1N3-gbSg@gmail.com>
References: <20261201025741.74939-1-me@timdoug.com>
	<cACh7CoRTFCbwq1N3-gbSg@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_160758_617500_BB2C8265 
X-CRM114-Status: GOOD (  18.68  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 06:22:28 +0100
Jernej =C5=A0krabec <jernej.skrabec@gmail.com> wrote:

Hi,

> Dne torek, 1. december 2026 ob 03:57:41 Srednjeevropski standardni =C4=8D=
as je Tim Douglas napisal(a):
> > Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> > These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> > and the PMU node in sun8i-h3.dtsi.
>=20
> This also matches the A33 user manual, which lists PMU0-3 interrupts
> at 152-155.

Since the manual was wrong before (A64), I briefly tested this for core
0 on U-Boot: a PMU overflow indeed triggers GIC IRQ 152 (SPI 120). So:

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

> >=20
> > Tested on a Miyoo A30 (R16) with perf stat.

Please note that "perf stat" does not use any interrupts, it would work
with the wrong IRQs as well (we have been there). "perf record" or
"perf top" use interrupts, on the other hand. Also please check
/proc/interrupts to see the counters increase (or not) when perf is
used.

Cheers,
Andre

> >=20
> > Signed-off-by: Tim Douglas <me@timdoug.com>
>=20
> Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
>=20
> Best regards,
> Jernej
>=20
> > ---
> >  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >=20
> > diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot=
/dts/allwinner/sun8i-a33.dtsi
> > index 36b2d78cd..7348fb110 100644
> > --- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> > +++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> > @@ -180,6 +180,15 @@ opp-384000000 {
> >  		};
> >  	};
> > =20
> > +	pmu {
> > +		compatible =3D "arm,cortex-a7-pmu";
> > +		interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
> > +			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
> > +		interrupt-affinity =3D <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
> > +	};
> > +
> >  	sound: sound {
> >  		compatible =3D "simple-audio-card";
> >  		simple-audio-card,name =3D "sun8i-a33-audio";
> >=20
> > base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> >=20
>=20
>=20
>=20
>=20
>=20


