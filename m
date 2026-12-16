Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4400606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1puzuTA5;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=rHUcn9h2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=; b=1puzuTA5OnPzij
	o3JpNR3lUVJjCo01oS24eQKgEriGu0rPESmBn4aOpvMGGZT68QN8qCtHgdH/k215JCPEeP6F4IiVo
	UtBAnfwfzNJFPv/kI1yKMIR8XopRxil4/JTJYSUFWkZEr5OI5C6nXwjjl8dKVaSkXbZl5x1Xll2o0
	PqPM5OzmxvBSlRv/n1pdxeAoVW6rtyxT+BzxEiq+pT1z6/IVPJS1rCgKEM6zUrilFMptm9K21H4CR
	GE5DiArymqTjG/Jz7CH4eV/DstAXiG1D4cDS57Cltg1iJ9aA2tVSmUZunEcljj4YHJaXAxo7lMql9
	rWSbvnlY704vWPmWIBDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmtK-0000000DVmW-1eqF;
	Wed, 16 Dec 2026 11:09:50 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmtG-0000000DVm3-48ua
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:09:48 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3688210a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797419385; x=1798024185; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=rHUcn9h29HkDbK/etblzVfxTRuzUYAMHOcUnhVjEY6+H5yinW1yf681Wgjt/wxqsT5
         poNjCGA+Pb2cWfaBoWDOKyCPJ4MAAivMXMqDvXCuHccGG9/R32z/ZcQ3o7GYd1ZIhOC3
         A+cNwPck6wUOLX2fDDbMt/4dUvYIWYL9RxuGNqibZ7Ao1Lbf7ArgFpK8qg9R9EpVMFc5
         eIP9y2T57sbXS0ao742RfWHGjSZfRNOmHn8HPfeypJ0RptMzBhEep6FU0hC1HDOrdvwD
         Pyjzw+2GTkJAPgH2WuMttkUpkwnWV9zb/5yHx+Qxpyjg4YKl7/NiGyyMwsFag0U77xJN
         CNcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419385; x=1798024185;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zt8dcbplEGesO6Q17NaBhcGJh6kMaYEaEcUYJVUHqc=;
        b=iyIlYFs0dh1zimTuugzSwem22jndJpv2wSKIaU8tMUooz0O4F+iz+UP2Db4bTGWy0d
         S3HJ9EBTzILUFimNCH8eHAfBeXa+ldlMFQn+swB6AtEUPBdzE2WMYHJTNRl4vGMMCATT
         tHHwCJpeh3iVOiw9oXYho0gF1Bp550O0MWML7jzaWrATmP94dtesiEHx4aoVBcWqL0F7
         q+temySXI2wZ6j7oRovu8H8Tv+xeVF/w9zGVTR6P3tvr1ijtfbwhjP0+U4e/LlXXmMxd
         xgt4RuPdGrfab5HMdUq1WG26EdkvYh6iLO7B1h9ELp4j5PgteJAoO2jk1BcFp++flUE1
         wqcw==
X-Forwarded-Encrypted: i=1; AL+hErH8llyu9LcT91QP9EwDrv8L1vEpRo/VdU1KS8upMxj5xmFHWM5x9slk5DnpWUV8E/2C/bVaiMiY/u3qoPrDxAam@lists.infradead.org
X-Gm-Message-State: AB4q+uFJNDkW8F0+tLJBbnGEd9tUKBYEsRx6LlgS4GlIXx5hmzX7L04Q
	QVZbNJjixh6fvz1tWFECyfZGDuocVcpB6EDL6+6gCvs/2eae/adNBeDV+VS92szF1yM=
X-Gm-Gg: AZFdTZd4Bp1Skz/XydRcTzB2UOWgwMuqGMbrDtQ9MAc2/IR4NqtmCijPy0gEa/TnPV8
	LzF5f98Ha6RpvGJ3zB3PCYix3J7k2dwYkG8EejrIWJlSv62H3v1DGKCDwe+opaYxQ9bVhQUsr7e
	urz0FfNC+MR8VrU7qP77oePSNm9qpl1GayH1kpXibsd3igju+SjMe0WXGDvDS5MN6esG8SlPy93
	O5PE7pCRAGPho2lvQ0Xz73i7z7EABApWVaX9/JA/ZlNlLdewEF7BCXf2tR0XWNIJn13veGkHOlp
	ARKGgSFr+bXk3hcSATyrZSSLN78654T0T1tV3nde3EqnpiPdfZLsk9vHqn3os4BoJAJBNTkgT6g
	hIoKFd919TQnVg4hs4qBW+WZddqwg0DKcKNtBR5bXZKpa4tTRH7Y930rLN6+23PEuG04+U99H7M
	brsZ8WZVC4p0a7MOA1bq9V8gDY6yQqDn+xQqe5SPmSnXsl5MBQlxj+kJvTmXGLjEYhbh0OQhqTg
	qVsQJSY8H5GtCEr6q8pZSu9U0aPftx8F3eU/KucsbnRZuwTnmdc2VdLIHoLdRMlt0coJQWLA/sT
	GtxckOqaWBtKyEkJW9QMgytFyriWqbTuoXmutoFBPQw1ce9dn/neoN6RitJHA4ICYPSOtTlxnZn
	n8qVPgrBwhx6J0zoshLI=
X-Received: by 2002:a17:907:c715:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c5674ea2305mr146750266b.17.1797419384858;
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68586366b.49.2026.12.16.03.09.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:09:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 12:09:43 +0100
Message-Id: <DNM3ZTR3HK9G.3SRKJ78R2HWI2@fairphone.com>
Cc: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Joerg
 Roedel (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com> <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com> <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030947_126247_F8E0C9B5 
X-CRM114-Status: GOOD (  38.97  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 11:33 AM CET, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>=20
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> > On 12/16/26 10:03 AM, Luca Weiss wrote:
>> >> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> >>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> >>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> >>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>> >>>>>
>> >>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by displa=
y, GPU,
>> >>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SM=
MU v1
>> >
>> > [...]
>> >
>> >
>> >>>> @Dmitry: I still need to try your suggestion... didn't have much ti=
me
>> >>>> for this platform lately :(
>> >>>
>> >>> Quick self-update: tried with this diff that I made a while ago and =
it
>> >>> works much much better! When starting up kmscube there's still a han=
g
>> >>> but after it works.
>> >>=20
>> >> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
=3D
>> >> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> >> that's the parent) is what's making it work (with that initial hang, =
but
>> >> still)!
>> >>=20
>> >> Dmitry, any clue what a proper fix would be?
>> >
>> > oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> > gdsc vote on that (also on a4xx, but not on a5xx onwards)
>>=20
>> gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
>> Dmitry's patches, so it should already be on when required.
>>=20
>> And oxilicx has set the parent to oxili(gx), so that one should also be
>> on then.
>>=20
>> Then I'm thinking about gdsc flags but I don't see any reference in
>> downstream to any flag that should be different. I think I've seen
>> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
>> sure...
>
> Could you please try the following patch? If it fixes an issue for you,
> I'll include it in v2.
>
> From 41b43ccdd678687cd10a773c1c929c002fb1744f Mon Sep 17 00:00:00 2001
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Date: Wed, 16 Dec 2026 06:37:05 +0200
> Subject: [PATCH] clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC a=
t
>  probe
>
> On msm8974 the GPU never initialises: the first hw_init already times
> out waiting for the ringbuffer to drain ("rptr/wptr =3D F8/12") and fails
> with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
> fail the same way.
>
> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off. The core does not run from that state; it needs GX to have been
> collapsed once. Downstream gets this as a side effect: KGSL drops both
> rails at the end of its one-time init, before the first real start.
> Upstream used to get it from genpd powering off unused domains at late
> init, but since that was deferred to ->sync_state(), genpd keeps GX on,
> and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.
>
> Collapse OXILICX and GX at probe, before the GDSCs are registered, so
> that the first GPU power-up starts from a power-collapsed GX. MSM8226
> has no GX GDSC and is left alone.

Yes, this really seems to work for me!!

No GDSC hack needed anymore, so GPU works at all, and there's no initial
GPU hang every time kmscube is started.

Also tried now to start Phosh UI and it works nicely :)

Regards
Luca

>
> Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until la=
te_initcall_sync")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8=
974.c
> index f2e802cf6afc..c6aa7da577d7 100644
> --- a/drivers/clk/qcom/mmcc-msm8974.c
> +++ b/drivers/clk/qcom/mmcc-msm8974.c
> @@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
>  	cpp_clk_src.freq_tbl =3D ftbl_camss_vfe_cpp_clk_msm8226;
>  }
> =20
> +#define GDSC_PWR_ON		BIT(31)
> +#define GDSC_SW_COLLAPSE	BIT(0)
> +
> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap=
 *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPS=
E);
> +	ret =3D regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
> +}
> +
>  static int mmcc_msm8974_probe(struct platform_device *pdev)
>  {
>  	struct regmap *regmap;
> @@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_devi=
ce *pdev)
>  	if (desc =3D=3D &mmcc_msm8974_desc) {
>  		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
>  		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
> +
> +		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
> +		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
>  	} else {
>  		msm8226_clock_override();
>  	}



