Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2B9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIzEsMCs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nsl+BPuK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=; b=VIzEsMCssik8SA
	XpI4Mo7N80kCpty588UonCfpicwj1/naOwFBnsiM7aANdN8ipA3K3MCmbQUqpArlSeJL16zCk/dQR
	d1hKGVmOJUyhgtE4nR88EutRpvTQxKUavVZ2HyKwYm+LmemfUD6DlRqCmCfIVJnIl2U3hfNzMuG19
	wMh6ObpE59dAx7dV91kdbzrapJZVcQP6eczeUczMA2cM//R9P7aUJVfUBLNGgjX3DzxK/o8Rp6uIg
	ocRPJmIujRzGvfLApYfgriaM8ed9bF5o7h3XtpWQdS4dwNZINCkS1KCaaTtrpyoE27L9T4dPZSDy2
	p6wh7vjlLuI/bNdWiNog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Xe-000000019eX-1uJY;
	Fri, 11 Dec 2026 15:28:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2XY-000000019cN-3RP0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:28:11 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvPOv511262
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:28:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=; b=Dy6U0kNiM+zvQJuX
	KUUMZnOkVRVG5mbH2k3UaRIzCgsOh5MdJTaZDWs2BQDx23tXfO1knMgH3q65NeGU
	DIt2xaR41tkMTZQZDxA39GaHt5GnQ4NL5BXOwqULpziv39U3rwrNWniU005Xpweh
	+je0zBpj/3PcrGpV3FPCXLihuqlSNnHhlAJk/2Wjn0Po/jHiimi5/e3m55Vk1oxT
	u7eNpZcbA/VXe8QYlA8UfYw0vagZnn2PqVPw/CscULjs+pa03D7IR0XVEidqrlWe
	3ZDcqmLsiv3sDG6aACYsXsr1Wd3y94zp2SM7geP2atT/twSMHqliXMElZ34VSRtC
	uRNGKA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1w1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:28:08 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04f42e76fso320764e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002886; cv=none;
        d=google.com; s=arc-20260327;
        b=DaxshUGy0p6bGly5pV7eIb67CW+aGDwkdp/EB9Ew5PrlrHjODdIH/D1qYiTftsBZk/
         k1/QEUHDONr8lD+Ig5zzcYqWAqB0T24CM47OjM44sCuVLKwemXbIQWO6tTg2xIdVau5j
         d05NYL6vJz6LwvF7FKl8VLZnXbOo2zHzzxpiUqxJ/75v31XqsJn9fldLnE6ce4wEQxHW
         JG4Lf1dtGyLI0LX1anGxRWcAC/A/yu9ygOEmeGXLtgpTuqp7VL+bDj7bfZnUBWRRlJjp
         0FlAl4UPMa7cpbrh2Dd42mlPp6QIu15cTAwGa5gF9E+YbphfKHSNVrhpQvmRDGPQG6RR
         xQbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        fh=Or9mRoREidZom2/Oftv9vRfRmBgeWJJgKIaa1NlZKWQ=;
        b=q7aBXRjJtg37br1X1jJtHIKAYil0eCS1AHgjzQvHR4aC6gRpi6chwP8atKeVPkG2Id
         EknMcV27sRbI1l19xIFt20Rrs1r8cYehqBUBsH3S4uSK5dgWDxWyvaYCvyjCYW97tlWt
         rAYLNxmyxtJaedWVEqbddnuWbRcSOydZ8LyNUb1vzxeP7nOV/B7ne+VS0BFiy2DwrMn/
         wOBlh9hG2i2dJEAs5DWnh/Zj/m4jZzo81Y9jPQZghMHNhOgrlVfsWnd2T+wRejPbaFSh
         FTtjOo6ZSfiS71vl7QnKnhzAb9LA4gHN9gP8P6VsiS0/89dhwmvnCgPF76sS2zo2w5ji
         kxPQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002886; x=1797607686; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=Nsl+BPuKCBolHa4tnZ6uRym2wVx7go/SurCm8sJCfb4p70C71PIXkulyrtEjgTsTb8
         Ueiejr6q+Gi17/nXhQllAQEcAa0j1hWezuEIJ5Q9F+AOqSslxNQj65sds9pWi4Igq7aW
         Ekw0ILfMz9IJSln7dxHXPcEEbxoec4/HaviSZuM4KNxV9Il7noot3m8JJ2WgF6aEFBUN
         8Qkw+3cpLdjnWef3EU7zZp1hlCNsItmzlgGsSvKBcvY8OYRdmn6qbY8/oj2pk6bPHg1H
         //QECVVn0hXi0aqflYHDHo7T24vpRg8f0Bb0AXLt91gJxMRUdN0Rz93uPD0UVAuGDPmu
         N5ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002886; x=1797607686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=d/LtAfB929gXSFnYZSYk3sK5349lca6EHv6G0zmOuoV/piGsehVs1KXm8qzgFwVYlz
         n7g9/8/I5TqGXqHSSi6VCUzE7RMvygyfPU0WJHAReosDVQAWvX2zurSBSGpFumaUySDp
         KavZ5WnUwPAB7ds8UvZOA0g6HsYTjpbkfP/1x0p4NX0y5YVXmWYTdQEQHYGyR8yB6ILw
         dKqh1pAUgO6wpCLj4U/rMTxZWiEvWRtlSm+eGncTJr5ApmLE8ItIOSqLKAct5TcY7g5l
         K/c17dlBh+/HiYcieCum9SWR2qFAOAza/kVDCo7pYsJzDtEG5cMxONoOnoAlCGRe9yHH
         0UTw==
X-Forwarded-Encrypted: i=1; AL+hErG3LKzpqTfYpfy104Uyc3HD7/764WYcRvmRWnMmYJzvKWwRoXBdt7kZm6j5HgXly+L+xPGZj+rtMS1oSWLjC5iz@lists.infradead.org
X-Gm-Message-State: AB4q+uGSxNIhURTX4CwJ8ACebL+osfZVlNFWkNbO0FkWkNFnDM7nQpzA
	nKlGkAC+vTEHbEjrnqCWCtP7Ce6cDjRKidrWrXZQf/1Bp1YuNEmTscIsKbNZYp0bTryNPKMeVZr
	Kg/M+obwrOZq5mj30AxNtS7ptipFOMMMy06jGjhbIJ+LUvAuJbJ3H689lOB0psLHlFAr628kl3d
	3kp/QpMuvyLwD7s24QNJZV3+pagujoVP7npJ2L3QJFr5h99BoEkV2g
X-Gm-Gg: AZFdTZeXWZVyMohnx+PQyMp3ROMcOzfjBQ1wVyrrPaLo2ew/nZVuZ13I8GSk0CtVxlV
	VJ55Zk7lRUcoaU914IYnvyCpzTRJGnP7Lu3vS06CuwuTT3KwnISZoLA1bnXJpXDm6et49licLAf
	k2xkFxhU3zo1tkvVZNtYcfUF/2Nnxcoiz0VPMdthqYwVX4iUhK6sewjtz6yiTHHq4DwzcX
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr2454301e0c.2.1797002886453;
        Fri, 11 Dec 2026 07:28:06 -0800 (PST)
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f067486912mr2454261e0c.2.1797002885847; Fri, 11 Dec 2026
 07:28:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:52 +0100
X-Gm-Features: Aa3M54qPycbs0rtmelWtWLuhtMMtmR1ItcpfZYAeLFs02dyCgcRI-QPcFNTdFHk
Message-ID: <CAPx+jO9aCjLKWy4ePQ0eUHCineW67Wka_37QyHvz5LHQFZ4reQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        LnxRevLi@nxp.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: N8tU5m6dL1a3kFeOWvLdvmA4_1ncPvey
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c1688 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=8AirrxEcAAAA:8 a=4369U8d5dLiIK6wLjN4A:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXxAIRHMrUum+S
 4UtzAUQUShIieA8uhzXCTPPz4D5dAOrZppba0gdSfV3SDrsRQvag2k3GQTzwFaYahM4BupwRGD2
 RwYC6woZhEwBw882P7EuLxbyYS1lankYD8FuUBq8bSO6sJJq5LsLyHTi0gwY6zhY5sLixiMBHNw
 lAmWJKqigYExKYr11+0SPGUfJx5AvJpei/ytwv8JL6gV526OIJrQ7+EnEIzxgVk4Z3pn/RSMCXm
 tCNCsqKwn6xfKsFUe9Py9KJ2kilMFFLuKHAEBtczw78ZaakxLSlZOjmhE4vhb2a2Jz8IVtZC54g
 horRWmWB5ujCXsAlZ+MGH10KFl2SI4LBwE+iOY2Gzp/xmj/HX+iiE1lFNvff3C2Mea45bydhDwn
 3eWBk80qpBLm/DWjEx6z6vy7rx6mV2KeJtAkh4lX0KvygMk00Z9gFAH3P/emMvTCgFEPLuOhWGK
 0gykmX1C06GW06H/8uw==
X-Proofpoint-ORIG-GUID: N8tU5m6dL1a3kFeOWvLdvmA4_1ncPvey
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5NRIyUZ7nkdZ
 OpR4LLM68GF6TeXX4Ax2J/WmIMZpg3mlVTCTShy3n9t591zSvB/OjuzdHu9B/uuu6lcjbLplsph
 8h1IVsJoefZoFPgRCftX0ftGhfLnOUo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072808_863762_AE16D64B 
X-CRM114-Status: GOOD (  19.28  )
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

On Wed, Dec 2, 2026 at 2:18=E2=80=AFPM Stefan Ghetu <stefan.ghetu@nxp.com> =
wrote:
>
> From: Dong Aisheng <aisheng.dong@nxp.com>
>
> The MLB (Media Local Bus) resource is no longer supported by the SCU
> firmware, and no device tree references IMX_SC_R_MLB_0 as a power
> domain.
>
> Since imx_scu_add_pm_domain() skips resources that are not owned by
> the current partition, this entry only results in an extra SCU RPC
> call during probe. Drop it from the i.MX8QXP power domain table.
>
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/scu-pd.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/scu-pd.c b/drivers/pmdomain/imx/scu-pd.=
c
> index 32864dd7d17de..d02941db1c181 100644
> --- a/drivers/pmdomain/imx/scu-pd.c
> +++ b/drivers/pmdomain/imx/scu-pd.c
> @@ -139,7 +139,6 @@ static const struct imx_sc_pd_range imx8qxp_scu_pd_ra=
nges[] =3D {
>         { "sdhc", IMX_SC_R_SDHC_0, 3, true, 0 },
>         { "enet", IMX_SC_R_ENET_0, 2, true, 0 },
>         { "nand", IMX_SC_R_NAND, 1, false, 0 },
> -       { "mlb", IMX_SC_R_MLB_0, 1, true, 0 },
>
>         /* AUDIO SS */
>         { "audio-pll0", IMX_SC_R_AUDIO_PLL_0, 1, false, 0 },
>
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> --
> 2.53.0
>

