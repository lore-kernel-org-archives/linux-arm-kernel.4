Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94124606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NP+Bn3c8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eupru4bh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=; b=NP+Bn3c8lM0ENXyA3CiWFnKqvJ
	+r+NZ4zcXmwLMgOBYkqSlFvX6foWNk/gKuIphywV1HNSmus+m61MXnKS03dprrKVXYsQYA3qkb3Na
	IU1ibtFqd66J3R4u1lhRV0kwpIGR/XUFPrY+RLsaK3jKZN2Ug55Gf3UbI8UKqPL2lkyf/om58w9WY
	nIxIsXtZObSTYgcV9nyypk1utn1Tprb/1kq25aCU17DPq7td3aYSl4R0n54aMMasQRZljT8FzgoEW
	AndoW67fngLwYlQbd2jl/rzqliiKtzcZjaEW37n5wbsSZOOWyIOC/J5gibxI2oBUiiCZoKLhKzdg+
	RHGcutkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXUu-0000000175E-2H16;
	Fri, 04 Dec 2026 17:55:04 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTq-000000016iA-0qKF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:54:00 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso11264525e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406836; x=1797011636; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=Eupru4bhJ9sYDP2YHJdXu73reQE+mUCXNzzutF1nTR+t89F50OwN6tKmldyI+rOKg0
         oRmL9qtaMu73XzELTTB5PhPPtLAe6FtYJx38l0PtXrizkmp6NMqOpubOgREsuPHIBTKC
         ygcVBBnPBUtlC021idl2kro+kJ2U6Z0scO+qGiRQJ4cchDwJyZMk34GtLNWylOOnv7Pz
         kLp9M7DeQmxBaXuNMYcz8vFgE35ek+Z2pPeQTkn8VZSZrt+QhdQ6Z4N1ic69TVoQncnj
         KCqvt6XT2u0+Hu9GAW1ENHpk0ZwtIdbyiHwu3+APVs8ga5pl9axspA04O7HlDQa4r4vW
         odSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406836; x=1797011636;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=JAupdsqBfvXOzSbKhzX5xv70p0LmMKd5gTSFo54dH9SlupnxrUz6RU6PeJqCDpMv0d
         6f35JuXHgqUwz0G1KuYtzNPUGkaMTfoSCxfLsqZam1ZXwtXiWGzW3pOVnAGdQky75TGF
         v3cSaGxtOMH3f95TcjiLgmjGxMTd4iUv7FRuk4fdYrt9D2UuHDe88vypT+eY6U5CM1gG
         C69vsaMFv08IrHHqdmLtfLhCNKFav7CAyEJ270bVDIB+yfyTLtkgxDBvOZ7BkHcOryx4
         +k9ZrUTBqfLJ6lnGym7o9kHx76q2+Zf3LGn1jSSDpXXVbL/yur81O0NyX1c9iFZ1gbTH
         8agQ==
X-Forwarded-Encrypted: i=1; AL+hErHhoJfZAb1e0QJStaUY6lm38caLT16iMxoc8IA9bzSLVSzdC4fWM7v7m3sMKE7Ql7y2QdW/6vPs2Dzt+l4edf9T@lists.infradead.org
X-Gm-Message-State: APuU4Z8nSYrVr2HBGCrzGmO2rONKU7ISsMOeZTEETzV8WBKIXAUHMnYb
	sywTa5+x00ztOjCva3bbi0Bh4Q9F8Qi6IpWGjVzsy4ntwvp0TMOnDaHe
X-Gm-Gg: AZFdTZcMYfa6tO1jLvdiH5r01E/nf72XXUeVU3nxNMQBwXycCVB0J/l2yED+rbxM/yV
	i09TOtdDGZe+SuNszpP5Ha6AefSh0p+cLsEN/F1Rq/STW5JN7qvXZGKyRUZ5zJ0qVBs7zrWeIlw
	2q50I/JxitjFWeYn7T3BzcOFpNL/gUmDiWNqT6qjshiLzI1rtV0jb2o3grnD4tW8WCX1KPQbjsx
	Qz7s1KwbA/HQxT8XXYL/qDLSeG8clwu9hrJCwy6PCBQW2SNFzlZrq3cIRReEB3adcjJmVNs3ITG
	vqrYIG2N1/xkcZOyWiDgjz3KV67QtnD0dmUSfqirhEkwU8EzpkhjCAFw+lmpAjyU4DQ8UDnqFS7
	IlSKSZr9FKXB9eHd4pJALF+fJxb+nVjEA3efSHqrPiQEMXySjmp4+prxGsgEp3ZlwQPDBO6Kl2g
	h8r9UTvAALun9bVObQQ31e21xZahsIk1YhLiwWIrpzKOc3LlNqdabIktKYnEHbwkAm1Bfd+8OHc
	VLKDUv23GMqu6qHP0letSaT0/72iyJBHFqITV7nA8ed6BscbDVc6PUF7zJ1gpRZTcaH1VWHLAjY
	hf6K+trIyKuu6aabUIXeW6UFgtlHh0QVqpDuGP4d4QeJgXQzCsYreMg++y77VUPfkzdG73hrp9k
	K7UtTAIx1u+1CW3vbs3niOhl85CPe
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr52877375e9.27.1796406835797;
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm183643395e9.9.2026.12.04.09.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Message-ID: <0543ee97f468f9f427b77cd33cddfbf7a9425fdc.camel@gmail.com>
Subject: Re: [PATCH v3 3/5] phy: exynos5-usbdrd: support Exynos7885 USB PHY
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Vinod Koul <vkoul@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	 <alim.akhtar@samsung.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, Umer
 Uddin	 <umer.uddin@mentallysanemainliners.org>, Krzysztof Kozlowski	
 <krzysztof.kozlowski@oss.qualcomm.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Date: Fri, 04 Dec 2026 18:53:54 +0100
In-Reply-To: <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
References: <20261125145458.2594179-1-virag.david003@gmail.com>
	 <20261125145458.2594179-4-virag.david003@gmail.com>
	 <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095358_268674_8F78E677 
X-CRM114-Status: GOOD (  22.04  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Paul,

On Thu, 2026-12-03 at 12:58 +0100, Paul Menzel wrote:
> Dear David,
>=20
>=20
> Thank you for your patch.
>=20
> Am 25.11.26 um 15:54 schrieb David Virag:
> > The Exynos7885 SoC has an Exynos USB PHY that theoretically
> > supports
> > USB3 SuperSpeed, but all known devices using it only have USB2 and
> > the
> > vendor driver has USB3 function stubbed out, so we'll only support
> > USB2.
> >=20
> > Apart from this mysterius USB3 capability, it's the closest to
> > Exynos850
>=20
> mysteri*o*us

Woops, will fix.

> [...]
> > +static const struct exynos5_usbdrd_phy_drvdata
> > exynos7885_usbdrd_phy =3D {
> > +=09.phy_cfg=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D phy_cfg_exynos850,
> > +=09.phy_ops=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D &exynos850_usbdrd_phy_ops,
>=20
> `.n_phy_cfg` is missing. Since commit ba6618a1e7c0 ("phy:=20
> exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access"), in=20
> Linus=E2=80=99 tree since v7.4-rc5, the driver creates `n_phy_cfg` PHYs, =
so
> with=20
> this entry it creates none, and `exynos5_usbdrd_phy_xlate()` warns
> and=20
> returns -ENODEV for index 0. The series applies to such a tree
> without a=20
> conflict, so the base used for the Tested-by probably predates that
> commit.
>=20
> On a Samsung Galaxy Tab A 10.1 (2019, Wi-Fi) (SM-T510, Exynos 7904),=20
> next-20261202 with this series and USB enabled like on gta3xllte,
> dwc3=20
> probes without a PHY (trace below). Adding
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .n_phy_cfg=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D ARRA=
Y_SIZE(phy_cfg_exynos850),
>=20
> fixes it: the WARN is gone, and a configfs ACM gadget enumerates on
> the=20
> host at high speed (an interactive shell over ttyACM0 works).
>=20

Ah, right, that goes through the linux-phy tree (vkoul), and the usb
part goes through linux-usb (gregkh) if I understand correctly (and dts
through Krzysztof's tree).
Oh well, I'll have to figure this out. Maybe I'll have to split this
into 3 patchsets, one for the DWC3 binding, one for the PHY stuff, one
for the dts (which might have to wait a cycle).

Maintainers: Please let me know if this is the approach I should take
or something else.

Thanks for pointing this out!

>=20
> [...]
> With the change above feel free to add:
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
>=20
>=20
> Kind regards,
>=20
> Paul
>=20
Thanks

Best regards,
David

