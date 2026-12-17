Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215C0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPVS3uKq;
	dkim=pass (2048-bit key) header.d=ndufresne-ca.20260707.gappssmtp.com header.i=@ndufresne-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6ds76xa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=; b=uPVS3uKqBk+v4VG/fQ5ptdt4I1
	a7qE7UQrc3bL5Cdl5MS/ghsdhIGBkfq+xJ3z80L+GgTHVblXVSsRyhBGGhOaXRUvh64y5FDpuOFJc
	qKCWXmDi/aNNSxCO/0LDmhCbub9ZVj6jd7xLV33eZuAEc7TQCQmx24J8kgBoc7nPbaQmvorNgjpqY
	DtXjKtkqPi1SNn1rDTSbt1SAJV0q4D6sIvtKaM5dLWGvDEvDdwogTpk7u5wj3jhz3OhxqM9kuyKcD
	GXgLcf18MzUAMN5Z2ySoDVmPDK/59hd1i2cnnrjlHFFcoXC8YiCZLtAN0MyI9wc2+sS4Dhr5Z/wrM
	SabNtCZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIU7-00000000PKN-47xs;
	Thu, 17 Dec 2026 20:53:56 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIU5-00000000PJY-2JBy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:53:54 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-56030093250so18564131cf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ndufresne-ca.20260707.gappssmtp.com; s=20260707; t=1797540831; x=1798145631; darn=lists.infradead.org;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=;
        b=k6ds76xa6TDHsnZNJkxLuVA1M3jurfT+ZpSm/+QgLMjPdrCvgZHGjwVEj8yLQisWrq
         k1V5C9F77Z5EV4dBDS1RHhZqS4m2dfphpMDFa1qo2bLbJLF5QTguOavuS9VWNx8O2B9q
         61/RgjvGvR2NYcfhgUMDyGKJlMPW0M9U3pUHDtpz40oNqxAsjX/onS3Vn/+NAAUDqOb0
         r3d0EzsZrCNJNIZ5KFeJbdD2Gp6+qY7XrWOGt9Z6sqVwAoMMKr4GjFM7rbbifeoLE4XZ
         WhV/8kYyIW7abkaHCbnN5pFOeHdSazhWG5iKl34ecpy/uVELhnm868Hdvzf3+bjdL4Ch
         4S4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540831; x=1798145631;
        h=mime-version:user-agent:content-type:autocrypt:references
         :in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mExA4/2rzNIBfK8DjNSZU2COS8sJTj6GHJBOYZ7tGb0=;
        b=yG0V7ml235RWq7l854ZIXqIW2BHWAQqEdCI9s+TP7aM6W0Wqs/mkx+z6I8/PHwqgKZ
         WMwVJr16ucZLmf22pINTciopb/ckDy2MRhUnk79PcLjSANqcboxNjZInvMKZrNq4/48G
         XneoK6j4XBkD6FmyBSNGSG6pG5EFoUepTElzS05OZRNNVOG+yuukg6Sc4n5JZfC8Lvxq
         ypS2tIA8qdhfTBT6kAE23Yx3WgHakNlT1Wq0DN8O9ZA0ScMNsMiMbvYiELap+i9U8Gmz
         eAuDuWglQnHcSljlpbkTWw9uUwtHmu/5Kk57YQ7ZZxjYd9SBDoKLZiQkalxb1pYMFNw6
         98Rg==
X-Forwarded-Encrypted: i=1; AL+hErFFUEcnpENIpy9ETk0OsJkFAxRC+n/hWvLRJy7inf1kdPrMvCspqcXNrOZRsEDpA9SA9H1hRko77NzKYrfXJ3R6@lists.infradead.org
X-Gm-Message-State: AB4q+uEjdOP3xGyUwz9sy6H8gKBBX9Y89x3vFWYBgwZLZIOTi5b66Ucv
	7dG4ZANR7j0NZ7NJikdJ6CFZ7JDhzMQ7wpVCyjNdFY87I1Z+Ns9dw2gZOhMKosQqUCo=
X-Gm-Gg: AZFdTZc3M8J+QJhoNCPsY1oA28jDHJ3nOpjCyky5ovCMX6z9GvPXbTU2u0gWBMZrpJD
	HbNcky4LuNktcHA3pMJXeTPZQ5palad7sis3M7zBN8VWdakx4DF0W+mcmguvzRnkUtAERm1MHfj
	JI4AwW75xZ4Rr7FeGVxM4HlzSi9M3fLhNizwZMQ9ipaALmFOKFaE0jGpoR6PCSJIuAo2j/AtXla
	woSesrOXCufYllV/zAHlH7AfBpODLX/VjAiuWXyUslTSp24RKOgNldeGjfqUj7wTSc6zkVK7rRj
	I7hYABE/DJprkVRKsb07Z8N9QI0f5oNzORQTaFlk+Chtm5mvQEJSraiVpWpfwnYmuEL0n4TA9WA
	YCr+UsJgcVk1Pw8Uze7Pm4G+ZJDu1hsxrHKknsh0zTAqwWEKZlnl//23kcnnmlUmENCZpW7QGCZ
	kghsJnEfJaaYdinX/wtQG6zjWnOpkbInkiW3Vu4btBtlEk612jLsSlKRdmKQZ4TDPoG07HfKWjb
	Mpt4GbhbQ4K5KhI9leRWfR5ywAu0YDWWyGUC2GpLJIEcvVmDI6WWJTbJ2LLwEK2iv1Lvu/i5meU
	SV7jnE/O4wTPgm6AsPz/H0C6w+MWadUKWMF13YzjtY31bIMZ24q74A6l9TdEB/967XJHTe7xbKj
	jUw==
X-Received: by 2002:ac8:5e10:0:b0:560:32a4:1c65 with SMTP id d75a77b69052e-56050a34fb9mr52695511cf.33.1797540831361;
        Thu, 17 Dec 2026 12:53:51 -0800 (PST)
Received: from ?IPv6:2606:6d00:11:46a9::c07? ([2606:6d00:11:46a9::c07])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm53703821cf.2.2026.12.17.12.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:53:50 -0800 (PST)
Message-ID: <799392220c098f40d69b8a594ee1e3fa01b2737d.camel@ndufresne.ca>
Subject: Re: [PATCH 00/13] RK3568 NPU support for the rocket accelerator
 (RFC v6)
From: Nicolas Dufresne <nicolas@ndufresne.ca>
To: MidG971 <midgy971@gmail.com>, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, 	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 	chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com
Date: Thu, 17 Dec 2026 15:53:48 -0500
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
Autocrypt: addr=nicolas@ndufresne.ca; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-L470+pCzWX9NLDYI6fSu"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_125353_658167_2ED08277 
X-CRM114-Status: GOOD (  23.86  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-L470+pCzWX9NLDYI6fSu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mercredi 16 d=C3=A9cembre 2026 =C3=A0 09:11 +0100, MidG971 a =C3=A9crit=
=C2=A0:
> From: Midgy BALON <midgy971@gmail.com>
>=20
> RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
> addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
> onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).
>=20
> Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) =
so
> each maintainer can pick theirs; happy to split into separate series if
> preferred.
>=20
> Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

Versioning should go in the [], so [PATCH v5 00/13]. None of the tooling
will figure-out. Also, is this really an RFC at this point?

Nicolas

>=20
> - All split subject lines rejoined; checkpatch --strict clean.
> - 08 (was 04): reset-before-detach comment shortened; carries
>   Reviewed-by: Chaoyi Chen.
> - 09 (was 05): the attached IOMMU domain is tracked via a refcounted
>   struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
>   with the kref taken after a successful iommu_attach_group() and
>   dropped right after every iommu_detach_group() (domain switch, timeout
>   reset, core fini), clearing the pointer at the same time including the
>   error path.  This fixes a use-after-free when a client closes its DRM
>   fd while its domain is still attached to a core (sashiko Critical),
>   and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
> - 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
>   struct rocket_device (refcounted with the DRM device) instead of the
>   devm-allocated cores array, fixing a UAF on unbind while an fd is open.
> - 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
>   holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
> - 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
>   entirely; the compute clock rate is left to DT assigned-clocks and
>   later devfreq, and the NPU works correctly at the assigned 200 MHz.
> - 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
>   Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
>   assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
>   regulator-enable-ramp-delay; sram-supply and duplicate &power override
>   removed (RK3568 has no NPU SRAM rail).
> - 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
>   walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
>   PA, so only the page-table allocation is constrained: GFP_DMA32 with
>   the 40-bit DMA mask kept.  Matched on the IOMMU node's own
>   "rockchip,rk3568-iommu" compatible (covers RK3566 too).
> - 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
>   patches folded from his Armbian work (confirmed by him); 12 keeps
>   him as author.
> - 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
>   once in probe.
>=20
> Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=3D1,
> MobileNetV1 int8 top1 match class 550, maxdiff=3D1, exact=3D99.2%, ~129 m=
s NPU
> vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.
>=20
> Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
> reviewed, modified and verified by the author on a ROCK 3B board; the
> submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
> changes are Jiaxing Hu's own work (Armbian build PR #11860).
>=20
> Jiaxing Hu (1):
>       accel: rocket: Return the error when a job of a submit fails
>=20
> Midgy BALON (12):
>       the remaining 12 patches (see shortlog below)
>=20
>  .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
>  arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
>  drivers/accel/rocket/rocket_core.c                 | 16 ++++-
>  drivers/accel/rocket/rocket_core.h                 | 22 +++++++
>  drivers/accel/rocket/rocket_device.c               | 17 ++---
>  drivers/accel/rocket/rocket_device.h               |  4 +-
>  drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
>  drivers/accel/rocket/rocket_drv.h                  |  6 ++
>  drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
>  drivers/accel/rocket/rocket_job.c                  | 72 ++++++++++++++++=
+-----
>  drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
>  12 files changed, 258 insertions(+), 34 deletions(-)
> Midgy BALON (ceab4147f):
>       iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
> Jiaxing Hu (dbb7275a7):
>       accel: rocket: Return the error when a job of a submit fails
> Midgy BALON (ed19f4456):
>       accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
> Midgy BALON (ff68c16cc):
>       accel: rocket: Count the RK3568 command stream in single entries
> Midgy BALON (c1ed03bd8):
>       accel: rocket: Keep the IOMMU domain attached across jobs
> Midgy BALON (3287c91aa):
>       accel: rocket: Reset the NPU before detaching the IOMMU on timeout
> Midgy BALON (097f1717d):
>       accel: rocket: Add RK3568 SoC support
> Midgy BALON (daacac5f6):
>       accel: rocket: Derive DMA width and core count from match data
> Midgy BALON (635fd3ada):
>       accel: rocket: Introduce per-SoC rocket_soc_data
> Midgy BALON (56a11a27f):
>       arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for t=
he NPU MMU
> Midgy BALON (90c7c7285):
>       arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
> Midgy BALON (4b1d74b49):
>       arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
> Midgy BALON (30ffe6f2d):
>       dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
>=20
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

--=-L470+pCzWX9NLDYI6fSu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCayRL3AAKCRDZQZRRKWBy
9JGIAQDSKNzEIUcCciks/VlXLAJmhQJWf8VCR5DFSr4Xb8noaAEAzZBwMwzCH0lW
/4kiGbjM+//bXAdD69YcHvNtpB3oowI=
=PXI1
-----END PGP SIGNATURE-----

--=-L470+pCzWX9NLDYI6fSu--

