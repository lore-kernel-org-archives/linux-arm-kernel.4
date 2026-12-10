Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CD5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gY3sWS4t;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haUI6GA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=; b=gY3sWS4t7+Cqf7
	SXmeCZi7AyTwlEX3SrUnIZEkOcPj3o+xGaxrXh5E/xgHUpjIT8A1GOLNkq3i4xmHM1sxmpg9uzyoT
	HHOnlwESV6NyO3l6/PkyXpAwLg6txOUT6bL+xcXG/padutZAUM3HhWn5f4Dt7zLImaV48wqRZiGeh
	c7lQXCHw/Uo+Kh8Ayetfe2LJuWzimkHFHdpoJYYC/6xDKM0MCQBkAWyGiXfRTRAgHkK16yP8KeArQ
	Y8ZEdRDBFjf8qWx+l8JdpHEPKlliTnQmC/aA1iljtL2lUpTaw3843uDTE+Wo+6uXhcvUaE/4hipue
	RyKNv2rq8x2AA0OWFPEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRT-0000000GCzJ-1DhF;
	Thu, 10 Dec 2026 18:00:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRO-0000000GCwK-1DsS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:28 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHUBhS4013013
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=; b=UIfICZyWfsn7x945
	Lp+njpP2zWxTOoDOTsuumjqSgMn+tYecIoWJTmVARrJseDy/HQQ5dgx8fTXSWW5h
	b9QT7vMs7kt8m94B3Al9Win5DppS2suulz1Ds3lwg2O3WioyZ/ls8V/qgjZewaYp
	dg/tshW7OFVyBUaY8ob5ZZUv7GHLXKWXBUPPASC7/+mF1T3fYKWJqu0z1VbT+TvZ
	YxnzJrITxSmCxz6MW45ZBI0+E+ZlD8hUscy3t7D8j18tvpgS9XCD/Vp+5ZZMwISZ
	xjVkXSolzN5tVxY2t3U9id5FgUjX6E2kMZd01EoE36nP1QEynY0gf28sLRruNVDx
	7qz9/g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb374-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:25 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cddf142187aso82913a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925625; cv=none;
        d=google.com; s=arc-20260327;
        b=FEbp9zUzuvxbH0hp8LvaX49maaUl1imwd4ywyc0wUIefstBLW2QdHNuIUOJg6Y8yOa
         LLk2UyEuNPftKR+FujSQRExuqE1v0o0TbF1kVnrfLcjdpFakc7pT6/+28HE9FaBMnO90
         odtgb/IzQu+raFX3a+o9GGR7aPrhV622vP8z24UYN8bmNJp83kSTe/RwukTPol00nQ94
         EaD+jKy+gfLXa77ZrtjixOLZJitu7W/mz7aiUoQCwuhy1xtQJ1Wl40HBkKy+7THXnDJc
         WfKATELZxQtXYctr7nrzQVhEGtDh235Q1tqb9W/H64kJrlAY/bR/N9DtvB0rooaFM2Nk
         4wmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        fh=zTUGG39U19RDOyoR0ijqFGxoPKO6LkBQTKKH6AB6ILw=;
        b=jUT1embjBiiv7jKFtFf5gLfk1OLZSGPGGNK2BlAEYooith/MBgfQJZREkctsMBx7xQ
         mjd49i9O7uSdb7dyAyqkGAD5A0qO3Qgac8SRAzTLl975zmRR36F3k3TzxVaT7eIr9CCj
         h5ANNp9vfheFY16SztUc9uQhAsrcR3+Yf4MQ3EIaYXGBgd/Hc0EpNsgIXNfDQgJcvgvq
         GTpM6H9t62+g+q3/9nhTDdT9LHjx4GWz1zx+KHVdTo+5gIu7jBJAJlrkksVf1Dn8G1md
         elz45TNDOXDbLYSFhlyuB6JjkMWOiUE3pw3DGZDbO9ZU/V9MTzwQd3JCCacsbeT/pFhk
         bFOw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925625; x=1797530425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=haUI6GA2M/DSRj9rLTNijAeDMxomq41KpolEpKhb30RkCsojfkNOLwZBcID9KZq6ap
         R9/2k6ZfPDUnhVsOftSsXA7nTcOfbiaaxctP/4G0xEfqcapcy3mxxkUxUsBO/HjlYuQ/
         7EIvAxf7RAaBifDYB2o8Wr5DVv1QRPbvNBClZ2DE9keSc9H2le2wnyWCvMNlpKFwG5C8
         /JbRMU9g9QpONKZyF0d4XTLsWk4JAK3oT88VhAFcxerZ++vWepJZ/uz2WpBLv/+9wvZ5
         KoJjyuvi2ipdrfCCwBGgsWKDhr2S5qB7zWxwCFCzh1bwWlMu2n0etYui7wwuwa/k4Nht
         syJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925625; x=1797530425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=Ki4AVnrDgTqZIq1Ita5+pp06KJDVzmWYB74PVpFxVJG26q4AzdqvmFnrs8UxVjLPQA
         f0CX2K7z8IsgX8Rq+iaXoNHNoiFie6m2VJwbLi80uBu2++NCZcvec3OpJIy4Y6q4CCaT
         W61j8NvOn2xmvyRTwixJ7VGZT2zoknuyZHtzElrGsImJP4g/fkkBdvYQ077ALk/K+twO
         mtqPeD6rZ2O4kM7hOqbMVb7wfdolFjyF8zoMlOUDhEBqyTV5vw/KzIkJrcT7AUUM2lOr
         xhvo3VNVxa2PBRyheDBZsoY5UWTpcbA/BuHabPgL7BGcnykdichwMHPpOCX31JnlvQJZ
         MtTA==
X-Forwarded-Encrypted: i=1; AL+hErECf9wPaS4zaaO8FWoM3jsS87TEXivDFjQJTSJCfA7jA59+ZOtw6LU8L+eyqu4CM1pdX9MN3veX8RyS6USi2LW1@lists.infradead.org
X-Gm-Message-State: AB4q+uEAEuKSS0jArn2ujShcBkoK0flEMm474fU6PiHcL64dj+EjkQbB
	mSUPeU4jJPgCevesbq8mACtaK00Ed+0kvR/oAzg6t20W08DtbCcrnaJidZcKx6uWF43xhsQ77RJ
	g3dFZry5d3bPQc/QdF3cDQ1Ob9W1VuiyzYlQYPqkVMmiL83in40MMC88Fm12+U0z+kACsSGfCQs
	LUj0D6lbvAMAtsCVWtuVv1/yJ/9yyhMtdVZ/Zb+lCva5CyxH33ll+u
X-Gm-Gg: AZFdTZd5nb7px1vlZqMRWSo4wspkoDpJfkrnR4Brriq1JtLuDutNBjOlDK7+hRmvpnD
	fc2XBs+8FPpKlpCEBSyYK4UhQ8cEuQKAXP4K/wxgq0edFobzyP3K1PD9vtrMjUyzSBDqTXwiRRN
	ZFvpR2JedXVVV28HRZgDcEuZuCHJjbrhk7wsF3SRTt+J3nONmY/3dB73iVUw==
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b86f6bab5fmr5811717a91.27.1796925624790;
        Thu, 10 Dec 2026 10:00:24 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b86f6bab5fmr5811689a91.27.1796925624093; Thu, 10 Dec 2026
 10:00:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54phwK42aBt52TYnf24CCLB14zUlu2tCCPjKDVv6z-bDR4GQu_ZEl8fBD2s
Message-ID: <CAPx+jO90n8qH01Pxn30j7cZvCD_s3F7t6TR619E0N_N0kev+mg@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: rockchip: probe error clean-ups
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8b9 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=dM82IilDzqbesE6T6wEA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: BxfdtqUHGgxiEVqcaF-YFZpZ9WJqx54e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXx0tEJUZRdy2p
 EoYhQYzApSSMe/5nhMlq38p63X4ILaT6XErBoLKbBHxtBdrAcXb+OumIHG1K/D7MXKgz768yjtm
 1lvpcQO5lbMYYapHYnQ/uHCHUXoxWUejlz9GXPcJaAMF51kTRED/DI8IlXpc1Lu8L2dj86pBGAH
 igEBir4PMAoX29ZCFt/E4XSr+i1KMtk5ym2R9Rv+BaoNWNyLNJA9IFmG+x1WtgSNfEthnFZPXVI
 5HM085TfRrp32udXBbd80u5BupZfTZdpfH0FL5smFsT4wlAe4xgsQCuEw/Au7kNnNlHAC+xzYIE
 63pu398Wlsav8COuS0ZLKRnPWvPnqRHbHsqRQPuNtmbvJQKJ4DSRrU8rWEViDby5NIywUImPEUi
 55JAfiZ6D/GMwW5n2CUx6yUd5JfmZgr6/SblF0D3F3Lh/MOEWLAbkpbL8P2OjvmloGN/BjeKkaU
 Pe1MqrQw9TPyOwJfAtQ==
X-Proofpoint-GUID: BxfdtqUHGgxiEVqcaF-YFZpZ9WJqx54e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX39LDM0u+e0AL
 7SjOFjs/Rjp09Bat9+udidOUAxbwr37WXNVdygc2NL5KoPOGjRRTdyfefrXVJeGdwLuycdO2GGd
 QooqI7N+hjtlI5bvx2iXGT9UvzScrMs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100026_343136_D053DDA0 
X-CRM114-Status: GOOD (  18.24  )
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

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> Keep the error code of a pm_qos syscon lookup, use dev_err_probe() in
> the probe path, and report each domain error once.
>
> Build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
>
> Split out of v3 of "pmdomain: rockchip: fix the probe error and
> deferral paths" [1]; its fix goes separately to the fixes branch.
>
> [1] https://lore.kernel.org/r/20261113-pmdomain-rockchip-v3-0-b7039ca30b8=
7@gmail.com
>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Changes since [1]:
> - 1/3: the pm_qos part of v3 2/3, without Fixes tags
> - 2/3: v3 3/3, also converting rockchip_pm_domain_probe()
> - 3/3: the rest of v3 2/3, on top of Yao Zi's patch in next
>
> ---
> Arun Iyengar (3):
>       pmdomain: rockchip: keep the pm_qos regmap error code
>       pmdomain: rockchip: use dev_err_probe() in the probe path
>       pmdomain: rockchip: report domain errors where they happen
>
>  drivers/pmdomain/rockchip/pm-domains.c | 122 ++++++++++++++-------------=
------
>  1 file changed, 50 insertions(+), 72 deletions(-)
> ---
> base-commit: e9a9fed57b72b811fbaf62673cf56727a3358899
> change-id: 20261126-pmdomain-rockchip-cleanup-e067a69909bc
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

Applied for next, thanks!

Kind regards
Uffe

