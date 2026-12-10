Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1F0606A682
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HeKPLQWJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1TzdITu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJyyqPrX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=; b=HeKPLQWJWjL66L
	RceYj73NeEZg8cePMY7SwVML4EeKNJDfj98nOgMRFZqP+ttfwAukQWs81JDZMYZBe58xRhX/i76XW
	EBhpTJQ/rYt8Jtpod6KGk+Va3PnQaJYqIkaRt7YbYto7QGitemm+3668451cHZ8xMBMuar4DLjHsp
	ElWVt+9+2Os/mUlvefaBKoPcE9Rb00ol5ZlNXrspDH07D4PKs6r47OIigoIAvOzqaSK7w2G+IdoeO
	0DXiPDXpr8tn5duItCIxkv1RpwaZ4s5yTVmWsFbC6zQDmK1oRvO4kl+wjwcR3/HupP4nPk/5QdRx5
	v0U2Fpou2KcACGJfEL+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRn-0000000GDCu-3GtR;
	Thu, 10 Dec 2026 18:00:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRe-0000000GD6f-0MmS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:46 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvLYB1930540
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=; b=S1TzdITuUaAQbD1F
	Fh8ncKeBsZ83/J9Nw6GzHbyYi3Rui6sDDd+V6HjSBHg29aMmVdTiQDcnRtV3Rjpa
	85q532jkEzX/BbJLGQIsOlYLvptfgfunR6HOYsYIp/KDMTuTYBq0ESHbR9fMh3nV
	lJjVieF6y8XBk4VSaaFSpiFYv25+wMrG8GZZD/QvgYUKyDMqDD/1KojZ1TM5uy6T
	emYIw+QBq1Je2c3bxGTlnxUBOEPJ5F9+/YtD2Vn7cC8T0njiDsmxwR8FEHAIAv/x
	pvYWiDRzF4CU2MTDKK4m9RBbQT6Dhcv9UzVBs5eM8JwIH5q8klSrkpYV7cHMhl7N
	HhjBBg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa394rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:41 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b890462b83so31769a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925641; cv=none;
        d=google.com; s=arc-20260327;
        b=m+SUuvGQsV0Wm/F/J97eCeQfV5BmcbA1qv9jvFiw4UKgvEdQJGeSiYkb1gad/w+Njv
         Z5+hmt0J4lsGnI2dVnE0/0/anwbk8JS9rUa4B7Q4AS58NbkDGIJUTqXxcBsytY6Uth89
         pCpavMb+3ITWJMjjp9ZfDktzdG3g2MP5nwhDi/1KtbH4Dx0fPPfZaCBi5Xp1cqEiiq8v
         t66t3ztJ6wTGcuGj9560/dZ4bMVFTzZyiT0wAVP4aTnO2kRRg5H9/I7rnz5Nw7mn0X3m
         js5z937jqv9HBRcL/vDfG6cDeNR5gxD/r3fai7x8mVtkVUa9ZMve30WzVtGJKJLklYmt
         di/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        fh=oibtjFALD1SSLhL74qfOmk5W0U7MSjllha4mInDfFjs=;
        b=NZNk7FLLvL4kp0nJeW+OEOqOJ6V6vi6guohWsC4b5qnACOFvhrrNXBXzAkcnXuyUjR
         MSRmxPqTyh1XhLYzZRO7URRQFQNA7K2e9h+QAWT+rWYK3mkEMIK/TZN2Tg1cPKxr41Vf
         GsNiewlT1SfrBGtcntI88JtzZEBnr+LJ23UPRRR677BKMfakN75M98jPosUpo8lVOfG+
         t6U9+RQGKgblBFajWNZH1RR7+XgaQ0CwCEc5SO56nuROjqDDkasSktp6+pYgIIzBOPXX
         K9Xbslqx/UFeWsKAmR4efm1GuHiRBn5vCeszm3ueaJEw2sKOUA8z4gJugzKBYvCtIz3G
         n8kg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925641; x=1797530441; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        b=dJyyqPrXmpxsyRA3O10NidGAUDGTJDlMBzVFAYHgf0ay0Z2cCe9bRorYS+YyvQOPpu
         J8GWkLqhqIzyEM/hkBDDdPrdyCLvujJOLEVAwP+qD8Fc4gbidwjArPtpTixcFlLKS5uy
         x3lBVt/ukAtFdPUbs7X/d7dKLVldh9UlpUNxwjjZGzHWvqJXut5o08M3UtsP0QVS7FSX
         pnwPGrpE3YSPTetDiiGAtTxbTTIDIaAyWkf6vaUynHF883FHXgeZq0oRjhvM/TfYVWfS
         oEOfG35t7I7gxzm4p3LeSxFbyCMOJzuz+Mg8MG1VsRCDmH4nCwl1GcZUcZTwAEREVJWd
         DNRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925641; x=1797530441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        b=lz4ndtp2U11c6Ivdq9/aJX3yazQ/7saPEYgOnjYABHw8/Xtl6wCSgKjnrIkjaXvkPA
         1gw3o8ABoDR+PRWmmAK9ngPNu9Iv9fQFgFkv20cXSrBk4iyaF8guzm1nGQqT3sC3XNlr
         5JDxhsPbaDm2A20FnYvvDoSYkKMhG54iRlaH2vO4DSVxscLQdkS/bc895gwVe9HqMi+3
         VWT1Uf3fvmZCq++DZsndh7WpDLEfb0raY6yV/T2F+il3WnrDB85v3MaOZg5nrvV+7kYN
         BhThPcS82lKDgnly+rEizLofIHZAw+WmalolZ2+WxqpACcyXVbQsT2JxNrzFLBJMINHt
         uFcA==
X-Forwarded-Encrypted: i=1; AL+hErEmaCf+rmvmZNo+yard55bJYwXJSXbC5Q856Gz62L9M9pvdnLpjfFIuyZjPMdbW+yFvTlpGHCHCDh26KnyQDCJF@lists.infradead.org
X-Gm-Message-State: AB4q+uG1DnFY6gs3emKiwykGylc2VRnt06cLQlWn1cF9+OzEdbPIC1hM
	84NGI7qewYMS/WRAItIyBjaYCefXVJVeYoIan+PtgfA7lHWY4fdsuoWUWvaEPPmRJfG15Tz/bWW
	+lTobuiekgSzSjkGHSPSgIDZurlEyIaek0ZqFnELJj4fZ08AoSZGwz6Tyu2FSCE1C+rVm1MpZAp
	zWd/3He5AfdGycJ+WDSX/CEh777ymiuVBMjlVQYQDuEYRNGDCihEWN1fWBEsJd
X-Gm-Gg: AZFdTZfuPPDNdMWcEadUZqRoKKyHjvVJnuMcFATzpw733RXGjLLNK3VGLRbaW/adrZY
	428O0AiGG/rK8fokOG2Wcuujt9gTdxJD9wrXqPB9fvu5VDubHBNK6gFMdxE+uGN4x6V1iqBn5Td
	V3E2Q5+KUCmbvk+2oSSgfpB1RHv4lVM4t2vjgCiMwd86rXTcqmtYRvFhCi9Q==
X-Received: by 2002:a17:90a:da90:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b86f35a70bmr7257627a91.16.1796925640856;
        Thu, 10 Dec 2026 10:00:40 -0800 (PST)
X-Received: by 2002:a17:90a:da90:b0:3b7:e55b:c4e3 with SMTP id
 98e67ed59e1d1-3b86f35a70bmr7257595a91.16.1796925640167; Thu, 10 Dec 2026
 10:00:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:27 +0100
X-Gm-Features: Aa3M54qxQ-5aeyZey417UlILIZL4atFW1Po0hs451gkPotAiA2UuqPb2RZ1fUx4
Message-ID: <CAPx+jO8GBsa_yC7L+LPyuNEz8c1UOHGcN_yVJmiRUEnHCqRR0A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: samsung: Fix potential stale domain on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
        alim.akhtar@samsung.com, m.szyprowski@samsung.com,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX06JqAl4U1XlN
 c/sxxuV6yeg9pej5D3MAoAEcp0/CnIsztaegIHNVZH1+r/eiCIYe7J1hjLA1iuhfe8fMHwKPPAd
 NQfLnCEUg55p0Jw0vdQdpldkvdqvcyieOmUD0svHPIgWTTvZVk8r29OlbQ+fB+s9ZXb10lZv6tq
 OWavwCF6ObRF5FWyMcDmeFepRl+q7yCGmvjMvQ5IMHiziO95dYyrhNKpX1n7pkNXjD1LuRu+Edc
 1CnX0JHfoY2890xRUMYwqRT9o86+ovrjNJwu7m9oce65l96QoPDB5KJw8BlY0TXJqJXqPb1JmCh
 aAhONNg1jUX1rR/pEJYrjHXIWVmCr/gw8m5ZE8vb4jy0BocymKfATmlqDDjQe7/rGotowEo2Y4D
 LwSEh9kXyC2pM6MpxLlr4qwqdI5MjhFDh6eC67YYNy0Pdw48WjcwzVm4uihyzR8IYtwnw4NOlJI
 jHWcdkLOTNLlAQz0NQA==
X-Proofpoint-ORIG-GUID: gX0oHanModb_IcHdNV2L29XUxOjtu-NW
X-Proofpoint-GUID: gX0oHanModb_IcHdNV2L29XUxOjtu-NW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX59iv2WGblitD
 muScF98IHBXhS1x2TRLWuPdwEfZm2FUOXgrc0WbdliVS/r/+xtcMW/3JGos2GAgaVMKDM3dfw/O
 NfzF+HWVL5kKgc0/eeh41rSpaj9VMVM=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ae8c9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=j73C86TpoC0WkAwGfVoA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100043_283140_336D43CC 
X-CRM114-Status: GOOD (  22.11  )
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

On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> A provider-registration failure releases the managed domain while
> leaving it on the generic power-domain list. Subsequent list traversal
> can access freed memory.
>
> Remove the domain on that error path and unmap its registers. Also
> handle domain initialization failure before attempting to publish the
> provider.
>
> Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platfo=
rm driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index c8c2ea06e990..07294a12107c 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
> @@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *=
pdev)
>
>         on =3D readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
>
> -       pm_genpd_init(&pd->pd, NULL, !on);
> +       ret =3D pm_genpd_init(&pd->pd, NULL, !on);
> +       if (ret)
> +               goto unmap;
> +
>         ret =3D of_genpd_add_provider_simple(np, &pd->pd);
> +       if (ret) {
> +               pm_genpd_remove(&pd->pd);
> +               goto unmap;
> +       }
>
> -       if (ret =3D=3D 0 && of_parse_phandle_with_args(np, "power-domains=
",
> -                                     "#power-domain-cells", 0, &parent) =
=3D=3D 0) {
> +       if (of_parse_phandle_with_args(np, "power-domains",
> +                                      "#power-domain-cells", 0, &parent)=
 =3D=3D 0) {
>                 child.np =3D np;
>                 child.args_count =3D 0;
>
> @@ -156,6 +163,10 @@ static int exynos_pd_probe(struct platform_device *p=
dev)
>         }
>
>         pm_runtime_enable(dev);
> +       return 0;
> +
> +unmap:
> +       iounmap(pd->base);
>         return ret;
>  }
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

