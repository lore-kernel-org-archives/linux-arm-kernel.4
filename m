Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22196606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RqM8GDrv;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dazdr0pU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=; b=RqM8GDrvZL18kJ
	O8cKU70ekGyydbSuYCts5/FRnKL5mb8CQ6ux6aSdAWgwXdyRvrvEvb1tgKKHpwhys7BsTTpo7UFw2
	jjl9wFyEbpyOa5SKVULGS3Y1Exgo86Q7siImZTCkrinOqN2pCAKxFkBE0he17mO8ajaM53cf+epi8
	mAHc1od7TN3GLPeCrSxcZVrqIQREL8Ylum2tX0GRu+6IbMFFnfTU9cmOev2MVo5iQseQtQUgyRifI
	AqlpyCv/BNVKOjwo/XGvqnLidXHfz5nHNpghoTa17GQkVmXEwVBi3j8A03aO1RtYyotWNz2/82u2z
	AFNGnLRDqYElgAHEQZng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbibi-0000000GGV4-1Mna;
	Thu, 10 Dec 2026 18:11:06 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbibe-0000000GGUe-47vx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:11:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=Dazdr0pUIUuDVrrsrroTMduPczsqqGgE+x2E2t8MVKxWIQ6+RONqhXopVQtTPSxfTF3CUa
	1PkBAquPLyhYa7kFkcIA+LFL3cEFObQ/SaE3OBc40Czk4B3dtf09UD94JfuOndvOZACEgs
	Hgx+90m2H308H+yYr0FYRF5P/mFfuTc=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-522-PoPEFaRrMJyv2aCInfI2rg-1; Thu, 10 Dec 2026 18:11:00 +0000
X-MC-Unique: PoPEFaRrMJyv2aCInfI2rg-1
X-Mimecast-MFC-AGG-ID: PoPEFaRrMJyv2aCInfI2rg_1796926258
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5be496d4677so216721e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:10:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926258; x=1797531058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=V28AuZJMqXDYDvGGDQ6Ak7/3Hu1S6CnP50dAOX81TIFfGDLOzCftaEVrq0iV7K7b+F
         WlyL+0KTbt9hIDh9vL6iVr0aPJOCs+l2NZrnlYBE1ix5A+z/WjXimzhHicfymgddABEy
         ILjVNefSLeTq6VCmQyJ8+tr6KkQemPECvi8/Ggu5ueRBlscme1GNpKJfwjYgjW/0Qrx1
         vuBng2BH0T/haULZ76ehLHdmc888XlWARIfVhLMpIajEf4zY1mEAHSkx1/WLxtFDM6W1
         WRBlvz3sW82IVCveTEy9zzpZUM9CM3CCbV6KibXbbMTorWP00uvLUFSPMWkBCsvsZtAV
         KsTw==
X-Forwarded-Encrypted: i=1; AL+hErFlN8zinN+4lf4k1VMpdjCTRfmrTkLWdNT/3RYBOlSdgnKbsNnSGe3HnB3Ie3SzUvgndotVLnazZ1RiNdP+C6HE@lists.infradead.org
X-Gm-Message-State: AB4q+uE0/C3XmeeliVsCeqxP0Uf0hL1OHspAJERF0uv2el22fJFCCNW2
	Cqfx8y6nMHBFPg9pJ8P6jmCzM5TJ8pixHaCH7fEXW/AXWULhB9GjZa1uU1BSjFjlwWKs5Vh3ZJM
	fpr57ugq/016Lxiy5JszTCNRw4dSBL/rlgVhA/wuUQ0j6K/tHpJJPc4EHmW2Tg1hF0D3Ijri8gg
	YCMIDFr5NhrVUPwkd/4AVa5PbCeKtBTh2VBrLi5fUVXuWvWX33IPA=
X-Gm-Gg: AZFdTZfBvCOQ0FxgbQxKTlLs/Oi6Scw22L9SZjHa3FgpkbBiVzd6UPf0Dznv7euFBZe
	98UbN6NSPI/Cxz7HnVDeQL4k/4+jpdxKvUn7qeqvGfM5ozBepstmEL0MbwG/qhNHMJRP91aj05C
	ySp0c3z72y6lodpf4A9hk+wREagRvQaFIH/GTrOt9rlykCD1h3kK4ZMZMo
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id 38308e7fff4ca-3b2ab573a4fmr23821fa.1.1796926258312;
        Thu, 10 Dec 2026 10:10:58 -0800 (PST)
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b2ab573a4fmr23681fa.1.1796926257830; Thu, 10 Dec 2026 10:10:57
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:10:45 +0100
X-Gm-Features: Aa3M54rj-gk4TWS3OvNoN6YEQnxaw3gEzAnxem0k6zi3pNAhMT_u9F6bO1bRf8Q
Message-ID: <CALE0LRsrC3Zupr6TLJ_7cxVz6DPxJefPTXO9ehjWdpgVqwONwg@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] arm64: dts: s32n79: add the MRU MSI controller
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vesQihmodXI5CcxwTJ4l7zS8jKfiqxY8G8p6ERYPyc4_1796926258
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_101103_690417_092AC9EC 
X-CRM114-Status: GOOD (  17.52  )
X-Spam-Score: -2.8 (--)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Add the MRU MSI controller node with eight MRU instances as its children,
> four from APS0 and four from APS2, each with its register space, SPI and
> register interface clock. The other MRU instances are not part of the
> node.
>
> The node sits in a new bus@40a00000 that covers the APS MRU address
> range. The controller node and its children are disabled by default.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. Those nodes
are enabled in a follow up patch and  I locally enabled the NETC IEP18
node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>


> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++=
++++++
>  1 file changed, 97 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 65cf65e82832..7d36c19d1f0e 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -12,6 +12,103 @@ / {
>         #address-cells =3D <2>;
>         #size-cells =3D <2>;
>
> +       bus@40a00000 {
> +               compatible =3D "simple-bus";
> +               ranges =3D <0x40a00000 0x0 0x40a00000 0x2000000>;
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +
> +               mru_msi: msi-controller@40a40000 {
> +                       compatible =3D "nxp,s32n79-mru-msi";
> +                       ranges =3D <0x0 0x40a40000 0x1100000>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +                       msi-controller;
> +                       #msi-cells =3D <0>;
> +                       status =3D "disabled";
> +
> +                       /* APS0 mru1 */
> +                       mailbox@0 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x0 0x40000>;
> +                               interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru2 */
> +                       mailbox@40000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x40000 0x40000>;
> +                               interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru3 */
> +                       mailbox@80000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x80000 0x40000>;
> +                               interrupts =3D <GIC_SPI 707 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru4 */
> +                       mailbox@c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0xc0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 708 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru1 */
> +                       mailbox@1000000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1000000 0x40000>;
> +                               interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru2 */
> +                       mailbox@1040000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1040000 0x40000>;
> +                               interrupts =3D <GIC_SPI 736 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru3 */
> +                       mailbox@1080000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1080000 0x40000>;
> +                               interrupts =3D <GIC_SPI 737 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru4 */
> +                       mailbox@10c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x10c0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 738 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +               };
> +       };
> +
>         cis-bus {
>                 compatible =3D "simple-bus";
>                 ranges =3D <0x4f200000 0x0 0x4f200000 0xc00000>;
>
> --
> 2.43.0
>
>

