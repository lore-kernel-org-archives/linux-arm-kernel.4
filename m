Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A56606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DaTz2GTY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGGnMz/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HS2mFyJQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=; b=DaTz2GTYPImNCz71yzNy8DMEhr
	eg2yp4ik5YdKkaQMvUEUF17DMW5vB/LehQ3pt8ln8xC2C/jYRUP9cW1lZaJuX1UqFuuVSBecALFqP
	ccp/AgSE5RSL9k1KfExk6fZESVbrJq9fLzMjex5vjg9wCI6AFQvvbxXea6FyTIv6T5GdGbnbDzB7v
	aGf0albQ5I98UwdwYwR+L8N5WDo/LjuMEz76w/CKCr8n06B8tO7fy8B3ucgqCQqr2uParyQ3paZOV
	hldluyc4B8Pr9X+pV/xrw+PAPU9I4V6Ah2Eu1C7BhscGBqRgquzwCwNLpIRlJ10GHNJOMrE5wpzlF
	ZToxAE7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmK7-0000000DOuB-0OIs;
	Wed, 16 Dec 2026 10:33:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmK4-0000000DOth-24gZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:33:25 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7o73805165
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:33:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=; b=aGGnMz/7Yx/d+cq+
	z6xY/cVNfA5mtWOYFDlU6C6KwLamiqlkDEkfTWEkJdffDA/6RQ/w5f2FTC48yobG
	Nh8kSG0GsiAj0xSHxLsg4nXqYlvMTlFi02Cp1N8QAcRClYEArxSDpX5CiOdUX7Hz
	oEx9673U3XcKHyXCmWq/HM5s9+7G1oCTtfPlE5419vJQbC9Gj2qPDXucNmO31Tf1
	8ugWp49viErLOy7g51M+rzwEvAwjEK5tBHyzAgCkCTWmpovC5k3l0oNvxjWD9m48
	mRHG4Ilk5cKlMeGkukEPsAZIhC9hOsFQHFtGkaV2UVFXO094N7kboCKrAqvaRGLV
	I7UEHg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs24cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:33:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e6eed6e76so43499791cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 02:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417202; x=1798022002; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=;
        b=HS2mFyJQmwxavuK2MHTDOFb5hbViq91fQ/8o8LiRt2PxmB3VhH0OUT969zNVOkLUtR
         q1EGObu/8+nP9utYhBTddQAhEEFpB/6W/3P3gBaGle9gJWPBTEp3AZ54wxTSx49QxqHl
         2UsNdFORvWF3GcnFLHLDJ3f8U/SwPHmjy1476VIFJZvuCgLqFUWBrNqHGnNXqjLKGpC3
         /Rf1pGFFMhfvISRnTa8yLjcvUhO52Ew821gk8kY2375rwp+CSl/3OGVeU4ctiq5cxWnW
         taRBDDhLGvG5giPuMuWEPYl9mRPdQfm47zl8fiVi0Hr69tQH4VeCXYY37BtuUnEucx5l
         5JrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417202; x=1798022002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=;
        b=nH36dKBsAu4dG3RVRLkaH17Kvj0XkErxz3vnh926gqvGzDWsQwl2udWC4Dk6W84b1B
         8VJ/4RY1itGwS7k4aUc0OtNISAB+agjp5r52hdD+aX3/APbqkWKnhvJjUnwMv/ox5jyw
         ipaw3ehbptSySqnMLmEFuZlS5SXl5gp5Bd+CnIWlXbmQCHUD/nRFWCfd5qqgTJmlt6Gh
         LDd7RWKSjyTGYrdRuMhEz1enFXNZ4ssBzWZr/nG/52UDlO9z+F6oXYXJjLZ0pSCYL0m7
         jvO2LmcIRbAAY70eMpPB2Y/YHABxgKzjAEVYp2j6abYGz3Bi9/QMevRO1u75cNM/C0aj
         f/tA==
X-Forwarded-Encrypted: i=1; AL+hErENc7w/L4yB2bxNcMDyiq2sqmn5TGBXXclTuLBAN6eiN8uwQKQtGRKK1DAEcxIuY7ywcdG0FlAzV8g5DNNKK3mT@lists.infradead.org
X-Gm-Message-State: AB4q+uFexMDPInUsfNuZwLZNbImGqISHG7bp3a1z53IYAXalNNYg3yue
	4BkZ60TyI7te1YriNXCDYQayIA2jlRbhr2Sj1lt5C9R5SAWc6SBXk6kMLehqGVtoT/SHF8OgrJo
	o/kIMTQRQ7sz9cuTVhD92+F6hLo/U3+TMb9/r93QwjPbkMI5zanxXjp2pYrW8K+A9TOLUgtv8rt
	fxIw==
X-Gm-Gg: AZFdTZeM3gWtCEuWooqUX59iUGfA/SkzlOoabgK7DmGNTSKglVS1MzPByvZsmE8/7K0
	aR/7K7ufoZWxQQbnCVjLkNKsP8Ag9xNqFrs+rxkm65oOAignS4XQROqTTvL4l2i1fCAfPP8Mn3Y
	IZCfWVgAV9XQUM8aj/v6ax75GDj/LypRwsQvXMxfxBOgOPcCFB59VWUFyScdIzl5CHUsUn+45SJ
	nrT6V1V8GqUcm1jAgL3uEY1LtmcgrGpu0PQeHv+kMFnckFgocZfpt+rT5wbP297JiU082nQKoZ2
	f06+e68ZobQ3bGVFVwSFGFwDonstM+6cmXaPO5zaSk8WdgdV2PrBY72ypKieURl9smsYLdH1gJd
	2z5PwyUviGcbaeLdAX69UgDYdZs1cYgQ4ZYFxaq3g6lYXFSFbPhDci8cEoUsOfRTkXpCbhQECl7
	+QCyWop7r3VWtmqkCvvqR8fMnWsQGN57QL51JlKOqvS0moegOyLy9Uom4DSM/Y7tcKyR5VTtlw
X-Received: by 2002:a05:622a:8d0c:b0:560:2f18:63bc with SMTP id d75a77b69052e-5603dd8d066mr30829781cf.16.1797417202054;
        Wed, 16 Dec 2026 02:33:22 -0800 (PST)
X-Received: by 2002:a05:622a:8d0c:b0:560:2f18:63bc with SMTP id d75a77b69052e-5603dd8d066mr30829511cf.16.1797417201452;
        Wed, 16 Dec 2026 02:33:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm5554541fa.27.2026.12.16.02.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:33:20 -0800 (PST)
Date: Wed, 16 Dec 2026 12:33:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
Message-ID: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2268f2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=T1PPwgBEAM3PEUEDE-oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: s1KEsCa-1RKJjdowc4J4LmmrHb6Vms0E
X-Proofpoint-GUID: s1KEsCa-1RKJjdowc4J4LmmrHb6Vms0E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfXwli8AGH8SpNm
 TERWQLIssaynAJVQaWbL07A6YjNHt42kBKTBfYnJABWUCck3huCzGFYIwlNzxUSGowshW9aedjl
 7S7DUyK65vd+nkBm0wcs/iSfXj4mV/E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfXz+memEuoSjdf
 JyWq+mpliPQKnXI+R8HWco+nk6mVKHlSNT0+5Ed6Q1vgiWtyUJODokoYYNpzW+dmGdoCrsP/PHH
 fq0yoSQ4DEzk0S/3Zxb+MN2pv8dIQQYpDjtVw0873q8ttIXiT4ePTs12kFzcHGpR3OokIpEKvyU
 kwYYk7tgy/rUZ44V1XCGLGIEeqmgNE7VSDa25sXWtt57YMhHljuwqg4LC0Lj1ZQ2ZqwYvUZByof
 3DN1coQTbH81S2PwyVSdHMaHw6aozM1XPt0qRThvUqyE0LGOuZ0Lpa5EYwtlUDjN2PfN3PLoGYH
 YKbmW7GXa8Ly3Omurs0oI8GUsT38G+dgw1WFjy0OqBdvkSPx+ixh6vxJQ5GV64VS601BU8kVmnv
 YQ334yRPLB0BgU3+876jhqtie58VS11YjLDhRunU/R+U3m04bqngBx7H9gjwtscs5lrAgYypBaD
 Er8PUgYTTfkt+Q9stSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023324_657796_69FCEB42 
X-CRM114-Status: GOOD (  39.33  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> > On 12/16/26 10:03 AM, Luca Weiss wrote:
> >> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
> >>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
> >>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
> >>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
> >>>>>
> >>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
> >>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
> >
> > [...]
> >
> >
> >>>> @Dmitry: I still need to try your suggestion... didn't have much time
> >>>> for this platform lately :(
> >>>
> >>> Quick self-update: tried with this diff that I made a while ago and it
> >>> works much much better! When starting up kmscube there's still a hang
> >>> but after it works.
> >> 
> >> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> >> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> >> that's the parent) is what's making it work (with that initial hang, but
> >> still)!
> >> 
> >> Dmitry, any clue what a proper fix would be?
> >
> > oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> > gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Could you please try the following patch? If it fixes an issue for you,
I'll include it in v2.

From 41b43ccdd678687cd10a773c1c929c002fb1744f Mon Sep 17 00:00:00 2001
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 06:37:05 +0200
Subject: [PATCH] clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at
 probe

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. MSM8226
has no GX GDSC and is left alone.

Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until late_initcall_sync")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..c6aa7da577d7 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				       struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}
-- 
2.47.3


-- 
With best wishes
Dmitry

