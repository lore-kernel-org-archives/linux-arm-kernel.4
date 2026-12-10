Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB45C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hO7hexDZ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+XRkmNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=; b=hO7hexDZo86SaR
	WnhC0/REZP+gnrc6Av2Ji7P3Yu+owjaTy3WyGRUCTqmOtTv5x46WmFe4MjgMJCO7VpYM7SyoFM5/g
	nuiHG3H1kvyGQwS79ecgo9cYn94rqqTxr/BGMz2gySGlR2ZSFxzwOMGV0K5SUrz31cE5v9RIsuFsk
	v0OJmb/l2HlCDDKlmVIdoQMcSqyAzuMfIiHc2vc+cL9VNgR3l+xP9O9FqymIhEyKVRDzy5ua5pLwX
	pMYzmH5FF7g9pdDB8Ani0yieWxni4/RfJRpAqprhDGAj9dcYL9vdzttGfP401qfb0bGIjMBTTfpLC
	kBIKHVkHR4B6BKQ7E+QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiW4-0000000GG2Z-205D;
	Thu, 10 Dec 2026 18:05:16 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiVu-0000000GFxF-0ep8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:05:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796925904;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
	b=G+XRkmNNZgkKW25NaYKlXQ7aI+j8arAwbKk4IPXV1kuCqMb0H7yRRvcsdPYAlco8rXPVsu
	2T3CINBmvC9zbtvpI61NZ9VCGNdR1GTR3cHLusx8xC7jLkLnaUG89l6tu9gYRHEEQJ2XgN
	11Olv/QioQ2BvFbnurWDThxAzRJ2Siw=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-L6UheHJZPHSoHUNufZdGjA-1; Thu, 10 Dec 2026 18:05:02 +0000
X-MC-Unique: L6UheHJZPHSoHUNufZdGjA-1
X-Mimecast-MFC-AGG-ID: L6UheHJZPHSoHUNufZdGjA_1796925901
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c3a357bbc8so102714e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:05:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925901; x=1797530701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKSiv6ROoG6Heh/cA4tPsdkUKsMQDm4ahgGqIft5tCM=;
        b=I3b9FLk6OPQ9eoyvLAoV9rI6yxcU6dNpWpa7kmnFWxJkGWjYRe2nvCDXZSbVPGNbpo
         J0UeTaAnkFwG4olK686UeaACIZVO8GQILYIcjmh7XCcDgA+2dQSfbHEQdZ+LcXk/SauR
         jyg/7V3vDUKmTvWYGAsV9tVaR74gi21gT+IVYwagfwGFO7NBfw+I5F055M1vMiVJ9kp3
         zgSNsitDwtFawEc7URqBH6POLdSmyLNy8oI/Lqc6zfI3u97cQtK8gR6mSQ+5K+x0nIFa
         vGvXT0j7sK7Ri5apLBo1xmD8lnt1EU3fJcHHe9P04q+uo+gcq2L0WnoI63AQl0zmxBSd
         5ONg==
X-Forwarded-Encrypted: i=1; AL+hErEXTXdjXoPdy0jK1pIjgw5WiLyouVagjCqN3vWxNl7DFYE9QU/DhNtFl1V00dfZJkbgHwudv/RN19F2zPqI3CLd@lists.infradead.org
X-Gm-Message-State: AB4q+uHLzRoxoNw9hLZLOk8bld8X8mog1HU2t9SORtgqJu0g65lh0LdK
	kkBJfuCTtF7OB8+hhxqVvHczpDW9WBk3QmfpVcA6jnpir3rdVxAczFCGMn3hDaMD4tK+UyHPShd
	MdRffN/atq3knkfCsyG2VnkbCRMWeolE/OYeRz8MP673qpI5KeJzSWxCHolv9lYfJ36/yfq+EcB
	ottNT20VQqD4UGfbzhbyYIg3b345Nvbs+fURoKEolYWYqaUs2hS9o=
X-Gm-Gg: AZFdTZfqoHhcyfYc0LivM7ng0RCPBvR2DUm/vMuzFbc6Ep7uBN8yNvtqxh91hU4lk85
	wPbpWnOspZ3DlVCOpqaxKW7Wxp7YkwxF/l2x4AA1/mekxCvWqyTD4kZWti19S5WLu2KgZe82qv2
	Q3sYYFpuuSNZSiLidMwTOsq9KG5MbZpyCy+6w47/2a0FfzvwlHILw2CpeX
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c5054afc50mr19308e87.2.1796925901165;
        Thu, 10 Dec 2026 10:05:01 -0800 (PST)
X-Received: by 2002:a05:6512:3d0c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5054afc50mr19294e87.2.1796925900699; Thu, 10 Dec 2026
 10:05:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:04:48 +0100
X-Gm-Features: Aa3M54onM4J-Ch9XfvE2RH88sQZuXI_iQE2ss_qn6Icj38s--vjUGfimGYMzl9w
Message-ID: <CALE0LRsPj=NBapLaDqcX=Uwv8f8zYgGSz+XZy14WFczz9PtHpw@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI controller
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
X-Mimecast-MFC-PROC-ID: jsm1qnvoxXlZ7QH0L5hT6gwuYW6fN0-c8EVaSlWuzRs_1796925901
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100506_275785_65B3E3B7 
X-CRM114-Status: GOOD (  14.26  )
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
> Enable the MRU MSI controller and its eight MRU instances on the
> S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Tested on S32N79-RDB. I locally enabled the NETC IEP18 node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>

> ---
>  arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++=
++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/bo=
ot/dts/freescale/s32n79-rdb.dts
> index 897ba24ac03a..1a679079c0ed 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> +++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
> @@ -47,6 +47,42 @@ &irqsteer_coss {
>         status =3D "okay";
>  };
>
> +&mru_msi {
> +       status =3D "okay";
> +
> +       mailbox@0 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@40000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@80000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@c0000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1000000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1040000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@1080000 {
> +               status =3D "okay";
> +       };
> +
> +       mailbox@10c0000 {
> +               status =3D "okay";
> +       };
> +};
> +
>  &uart0 {
>         status =3D "okay";
>  };
>
> --
> 2.43.0
>
>

