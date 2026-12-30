Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A161606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 18:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1MwrQqmg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBYoQsct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=; b=1MwrQqmgs3S5wJ
	ZMXtXi56OLNc4FvNvb71A09UH1gJo/ZdtJz1mVf9a9V+pfzAW02EKpu3Dp3twOFODWShgvEbJPCPV
	Rk/ufBevcxv32w3kjIq8712c6ecEeStMecatAXnQjbR0KOkV4+qQrAJuYQZhsGT0DLUcSD/xPmn9V
	MQu0dczNB88Zbc3OusyYlM42xu/2bp1TzPDOz6i87UMCFu2nZNQtyrhQzvu8xgeZ8pSqYLxgxcU8B
	Gw0SDvSdKxySTVvrtwQgIvXvr9B94kanWRYgqiFh6HJuh6y18cGUOlYPkMWJ1j2RjxbV6zLGgFFiC
	jKN5KMB9aCDnNUhYkuOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiy91-00000006Cls-28XE;
	Wed, 30 Dec 2026 18:11:27 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiy8z-00000006ClM-0BsB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 18:11:26 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-680ce67bfaaso5240203d50.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 10:11:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654283; cv=none;
        d=google.com; s=arc-20260327;
        b=A7Q0MVt10osP3EY8E3ab4B4OtKWlxNuqWNPn9AaOvcyU1CYoAwq214yhx6qBqB9bUe
         D60O9t/d8BZi/f7b1Gca+cuf52HhMFsnnx7uGbzkDLOjwSSkGi6BDRxZXk7Yv3gpJVOU
         InsVX6+bxNRPAJemnOmK01OnC7JKxTgYn4oz1FspBu/L2lcTu1+l+VG3yasilSFTSU8e
         D3QbJjXc2hFxWoG25yUsyCuxEgY8+fXMPoKA+2BColKejrFZReQTuy0RfRm3bT/NH+6M
         5/1msowoUWZTbCgNMEuTCdXXV+xMCyerDlfvwctbEc0DL/i99w2UcXxaqP4bfIvCNsxi
         Avwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        fh=3vFHx5ccPdRyRWPKwzS9u7vJ6z7Yc5u5y4St7UOZx/A=;
        b=Vb9TKekHKxhhdDsUUO3g1qQ509hxp66IsAClCua0zivwPRMMhUx+QNy76ortXC1bAt
         gIir09Jf0f7YI8WgmFD5PbYHKA9yIIMDRnEfmy71vneLTFqpe5i/ykxlL3oeWoLMuEnh
         Ug26uwvREoa9T+SlEJFoUth6sgbmAuhes4AW6/j3xK6B8ulzVMk3k2XZUntz79UrIjB3
         oqyhLiAjW6yXYdJrHeXivmJPi3lIc0Q0LWXkdGfgdd/PYzUOOIYtXk/6Llj4r/ZZHovt
         SCz7mKlClhMRK50JkgbHcN1aRdqbaX8mWjVGVhRAU2xgUrR+YVRgebTYokJ2g8Kv5hZK
         0ilA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654283; x=1799259083; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=zBYoQsctclEAVq7HJg5RLk8v0wJ1xtU+UZf9HT2Ho4N5AInHWEWTKQcyfDUWvUwgET
         ixpx/IdaOCL88HwHOHo7qSpokpzpbWwyvT75oC1Ne2heCSjR4cPVMCzPSbvxVFNW5B6E
         hPLxdk1i+roxFYqk2Zm8n/grx1XCvHsRqh76neYkhLE7r9kT4nNa6IYjArQdJwx4eYz7
         7uYsEKfSzOLsawYjWR3DUE7b8TSpKUavZoT6RJ1JBuiWs9HklIc5zinnewmvqBMLzIN9
         J3IHqwhGKxiCg2mVV0LpqdHKJgCq+q2lYQsgUCguNGBpR5TIqAtu8siR+VFbGTlL2m8H
         7GYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654283; x=1799259083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=Kt/ikFGd3/2QS5E/4y1ZTC2hghXwfx6hpFzazekvzm/lCiKLWVuZrK9sAogMbyHEaI
         RUQkTFevoRPCo2ad66+kJL3dzSg7UXZPKkC61bjAHSe32gIw+mBNcLmkN0dZVz73o2ml
         A3fiGH+yK5Ql5eUmL6lQ/2ItMdlPIUYctYWAbidCIhmS0Ena/lpVu6RMKmQpSiiOS/OP
         LVy7ddSgo+6IyMgEI5Bj4xIxpwjjeJPU8AKRd/RpZDRRniaFt9gTRlGjmZhAlnIUKREl
         XFOJ7DqvaYlllit3Yf0IdPt2yOrBS/MKZRycvjWPGcimGjXBnZ/l6jkR009wA534v8Un
         UcOw==
X-Forwarded-Encrypted: i=1; AL+hErHC/43Vj0nViMjS/tl3KSKV8ZOGeJD7MbUqCh8m0RisxNNA1y4k4giGfHn1YbRucNraWuOh+Bay9/t3HfMbRyuR@lists.infradead.org
X-Gm-Message-State: AB4q+uFkxz/T87DJA9SyhAl2JCocuLn5/9Sh+CubsdSWqenK2nE/3DMn
	8SoznNOdIUUgfMEvGptZhQbd9CQ+h8OswwbtR+Hbh4C3QBh33jqaUT5WotPYAGmpeMadsM5w3RI
	hAxzuZMFYJr99dbf18CTcc5d74rLr8rI=
X-Gm-Gg: AZFdTZdwVj3aW4koNHekWcLOr2s0TDMq7sSR8FrE/MK1gaNokk3O/evDqkw8Nym4fRW
	6inYxG4yJaXOoLSynYOWQ2edXmgJ/xFKzcnOPa5EnJ28v9SS8W4QkVU2UAiqjVx3jO9Or9qPZbK
	0U4j75sUmf2fE6kGz+lD/zcUsCUTez6Oz6S0H8gNeBUQfxOw9sgkcJOu8GcHB8bic9LUrzr/Swy
	0PLyki8SUxHLcEHv/Qptjf4V30oSdiRGyVBp1mhSEI3dET+C+4/IEPPTB5C/PjEvm5/KEdC5d7W
	8zh7tCq6TeEIL/IyP+UA22PafW80Wtp2EC/vJ+iMhCegbKPQ3I+zziX3N6o/e7+mp+Ko64WpmJr
	MgdEc2darjUDoxjPQ9Egne7RpweEGQJYBwMLW5HffAze3+oPBKySmPS+Yh1fUvPKsFrjnexKJ8n
	J51ydmxPPknNxTIyyvaVNh9zjitbrcajgUD8io61IzrgzB+ik=
X-Received: by 2002:a05:690e:1c07:b0:682:240a:7680 with SMTP id
 956f58d0204a3-682240a7c71mr6858871d50.35.1798654282991; Wed, 30 Dec 2026
 10:11:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com> <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
In-Reply-To: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Wed, 30 Dec 2026 10:11:10 -0800
X-Gm-Features: Aa3M54q54u8IdquEAV_XJv_I3-ngCJaZZfxuDBiLXWD9B_Pndk1th1VdwfhGKAo
Message-ID: <CAPaKu7RYGtvyYGxg6kLhYvLS8THq7b44RqJNcKnS_wJpE_ZW7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_101125_121110_4D91A28C 
X-CRM114-Status: GOOD (  24.14  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 7:27=E2=80=AFPM Yijie Yang <yijie.yang@oss.qualcomm=
.com> wrote:
>
>
>
> On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> > When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
>
> The code doesn't check EL2; the condition is "DSP has iommus and
> firmware lacks GET_RSCTABLE".
When in EL2, kernel manages iommu. But yeah, I will drop the EL2
reference and improve the commit message.

>
> > choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> >
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
> >   1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-qcom.c
> > index 583bd58fc7b5c..3a743ce3d89ce 100644
> > --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_=
of_match[] __maybe_unused =3D {
> >       { }
> >   };
> >
> > +static const struct of_device_id qcom_smmu_pas_client_of_match[] __may=
be_unused =3D {
> > +     { .compatible =3D "qcom,x1e80100-adsp-pas" },
> > +     { .compatible =3D "qcom,x1e80100-cdsp-pas" },
> > +     { }
> > +};
> > +
> >   static const char * const qcom_smmu_500_tlbival_errata[] =3D {
> >       "qcom,eliza-smmu-500",
> >       "qcom,glymur-smmu-500",
> > @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_=
device *smmu, int idx)
> >
> >   static int qcom_smmu_def_domain_type(struct device *dev)
> >   {
> > -     const struct of_device_id *match =3D
> > -             of_match_device(qcom_smmu_client_of_match, dev);
> > +     if (of_match_device(qcom_smmu_client_of_match, dev))
> > +             return IOMMU_DOMAIN_IDENTITY;
> > +
> > +     if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> > +         !qcom_scm_is_pas_get_rsc_table_available())
>
> Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
> from patch 1? If it's probe ordering, please add a comment.
Also that this driver checks qcom_scm_is_available instead of
qcom_pas_is_available. I will add a comment on both points.


>
> > +             return IOMMU_DOMAIN_IDENTITY;
> >
> > -     return match ? IOMMU_DOMAIN_IDENTITY : 0;
> > +     return 0;
> >   }
> >
> >   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> >
>
> --
> Best Regards,
> Yijie
>

