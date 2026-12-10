Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836DE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTBOHlkx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByQvEWDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDUjqCFP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=; b=XTBOHlkxTuAs5E
	YuyEwV3q8A00bP+zzAXVPSMwhc4BDj+qdAjIb7FBT9K3rJzG2EgSUOSt7uy4A5CbdqP63kM2+yZ2A
	a1wzd+slojGbOcmhig9+V7LU9RzndbCz7FNbU+DnjfF8wFaPrRMVMiVpy4WgPZHO6X55mrhQoV6KT
	KPYoet5mG6MyKVN3gkky5o+bvqpa9AQvwQNLhrIzm2ivwdVypzcVrb38KnyC4tWt4oQ8bxUBJN/me
	6SrprHMW2aCrFj3/VQTS/+LPgIWkxugvi17mL+95u9jJvadMowYHqMGBEW9uo6E2h94jXYgDzkvYt
	+fsDIEVnB6+RZuswp75g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiSW-0000000GDhr-3xse;
	Thu, 10 Dec 2026 18:01:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRn-0000000GDCV-35xG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:53 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG3VvS2396798
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=; b=ByQvEWDv75PEBZPb
	J4MJn2Xgy0GIBk5wWEHNlFos3dE3aFrhnRoDjkFDREhy1P+26Oj2A27fudkn/NN6
	XO+HHyfmDVU7GJbU7d33x6V87H/Mq8laW4bxro/tCvkIkfYCi7jDO0cK8iJshHh8
	0SOkef8NZHCMOaca9n/rWFmBLMJ/vzyQh79uzvMbTnw5yGnGUxH6fF4Z7B4QPSFJ
	yY6dsyKn6NhUDepE6uA5pAOoNGP3r9lcSozK16KHWNCLLM/7YGo3cdzbUqdr8U6V
	nKSyUkXjrKH6AM4T7MtvfmUeBK5Xh0KE4uuZI/hHUS5WyRUuD9Ao7P4Fxt4xG996
	B8VKsA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so21432975ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925650; cv=none;
        d=google.com; s=arc-20260327;
        b=gQBelXl0V7XgB5tJijVvA/C9pvmsZvdZsHqCsh1fw3lBIXceFCnlbPp9oZ4yFWHOwX
         RAoWWRztzbMGtTNRa31WaslHxLZzD+h87uPsJ1aPDvsCyowu7WmeIgMCOeurGW6P3/ca
         iWwgio0qeAanNEo2CC1d1bpANp04B4TgDzfbi1coo+CwwBuomVSY26XwAxmNm0rwAs7O
         Y4Ii61oYN3x5qnqPA0rQcntOAsL8Z/QSCIiy3V1s/H7yWtRVeka9+jxEdHJm+ApRaaf0
         m6olnfIcj/3yIJTQSHr0LbEAtAxeFSCGN7qVy8cYcZ9DlqzsFmUtgGiYSTkaplkMKtf+
         Ab2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        fh=rq3noMcaYug6Bd48PpNI3b1WO1rF2Y/wKXhp/rM2uI0=;
        b=VgCgMkTshIMY2+cWfEviV6QEjrwHXeLmmDQ3S6hZNC2SsSNkc+eR7u9y8zS7Zg5FNv
         x8c+h9/hHOZC7DFJAeqRpldGvn4/6VK/7zRjFCImsmVqjWT63qMQLuGOuCMtYYwojyt5
         Sf4ga+VcOznQ2HWz7hZUngvEFjWWrUSkRGdoHz0O4Rb5Y+tMOD/hCNSfwrTTLrOTKg+5
         IjKkBie+Ac0tfnKD8k0CteTnlQahuG+ecvqDjx0ocsndkqUPCqnjdaaJ16cbPpcMx1tn
         Mou3sbmiV641WC2ZqmktQmg2sMoEjNyrXWS9N/g4pkkz4kJw56VifhRzE9uvlc0sXQKB
         Y8Qw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925650; x=1797530450; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        b=eDUjqCFPGBduJTK33DtuIAOll2IG8sJWEhn+/WiL1r3PzkL1fcXF/670LsjgOxh9qY
         UY5aIX9sjnDFbJqtfztp2L+2XiVcL9Sj3yEGJAnVZTrmA7EjacwfDQ/3o5TLPpUIqnmU
         tUhs7ec71EC6/HHPM3E44Oa4lJAlH4vqjM+k9PqfANb5my0o6Nkia3Cwg8ahVuPQEvv4
         +78umD8Bjx6OR+Fni5MCzAjQwLRI+5Af5Itf04sJdhbePd2GwTUSiz3/6CmE2GtBVyN8
         zh9JFl37m3mRLV5BCgsI12t5Iw+Fy6oUn/XgadkAxgUkniF33Q08KbyXpwavzeDalv7Z
         CrWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925650; x=1797530450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        b=ZYoj1XxTYh++apPwFD0ueNHI2dSEX8qa+RVuIknAJSy+ZzjcYP0C0LhqHL/ohGkwJC
         IPApaJgWyJ8z/HU/DeuT240xu/cEQfHci3CH1IiAenbA029ND65udfZMWF3PUmhL81AU
         2WjfahcEFUL2uuBy+sUSWCKYgRJG1OWZAGLQjoeoC5QONQNRAi1Uq/1y80c34JC6YptX
         u/mSaHOZMhPRsnnnGo5SmQMEJQlSU/vZLLXJ8kT7n9SDnOaP6RxRpd9ft4ZvbY86G1Mi
         OvY6s5dM78gMEgbBpKZXnup0z4ifnTIlOR0CWvbW86xw5hpj7ClR6B3SnsTsoIx4lIe0
         Xetw==
X-Forwarded-Encrypted: i=1; AL+hErGg5pNd+Fn4PRkBAr9wWpBAbSE5s7G0dXzbIAkMjYEIJU0jO53pUPm2mgpv11NtakWAKgGKEC4AwfJvJPB4bbXa@lists.infradead.org
X-Gm-Message-State: AB4q+uHrTUg3r+Z3AJC95nvgngzx5ikeXXJPqkKn0B6fk/xmYhTWCXDw
	cnTQsaHF9eSq5IGcm9Bz/sv1RLZuZyQcN09UrjVHNpMhA/5E5zssCXnxh7H5RTUx49gjNoBkGxa
	oxbu+6/6hMwu0+wUOZ9J0o78OB/HbK4rQXfS6wxY0+EJphrLpdkCGL28R9W0LjU/VjQptvdj2nk
	spyXFP2HvurWySnQ5BDlEFzXnSzlmEblXhYwPz21Vv2wBcDN4PgyhW
X-Gm-Gg: AZFdTZett9Zg2zi4U3uUMRympkXDueAV6bR3TzBbD1yrzYMWdNIDpn94kfp/8vQ4Hog
	a+Dx+5TWm24oNpraU2rgbV0TUjo5kWHxbqeunoxIUooVIKMraLUOEuy2EYNbYEdl1dUb50GBbHc
	hhwQMc//fdVwcPxFo5fAVMwrIbrZHr92ahPu/bov4l5f5+cLJ+16g/JhDhBQ==
X-Received: by 2002:a17:903:4410:b0:2f0:943:118c with SMTP id d9443c01a7336-2f47b8f4614mr1830495ad.25.1796925650086;
        Thu, 10 Dec 2026 10:00:50 -0800 (PST)
X-Received: by 2002:a17:903:4410:b0:2f0:943:118c with SMTP id
 d9443c01a7336-2f47b8f4614mr1829995ad.25.1796925649500; Thu, 10 Dec 2026
 10:00:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:37 +0100
X-Gm-Features: Aa3M54riPsJF9QdUHgjknCALLgjDQOkbactgTH3zjJU-IoZURAKNTcwMVT7p2q8
Message-ID: <CAPx+jO-SL+rm0RB1jO=HOf12WRyjuBMBY0zeP8bDS2m5PS+wug@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: ti: Unregister TI SCI power domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: nm@ti.com, kristo@kernel.org, ssantosh@kernel.org, ulfh@kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXyaqlcccI7zve
 K7086N1u7tuCcoD9Bh6RUxzkI4Lzr31zSmMdd7MP9iBZJHtOTJfzXTyyH4HUUkbUL9+g8jqTYuY
 aWMkfwpodSACL56SAl1ioD5uB403uoWUxgLVGZsFlM0fPZCzOE6mzSJpOByi4KK6e2Mx/2PfDzN
 GJhhv1PWO2p52+KnJbj+L4t1FxOhu2dPj1O4sQUfRdLByUtjV0g3uZrTzjh35ML+iUJfbAgMeRI
 hlifz98aDxegzRDrjLXMHXAeuQ5jCwohAevtHaT6/NO8KcwqqhBmt7HpPwomF0YhZPRgYgAXeey
 dejF/DbmhVNylTdoPFhvjWWW7e9I84SywZKEUKOfyv8xYOlaNsPtHZbvvfTMV16rL9fhR/j/d2W
 kvi23XDYBn1qCESME0HUIp9Eu4RqfdFC9Ug4PnF13O78YNcCwnASbGgnadMXVUdrrtySVP+/0nn
 n8skZ8HHuGbXjYyGtCQ==
X-Proofpoint-ORIG-GUID: 1985rqWNyXPSrBGQl1zao03OEKjjrxtx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXxsGfQJUIX1Wc
 BVqM18Tf/P/YDDPSTHE434J8oY6/iGWo99FzT21tVl0T8BxXPLOgCGwZQzrl6d0jAySIkPFobPJ
 v/lNGpNrh8kGBiCnlQKzlv9sgefFQD8=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8d2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=vBZ0TJFtYGkSUW7XupAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 1985rqWNyXPSrBGQl1zao03OEKjjrxtx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100051_823700_1F0DEA08 
X-CRM114-Status: GOOD (  24.95  )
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

On Sun, Nov 29, 2026 at 10:47=E2=80=AFAM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The TI SCI OF provider and power domains outlive their managed storage
> on removal. Remove the provider first and pair each successful domain
> initialization with a cleanup action that also runs on probe failure.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple =
genpds instead of one")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/ti/ti_sci_pm_domains.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/t=
i/ti_sci_pm_domains.c
> index 50898dc43310..efff66bf6917 100644
> --- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
> +++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
> @@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_p=
rovider *pd_provider,
>         return is_on;
>  }
>
> +static void ti_sci_pm_remove_domain(void *data)
> +{
> +       pm_genpd_remove(data);
> +}
> +
> +static void ti_sci_pm_domain_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +}
> +
>  static int ti_sci_pm_domain_probe(struct platform_device *pdev)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_dev=
ice *pdev)
>         struct device_node *np __free(device_node) =3D NULL;
>         struct of_phandle_args args;
>         u32 max_id =3D 0;
> -       int index;
> +       int index, ret;
>
>         pd_provider =3D devm_kzalloc_obj(dev, *pd_provider);
>         if (!pd_provider)
> @@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_de=
vice *pdev)
>                                 is_on =3D ti_sci_pm_pd_is_on(pd_provider,
>                                                            pd->idx);
>
> -                               pm_genpd_init(&pd->pd, NULL, !is_on);
> +                               ret =3D pm_genpd_init(&pd->pd, NULL, !is_=
on);
> +                               if (ret)
> +                                       return ret;
> +
> +                               ret =3D devm_add_action_or_reset(dev, ti_=
sci_pm_remove_domain,
> +                                                              &pd->pd);
> +                               if (ret)
> +                                       return ret;
>
>                                 list_add(&pd->node, &pd_provider->pd_list=
);
>                         } else {
> @@ -314,6 +331,7 @@ static int ti_sci_pm_domain_probe(struct platform_dev=
ice *pdev)
>
>  static struct platform_driver ti_sci_pm_domains_driver =3D {
>         .probe =3D ti_sci_pm_domain_probe,
> +       .remove =3D ti_sci_pm_domain_remove,
>         .driver =3D {
>                 .name =3D "ti_sci_pm_domains",
>                 .of_match_table =3D ti_sci_pm_domain_matches,
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

