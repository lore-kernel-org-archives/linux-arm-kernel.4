Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD14606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dil+8EUV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fqtOuacO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=; b=dil+8EUV/8hHvn
	Ec1+sdjWFdx8ctRmk7nadVumREv9HJdqKBTsb9cwlBxNqgVBMLezDYDAQaLSC8LWrmSMsX3OLFe6p
	v9hfUoNsJFTpJ3iOGLD/0M37hs70frtyrSUBS/fuBpUZK0x6UzxekUvPnK5aN6uZLjsr4yhz+oH5M
	9a85xU1j4udvRXdqsG/dmTUKLLZrfJjRNgsSAyjGB3Ke4ColdxTsf3f3nXD+KKnPC62/tKncSCE+n
	s6lK2tlqchnY3G9jj+Qyr+bJ6f8Rr83eIa2pQDOYFfLdckIG7Z+nYdAvnOJpAqNV+MhLV2tEVWX/Z
	hv5/Pj4/Z7ppwft7qWDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUJ6-0000000B02V-2vap;
	Tue, 15 Dec 2026 15:19:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUIr-0000000B00L-0XdV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:19:07 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZNr1263481
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=; b=hKgfaLoo5IVdyRLq
	TxmQie1b/kSWLj+SNgvLFVUNl90QnxEyRG5dGBSh8dMhbbXhBIsERWrS07lgXpRc
	jBNl8Mc6lzLuvLLl429RjI13zSZHxl2tRLrKkGqWUt3tROWp4fENGMRhAMU3GIaw
	2uCs1Op4Ksepf6G0Mnm2bSycqHe3ksWF/vE99EZdLS3qMlNgUVcUdZkM8NQ7VHvI
	MzbD1EQYvIJsdOaUEkif06ZvtB35L15Z1gZoPwlcT2nfCqb5P2rXpP/zOevldYaK
	f8vdvEz4s6vH7s87e6+u9ALijomewlP5ouT7RgpdcSpWOtwhoZvmDxIdtkGEJFi2
	dRqb0g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3g54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:18:56 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so11598285ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347936; cv=none;
        d=google.com; s=arc-20260327;
        b=RLQhl7k5mzIQub0NV9PSjOz3QKRX+47plMcMk+JBmAUDLiaIciFhHolisYCJc5dMOO
         jmGwlJev83idq+VxFEcWj6yGyP2CMzrhkaBkIrpqzBlh8RBp77hjrnvhCVOHeY3SCM8Z
         xTvVm6/2shVZx1+xjsnPwzLyT1xj1XXepd5N6VpWvPFfFuASA2kofA9IzOS9WmlQGj+o
         32/XqLwscuYFHW/B7qXifdFTofIk1aHrK1Tl13zQddIX0HRmELacQGaUJA8Y+FEXfWdy
         rWYZrnKdRB3HQ5eW5jxOrHJrTC9A1/Q/85ozS40suiVozR/5dz09eG7EdYanc+McKh/6
         ZmvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        fh=4YvTyv1i24aQo8CZmkMgBd6/hidX22dXdno/W8Jmtjw=;
        b=MdOtItqhNGTLijumzgojdpzvO+pX/KsI5FvlZxW1GuNSrvg2VRX+bJb6p3M3AZnNHd
         gwqjbScjo6XGGpR5lGFZ5v+Wn55ZC57mFE338JiXsyQOZY+XqzAp5TXU7vLdR5+koG3D
         1racKuFHK72Pf4AliHycF7/TrtNUgIgo54er1a8RFWLIaMOzUkUhWPdqZDUqfyg32g5a
         bgI96BtX5+m2BS0kQNK91gzSl1CvGdkNetClmTKAqoJBE2MoaO1eLGFioPmyXBGFWamU
         gIAWZq3gd6yazRIJFcDdakHmV1+xiekihG30j/Q60DxCVgsWFjolNPS+JYNKWdQXvzM/
         fqqA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347936; x=1797952736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=fqtOuacORHVxWb/GKEUYPRN2Z8dZlQ/5Ol8LcB7E9xkBcwJZDuXP57EshQt3B2nPx6
         8HQYfzQmxDNySv+uSCyiODppSPjXy2jK0LPHmhVxhTbG/vHGSzelxDavpJWBKHzjRuhb
         JofMDUGA1HA4E5pvIXfSoDQqB6LG9IOOPzZQcn24HRevHCzIu6rZlBdp2yiM1RcYMMGX
         a37vnuj/CcAtIejPCXIytzlRiB+irknyP87tUfbKFLBj1CtNLkam9VRCh1PF8/CIr++K
         7kD0bzz868otgDeGUhSdWf0yUyg4KABI5Pw5/yE7yM9m6xcSFODtF8GB4kMognj5hPna
         DVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347936; x=1797952736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=brU0J5IozADR2lnTbDGfCXyI/DaWWOVANGqzqoqTUtvdMePbzDUEw/H3FPQ35Lx5/y
         +45rjBqwM1j5qL63rKWDtdXp5VOR3aKyg1Ypi5CyZeRPNgBqD6L6Iq/dhePdrMGmdkIV
         m2saMzUqm34Y2nRwcPWDUgCgrl1BEfXr3s5TS90Aj6A1C8wSKRQWuRkp8NseXdKxzGR3
         zlOgvLnHj+bf6Z610ZWt/W41E+JiXb5i39mFNk2v6Cv/T6Xu1Z/QZoe33uSsrrpiYyfR
         7QEzID7H8u6Sw9Uxb/hKb/ELH8cCSiWCKsOVxRoo54jiOk8X9f4mhdYhymNhpx3/8buM
         8Kag==
X-Forwarded-Encrypted: i=1; AL+hErF4GVicZofNSdN8pG2qr0tNYwOlMQwHoXe9Ht9ii2qIX2D1dbQ4VPVF2tGMVPjhV4ZgNYhIcwLSGMVQ1phVjlo4@lists.infradead.org
X-Gm-Message-State: AB4q+uEQkjrGqQeS5E4VKq1jH2OY/VWKwcQlynPWhzV2tZQSIwITa8Bl
	21iyOw5na0mBA7hr5ZXvDT8c9on/WyDE+k7vUYRqZSE2QheGc3z4SVrabJLZZU1n78dR+KLEoqr
	cniMvpsDH+DfHz5dqSkKbNE48YUKfkJgbcKsJsOMctGvOGsCpJAwRcTmDpnjgrBbvN9q/23EPMf
	pAG2kBTxr4UUH4ghmMmnZBE7M68WiaGrJWq7Rtxm9bjWhUE5JNtfll
X-Gm-Gg: AZFdTZdMtsBeUXATMeDqwZ68kfBxBiHr+5HCLkKZ4XrQyNU7KjM6MOZrlE+4KppuHMf
	wUJG5BOW3AcB6NkVdzv5QnTZeCxc3IilLmXCEfjJHiLXPI0uk1az/9WDVokdEN6L3PMj3rufKwk
	MijGuMG7FgGLYz02IKRQ2rveWqLIX4pOG41r27tQUKMD6cXZaZQXcjlT95EFtl4Efnx+NE
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f504185612mr18568195ad.39.1797347935995;
        Tue, 15 Dec 2026 07:18:55 -0800 (PST)
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id
 d9443c01a7336-2f504185612mr18567805ad.39.1797347935477; Tue, 15 Dec 2026
 07:18:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org> <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
In-Reply-To: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:44 +0100
X-Gm-Features: Aa3M54rpLlEwjuD0ejdHQZevmy2g12ZnSRqdr2uIbw83f9tq67K8lr2garSFHLs
Message-ID: <CAPx+jO_7smv3KDsSR4GmpgJYC6cOsWdekasTc7WyCfphWTaDyw@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Ulf Hansson <ulf.hansson@linaro.org>, Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Peng Fan <peng.fan@oss.nxp.com>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gqGKyQDU4bgISrN5JVvfmG9tYMe0MK-Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9a2POsb6NzFg
 8u1LNSCRWQSyRihKxrNehOsnXeG4IrYk9H+PLcdM4jySe57yxAbyMhYnje5L6Qh0CCcDrjvp53Z
 Nj2U9LmesHocfj5tHFUiv6lalZ1mT2w7ZTZz9gQbmFNW/5AcOnnbIBOnmXFe3Az6xauirMxE2Bk
 ABkzTgAIH4QpMTVKNYrqHhckhlAifYR0ocGLy+7/rznQGSkvg+CI81/41mFjoIML/YlDS5ZoApO
 V4vvusVc2FtH7FQ1xspyqvVhQCMvPkasvB0XSxfIl+tU/Lme4fA7Y1fZX6skvI2aud1087KK8Fm
 UW1ofmU9W7q9hPun9tbtJFQTyXhYSQuIcBMF7iS/UXO5NGvFsbPi5H0B7hQgu3+H7IqmfOxbEdJ
 KpmK6rprZk9MpYJzLooLBd5v3GgcXA==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b215a60 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tBb2bbeoAAAA:8
 a=KKAkSRfTAAAA:8 a=Snfm8Cy19WiAfHaAaqgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=Oj-tNtZlA1e06AYgeCfH:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxGz0ZgmQ4cZg
 3T7ldDv4mdx03YC+fKxUIC7IbOehQdKtYdNwZtnuLgNewrms2jr3xVZTPAbcL2ctzKHDmvGym5m
 EOiYqEI5iwqO1SXiJB9jv1zHWJwTucA=
X-Proofpoint-ORIG-GUID: gqGKyQDU4bgISrN5JVvfmG9tYMe0MK-Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071858_015877_E1A78321 
X-CRM114-Status: GOOD (  16.18  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Ulf,
>
> On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> > Changes in v3:
> >         - Dropped tested-by tags from Geert, due to changes in patch2.
>
> FTR, I had this series in my local tree for the last half year, so
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Unforunuately I have to drop it, as it conflicts with
> "[PATCH 1/2] driver core: Fix race between sync_list flush and driver cle=
anup"
> https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.=
com

Np, I am planning to submit a new version when we get 7.5-rc1. I will
keep you posted!

[...]

Kind regards
Uffe

