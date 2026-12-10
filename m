Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB420606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feOIlOja;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAmz9Q0c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=; b=feOIlOjanKbg+e
	6GJA4aIRPW1By4Oi5B11kvIJgz7i8jv/vf4ChGXuxH4x0WA1DBMjPgCWtdpo0wuh7j3adXic5hfom
	BxKEVmGw9INEliN7jeYOyu71yYaFwmOy1m3yAI9s11h26DvlPFc3IVITKflDpMMvTe159d1Kw9jcT
	TB22WZXHRNnMM3ZMZx3pYA3qa97Ro0NTzuwiLxEp3YG7VZNWwOD9PX18D9LXsRw4naLkRumy4iFay
	+8oZX2D0RioxreC8laOzhCrD5uU48IpGSyeCU3q4ZUQW5Z470DhmYCYyNHKppZmGGP/TUaNl7TbTq
	rNkMr56ss2CRhJHJ2MTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbicZ-0000000GGcS-2FRN;
	Thu, 10 Dec 2026 18:11:59 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbicX-0000000GGc3-0lnS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:11:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926316;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
	b=HAmz9Q0c3prS5XtepZ74yxO7+Q8SjA5D1tHIUXz3w59u0WAc+hjTlvmiYjkAC2+gXE81jL
	JvvbYmpMJ1t7nnLcnNBn4Xdj4AWF/RZGOUCEQHwG8ZGZlRnIgcPmTtUysBPuSIrm4Ij+UD
	5gHVzcglxfqicWmy6YUxRKwLbLLJdls=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-354-Z68GKEurNaC3RqphLhcyGQ-1; Thu, 10 Dec 2026 18:11:54 +0000
X-MC-Unique: Z68GKEurNaC3RqphLhcyGQ-1
X-Mimecast-MFC-AGG-ID: Z68GKEurNaC3RqphLhcyGQ_1796926313
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5be496d4677so216753e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:11:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926313; x=1797531113;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9fpoCSTUbvVeR9VBhiqehe8tG6GuWLSmY3FXw0Tgcs=;
        b=XeHyLTgDJBFpRBP246BWB2Wx/42viut/EVcHXgZPitAevdUCkVU32gXgAAoI7nkFZN
         VnCXXA9t7sCk5nT9qzq284U2JIxqzhuSX3R6XrHMgSlX40DURWZG88K1AO9UqEb6U+ZW
         K47VJovvSKCacnUt/iKvNwkdbvyXmoYI/I8OWJvPTWCE139qf6yyVP0JqnlRF+q9jkWM
         dxWnJveynjWHph29YhMJ+nJf+pYhMLwE/mt5jMg8huT8iAMY93znRl/UklO2lAiSws4c
         X1THVCbt2kokUqWepFdHZTmkjhjEPTvvyDPlyMO0wegy+XO+QK4pmRAD9GA4x9e72plX
         gg2Q==
X-Forwarded-Encrypted: i=1; AL+hErEMoxU7CH/cABVLCm+4EJOSiTDE/E5207SoR0a0wvXAoftWbcxeRVqFR+T8I7d2IBs274/gDfY6kfvorz6ZoJ9t@lists.infradead.org
X-Gm-Message-State: AB4q+uFVtuebJTaUwVsUkKbCKNIZGfnwyNUWrgvmxBbtHyvMC2WWVN9P
	/qeSQNKLofZxfRH+uAOF0sw+xV4dvYHwoMRrHP04l5AA9LTCT9aIF/G6sFfuQqkP504++xzWH2F
	aG5RxIcGBOKTYH9MJGbzw1XU1O1YlxNJqMzYDAx6r0+/nFy7Guyl6ruaRtOQpLBzf1sw0XIWO7S
	DLD0xq49Ayk4xl5lpP7NE6CmxjKzE0ifoowA+6r2yLCBv9Drbfoy8=
X-Gm-Gg: AZFdTZc0JKvX4SstNGWK4X4yYxIFr0Z4kecjF4uZfy5nQ1rYBq7sVWj3mNkb7BCcPVN
	XEQKd2C6vgK0V4af3gM9NLZTJh258PQYSOo8qcRlElocAx5x0Bxjc0/u/NOYhA07gX6xDTsMnce
	2psjnndPQveRwRRlSYTJtmoCiVfpC2Bmt3KEwpX27kYIPv1SclPLO+L38l
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id 2adb3069b0e04-5c50552e3fcmr17049e87.5.1796926312587;
        Thu, 10 Dec 2026 10:11:52 -0800 (PST)
X-Received: by 2002:a05:6512:6ca:b0:5c3:a850:b957 with SMTP id
 2adb3069b0e04-5c50552e3fcmr17034e87.5.1796926312129; Thu, 10 Dec 2026
 10:11:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:11:40 +0100
X-Gm-Features: Aa3M54rN2BXhGR04Nz2ROvc7xUk2kHLsBgilfq2rSI-u8v4JgHSpzRQpjiFStgc
Message-ID: <CALE0LRsmR+dk2W4zh+ry-c-Mp7_dU=JyOButpUsRNrhBW6Uu-A@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
 the MRU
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
X-Mimecast-MFC-PROC-ID: lqQwwlPZmXWWULg8Zv35gsoZNCsSXRX02348cExlv8k_1796926313
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_101157_287274_E70C8320 
X-CRM114-Status: GOOD (  19.75  )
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

Thank you for the patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> On S32N79, a hardware erratum prevents the MSI writes of the NETC
> endpoints from being translated by the GIC ITS, so their interrupts never
> fire.
>
> Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
> an msi-parent that points to the MRU MSI controller. The MRU does not use
> the requester ID, so no RID translation is needed. msi-parent also lets
> fw_devlink order the probe of the host bridge after the MRU, which it
> does not do for msi-map. The iommu-map is kept, because the MRU driver
> maps the mailbox pages through the SMMU.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. I locally
enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 7d36c19d1f0e..d7f869d4cc17 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -234,7 +234,7 @@ netc_iep18: pcie@241200000 {
>                         device_type =3D "pci";
>                         bus-range =3D <0x0 0x0>;
>                         iommu-map =3D <0x0 &smmu 0xc0000 0x100>;
> -                       msi-map =3D <0x0 &its 0xc0000 0x100>;
> +                       msi-parent =3D <&mru_msi>;
>                         dma-coherent;
>                         status =3D "disabled";
>
>
> --
> 2.43.0
>
>

