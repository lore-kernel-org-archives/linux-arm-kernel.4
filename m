Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDAE606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vu7k/6iG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9TDmM74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3dpOEXX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=; b=vu7k/6iGjy6Dxf
	ypbUE1B8wjGpO6Ha855YFm1e9lHp8ZmF+vSY9igF/L5F//4o2JoMh7df9x3q5gCKpOelrleImIjpv
	Etz1gZVKawOh55meseZBXwUfVaO78ASK98LAJxO4Lxti/fCbaI9xIxS6PaD1acAvq01ZtLy6DbVUn
	D3FsQXsF7BrSfeYchAj9hhzvcnxQHAJ+96mzc8tWOmF/P3bLw/4A+bu3ozBjTgLNXbsbj0BO33NHg
	CrU2YK6pKm/s5+8cV/5mwZ7/wHdGdBY55/PGr40VRP2Y30WEhUxTU9JmClpEeg3iEPi16NdA7kDap
	MZWCHbyu0fYt4fCX4kmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRn-0000000GDCX-2iLE;
	Thu, 10 Dec 2026 18:00:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRa-0000000GD2s-1uqc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:40 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWatY3227543
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=; b=N9TDmM747nyzIIEo
	U9k+uiKiqObkasKjeq2jc6KRJva620jOz1Pf+MKDLvb5OAHKkCWy+eefxQDfMHLj
	2N97AI9ajhdK+X0odTU4rpxQHVrNfoh+Osi8ClYZ03xY0jOK/23tNj76BdwzBZpv
	7dbUBzzTp5rICEUBPyt9zF/41owRzb1Rx6EzlMZMs63cPI3BLSs1PW21B2yCJWNJ
	q1Ex6bLqasPvddG29/j1rKPuOvFCtBE0c0/kDKqycJH/B4q32zBSJji/pP05560m
	ewUikxi0mdYzma1EJhX8YRgW0MPaeXOR37u5JFH1nW6z55rBFnMS2WGbJTNpGCjy
	QGCHow==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg97gt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so10447715ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925636; cv=none;
        d=google.com; s=arc-20260327;
        b=bHVriLCCkq+7rZ+/TRXjSBtcTyWddPdcm1UegItjKd0wDBtkrRR/SkvQRaUT4vNZp2
         HqsBsmzara2rwmxp1mFOqd05YDIZVgvzVU2JQtihy+oEcd+j5CCyxvBvFrOxBFqcPzos
         vxW1sYYMhrKTlWcaBvHpNUQvyrWfLTMQS1goIhDgC0Q3O9JU6xA1pm0XqoW6QekveMj5
         fdcDLQnLTDwU/xXjngM/27nop6QZmxYOPzNnOKrzUOx4z1AUqDkVRhKdt6zqhsiwuXSi
         WjTsoSH7YF1NFYhvgb8dUQRGI0JTMF2kgXXb+aCV9L9lPRyout+H9+WbdYF1Wi+GYsoz
         uZLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        fh=YFmzVVMz2R6siodvYQjXo8F22PWsaH17GTefl0bmC0I=;
        b=GP83RPeeH/u+ihBIPYqTpOqG3ACkdWvavUkjA68gohUI4mEUY2dTsXfN/5/ysNUXCe
         MOwLMT2osqMuax66M/jAvu0wjScUqN3R5pAzrFzc/P01ZjvbRVQTGlAbg4XcDVTQOU9i
         m0cuoReIK/uPIvsx/yO99XFfTjy6E/G5KAfBAJg5zuJw6ei+h5ErlqCES7L5DkovXvGQ
         a8HhUJVFkQYAlPHCuTys2Whdr+c4TLlpI6pOHEPZaWgEDHiBfi6Go1QWSxl1RACxPcqQ
         ahmkIN42Yud3cLeH9acs32HMunb18tPUT1HkvtYHF+OgTzVZwJB00QH/Hq+f3XbIW0tm
         pCug==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925636; x=1797530436; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        b=E3dpOEXXz4EmAQteLnn0UuwiAd3yoo071ylPpDIGnrmUA4N0ydEz5W+4H2+3L3qWYX
         rMGTyhEX2XKzlQh0edSOXXNEDfcj1qWZIy/ZmUOcNggGtsH+rr9wuSxUaRleB9g3V1Nw
         HaI+r7a9a92qHJ9/UzVI/LTp6dgfvBFWam2xagQtgjNSNH20k7EI3HPoN9m49Kc5jmim
         XbuFcnrLwjAPQM0AyXLz5ZfqSJiXHgiSCxf+Ob1Xs9pc+kZ+uJAuEaKFxp2mgaFeHRTL
         72WpCruaoPegLx/FIGCuhT9Qx0TzCtdJ/bvEoBpQqCfYt1qnKo8u62SBBO3e79VViBbT
         /2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925636; x=1797530436;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        b=EMv+U1S/R7Ag6KyCGcaimhyvelCY/n9Nf2Zokb4AtH3Ps7St82zCIFlEoZzAfC7SKn
         pRmyUal3dwpVcFq2FRBhrLS1QNJNlch5FQs1/fj9pjfABHGwHUG0/mIM32nGT2zpIjhK
         Men40+ss8WEue1VBdAc7JTt6eUT8x1zJ+Jj22gSLN3Bm0GpqwymH4QRRsRh7NfYLLOlk
         H7gk0lFiCA/I1ZsZbZ5rkFjspOStKMu/cpzA/HxRUoMVHjUszlBOc3vXmEGbIDsuGTTT
         Osb/plwBHD51eKRrheWMbgBBV4gP8EnrXJuUBy9PriONUWsSod/RvfJp9fZyRlFpuSjO
         sG0w==
X-Forwarded-Encrypted: i=1; AL+hErGf3uSmE7M9EUXYbIfyzc6reAzajvbLvNXgp27Uj9fm9FZSCv2cxZXhUv6dNvMN/cbjgFTRIPMf+NZh1E6bMRXj@lists.infradead.org
X-Gm-Message-State: AB4q+uG8Ep0Q+e7TlvlEw8RO7zLzm4loPVTWovujwITT6Y41X+aqa9fi
	1sMDxvpKUyx19YrZdzl3a+nLrErwEr0geXgEMBGhjgDSlmk7Q/BLI1+rZ2vwbClKIiJqvHIo+25
	y4BpOliPW6Xo1GniTh8v842qS4fcuL/ddss6UgV1BixOoDmcRQz69mj/bKcj1U0Ssz1bJBAFKrP
	8Ykc2vtUDL1Ok1QXwyJ2RAc2svwppgeqY7+onjtaTnfA1JzDsrPquU
X-Gm-Gg: AZFdTZd4V6hxIvGTi86NlT2rXy9ZdqgkHybAy2ikS7uZ1cH8UaUyYGCVGgXay58OG03
	EEchuRWJECqAhbN2ASgnMr+vNy++8m8gCHJMA0Pb0kOUcifIXgl3Ok2SeblOcrgpGuTivxGgmv2
	ZR2AQ/GM81Ay2FT+qozBCqg9AN/ZUihJA+S+djzs1+atRYvLPappsRPTYwXQ==
X-Received: by 2002:a17:902:f64c:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f4573bf5d8mr26562855ad.22.1796925636489;
        Thu, 10 Dec 2026 10:00:36 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2f0:d40a:cc21 with SMTP id
 d9443c01a7336-2f4573bf5d8mr26562595ad.22.1796925636032; Thu, 10 Dec 2026
 10:00:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201140216.3318420-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140216.3318420-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:24 +0100
X-Gm-Features: Aa3M54rP1gwMniYkuyLEEfSyBMuP38-30rRl933j1IHj3IqUuPmOuJQxANMQQmM
Message-ID: <CAPx+jO_5t0PhsPyLyZxA0WEt0c1o96FoJubdRsZiONLnOnWMgw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: actions: Fix potential stale domains on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, afaerber@suse.de, mani@kernel.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-actions@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1KWQ7TMolxAZ
 34OokJYKnrek07aczmaF5HuBt/gG7NCAlvOYU6Mo3T1rWvs7ShieSdLwilCRNwF2CvaoCYLb19p
 VlmTmO4ilx1fUxT8fz1sdifXc5cD8U0x7ZRsJ6jeav5aMKF7ve9kI8IIlaxNuaq6zHMZuq2XziW
 hoX65iAzt2StpUcv/J2lAOJ1X5L3AkLKQW8WuB53ekwkppUefx+/41Lph8E+k5IX9ZwHSHrY1G0
 keNKWHwnR+KvgU9agPDlK0dSsqoEAR2+VswKJBKvapredvZXsnp3XfK1I4EAJKTT0+XMMpIkCwb
 HJ+jYRCXdjOM7gB+p//WPBXNDbAPFt3kGUpo1C6ylDoQ4EEpZGx6KDDeIdlH0BcKxiUDC2kPM2S
 50IVtJ630NTiXgvujRnACgpRx0J7h2Do2hdHBXNjsxJuRfQzkYugy3chn2NZlxrAc/f0KnG4tl4
 2tF4zgdJHayCzZCxSzQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ae8c5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=XeljMY5nIGWU7ru-jekA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: -kpIiKOOI4BR0fgJ6SFHv48Pl76Wcmia
X-Proofpoint-GUID: -kpIiKOOI4BR0fgJ6SFHv48Pl76Wcmia
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6lMtI24OnS7r
 sxIyK40cr6yckb2s/Xz1UARS6HLo1aO9yUq+O9N9ro8prnPSNhW+hLW7eNaWV88k9ckMNJl68Gx
 OteyzVOV6SZB3L22pwnHP/vLgOpfNJg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100038_628794_D92BB300 
X-CRM114-Status: GOOD (  21.96  )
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
> If initializing a later domain or registering the provider fails, probe
> cleanup frees domains already linked into the generic power-domain list.
> A later domain-list traversal can then access freed memory.
>
> Check domain initialization errors and remove successfully initialized
> domains before returning a probe error.
>
> Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/actions/owl-sps.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/actions/owl-sps.c b/drivers/pmdomain/action=
s/owl-sps.c
> index 793c63f30635..48d32c114804 100644
> --- a/drivers/pmdomain/actions/owl-sps.c
> +++ b/drivers/pmdomain/actions/owl-sps.c
> @@ -76,6 +76,7 @@ static int owl_sps_power_off(struct generic_pm_domain *=
domain)
>  static int owl_sps_init_domain(struct owl_sps *sps, int index)
>  {
>         struct owl_sps_domain *pd;
> +       int ret;
>
>         pd =3D devm_kzalloc_obj(sps->dev, *pd);
>         if (!pd)
> @@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int=
 index)
>         pd->genpd.power_on =3D owl_sps_power_on;
>         pd->genpd.power_off =3D owl_sps_power_off;
>         pd->genpd.flags =3D pd->info->genpd_flags;
> -       pm_genpd_init(&pd->genpd, NULL, false);
> +       ret =3D pm_genpd_init(&pd->genpd, NULL, false);
> +       if (ret)
> +               return ret;
>
>         sps->genpd_data.domains[index] =3D &pd->genpd;
>
> @@ -126,16 +129,21 @@ static int owl_sps_probe(struct platform_device *pd=
ev)
>         for (i =3D 0; i < sps_info->num_domains; i++) {
>                 ret =3D owl_sps_init_domain(sps, i);
>                 if (ret)
> -                       return ret;
> +                       goto remove_domains;
>         }
>
>         ret =3D of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->ge=
npd_data);
>         if (ret) {
>                 dev_err(&pdev->dev, "failed to add provider (%d)", ret);
> -               return ret;
> +               goto remove_domains;
>         }
>
>         return 0;
> +
> +remove_domains:
> +       while (i--)
> +               pm_genpd_remove(sps->genpd_data.domains[i]);
> +       return ret;
>  }
>
>  static const struct owl_sps_domain_info s500_sps_domains[] =3D {
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

