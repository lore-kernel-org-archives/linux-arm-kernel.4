Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D0F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 04:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AH8wMAo/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEki1SIG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=; b=AH8wMAo/N2NW5d5x7z511IEZ6l
	g9UmiTu2wgDCI5EfCUijIvl8WE498IawXvT7Hcs4mxqh56V2QqwKyjHD8wZCEXktiwRZQh60LZ5mB
	Xg16CD0WJiJjoCCjmSB8wKCb+zEHPrQAdTwrMfFHmulxgJPN0pvTbch/m6HgoMWOVhVoZEg3wi/bV
	4KS3ezUsA1Z5Rfj3x8me00qVbbMI0v4sv+Fplb2GypFsxyGXAkRL+ob9if7kU7FXKRcJyjbLSbirJ
	1jJ1HoTMHGjNkHoYis8+5MpAGggdKBw1pPFV7U8tOYQJiTpliLvjyqXSxVPBX13yN/Nmkwuu4moQX
	4ATvHX9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcCo-0000000ACaM-1gr4;
	Wed, 02 Dec 2026 04:44:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcCn-0000000ACZx-1UWW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 04:44:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8592E61C68
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 04:44:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30BEC1F00934
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 04:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186664;
	bh=cquonmVpOYDJLG/iCzPINP2po0R+FH4HNGYsHPdf5Co=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=fEki1SIGPu1JHRJ1a4fkWJi7CohMh1hNsW4LNCJ9o/UNBxOT4eNvodJTkEUuPWEgB
	 10HV34tkrNblHlHJaE3+YhoNm44IiepzONNKXOOI7IUjIwm8XIB6gjaVE05eg42B2A
	 A+YaUuy/PVo8OTGF3YXAq72xkDhJ3pNltQsq9pVhwXQE5zCwxVyR4a/bQXXVPcxpNp
	 pYdRio/bqrs3nF6yCb6VehOSgHmeIz5dOpg9kSH4OCeJ3m1UfGfnBIAQtlJB+ofoCQ
	 339lOrMCLNbgG2O1p/Cif+Zrs4hDQ5pdjW2UOzBb9PecVZqKxjSzCU3kbhPLJFtOtU
	 VPLhg0mZy6x+g==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso14852391fa.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 20:44:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERc3/L2FQP0ZqF6JCv2A/qZTRLWL1zhNHG04zoyx9bPT0WCQnSct6m4WCfFtHl7JWJ5ShDoQxC9xbSGYTesavE@lists.infradead.org
X-Gm-Message-State: APuU4Z8NC8bLseSmr5Kw1F9pZBbtnAkiLvwOIvWD6ghODRoxw376LtRM
	qWrGPek6YyEVwQ8ovi3ZPGtroiynEdNOPuFEA/Mt55d3pQP4N3QmYwMoQlDVcOMBrh+FgUjrZBp
	psnj6GtpEdrzt1eWVRsEHAnWhkdFekpI=
X-Received: by 2002:a2e:a815:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3ae7fa41d39mr105745171fa.23.1796186662448; Tue, 01 Dec 2026
 20:44:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129172027.2410-2-roberhu001@163.com> <quIurHd-R0WRtNR-ot2NWA@gmail.com>
 <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
In-Reply-To: <7dafb1d5.14a.1a22ed84848.Coremail.roberhu001@163.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 2 Dec 2026 13:44:10 +0900
X-Gmail-Original-Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
X-Gm-Features: Aa3M54qWdWBxqvX_GDi4ufPoBHc9QfSPLSE-mGl7-1EeUFyUfKHwKx9nBM7Sf28
Message-ID: <CAGb2v65eGtnhNz8ssgJa4=QvyyU9P75uquKiP6dCrXiqX2n0dg@mail.gmail.com>
Subject: Re: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
To: Rober Hu <roberhu001@163.com>
Cc: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:44=E2=80=AFAM Rober Hu <roberhu001@163.com> wrote:
>
> Hi Jernej,
>
> Thank you for taking the time to review this series.
>
> The MR-DHV3 V1.0 is a commercial embedded board manufactured and used in =
China (with "MR-DHV3_V1.0" printed on the PCB silkscreen).
> Because it is an OEM/B2B board distributed domestically in China rather t=
han sold on international English retail websites, it does not show up on G=
oogle search.
>
> For hardware verification, here are the exact onboard component markings =
from the physical PCB:
> - PCB Silkscreen: MR-DHV3_V1.0
> - SoC (U1): Allwinner V3s (R4054BB 2741) with 24MHz main crystal (Y1) and=
 32.768kHz RTC crystal (X1)
> - SPI NAND Flash (U6): Winbond 25N01GVZEIG (W25N01GV, 1Gbit / 128MB SPI N=
AND connected to SPI0)
> - Serial Console (J12): 3-pin header labeled RX0 / TX0 / GND (UART0)

Please include this information in the commit message.

ChenYu

> Since the mailing list rejects large image attachments, I did not attach =
the PCB photo directly, but I have a high-resolution close-up photo of the =
board showing
> U1 (Allwinner V3s), U6 (Winbond 25N01GVZEIG), and the "MR-DHV3_V1.0" silk=
screen. If needed, I can upload the photo to a public URL / linux-sunxi wik=
i, or
> send it to your email directly off-list, and add these hardware details i=
nto the v2 commit message.
>
> Best regards,
> Zunyi Hu
>
>
> At 2026-12-01 02:38:04, "Jernej =C5=A0krabec" <jernej.skrabec@gmail.com> =
wrote:
> >Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =
=C4=8Das je Zunyi Hu napisal(a):
> >> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> >> compatible string.
> >
> >Before going into review, where can I find any info regarding this
> >board? Google doesn't find anything.
> >
> >Best regards,
> >Jernej
> >
> >>
> >> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> >> ---
> >>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
> >>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
> >>  2 files changed, 7 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Docume=
ntation/devicetree/bindings/arm/sunxi.yaml
> >> index 28437c47ac01..f91c7f6159f0 100644
> >> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> >> @@ -579,6 +579,11 @@ properties:
> >>            - const: allwinner,mk808c
> >>            - const: allwinner,sun7i-a20
> >>
> >> +      - description: MR-DHV3 V1.0
> >> +        items:
> >> +          - const: ailian,mr-dhv3
> >> +          - const: allwinner,sun8i-v3s
> >> +
> >>        - description: MSI Primo81 Tablet
> >>          items:
> >>            - const: msi,primo81
> >> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/=
Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> index 5471a06f93f1..80315fd860b9 100644
> >> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> >> @@ -76,6 +76,8 @@ patternProperties:
> >>      description: Aeroflex Gaisler AB
> >>    "^aesop,.*":
> >>      description: AESOP Embedded Forum
> >> +  "^ailian,.*":
> >> +    description: AiLian
> >>    "^airoha,.*":
> >>      description: Airoha
> >>    "^al,.*":
> >>
> >
> >
> >

