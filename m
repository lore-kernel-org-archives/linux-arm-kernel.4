Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BF0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjDd3IHu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8WehJg2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CxnYfYv9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=; b=fjDd3IHu1+I3Kb
	DCVkUPTxQ6uYMQjHrRGz89TdUKVFfxO2rZNXzxHnj6cd1KcbJBQ+Te29TPjK8S52L1wiCiRpnWPwo
	WIB+V7Oh1B8XJtEyemjzV3jE8Mw5qXii818vfUwNa3RHz0I0IKRnHXdnqKMyXQBLyt8+M2JLNcdFD
	T9FabvXe/65CeTr7+66Atq44zkHhx5TjHHdwTU4yF452AEFAWQlxa/kvkXbO+z8U4VZSwYML1o5pC
	QKBWFoXYfg0wArfC889cjOFk1d52Xt01mtUQXaBD391G+ltSZaH86nCYb4g9C3C8kwLJq1qVZFjzs
	VajIrYPFURQj0rzQkoYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRo-0000000GDFC-3pR0;
	Thu, 10 Dec 2026 18:00:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRl-0000000GDAy-2MNx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:50 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGVKBx2397141
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=; b=G8WehJg2pzGaGzFy
	uocnchfnOWGi4rWRtzapdhocOJyiR11ZQCF6IJlDlHAMtQ1ZFOXpJCQQ0jB7oudA
	YhWpqqiC9FMc5FHnZDJdzPt4lUVS6XFtacZi2S84mLHFSjMMNL4Vu9QH42Zc58oq
	UeKDCZdRirgogwsWCn1q7uQW2R5MgzHCzJXk+DkXy35XOqInhk2QFyRlC4wj4Z2O
	8+qHgQfmpnbUb7tHU2wI+e/GZMpDZUV0zXly0mXl8uI01OX3HKjv5n0mYlI/JXJw
	f3gp24SBvJiMIHuUY+QuUbK4UjltlCXakFaZAMXg581tvnyUqHFwd8Wt1dpamF5e
	KLd9cg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso26305a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925648; cv=none;
        d=google.com; s=arc-20260327;
        b=FGX8EkZ9jWkZdydmZSkdDlSYoWOdoj6JIpmqcWDrbNPfKrVy5Xzk+4yCm8c79uJHzR
         Yd12mkEvd++5tMzdW4uc+v5088/A8VsIu9PoYDTC06Xhavkdha9WpTsW964tWM2Ekf5C
         NClv0TK2zYfZAeNV+xteVso8S4h9j+wszc2/0pduI8dJEnaUvxDbO0Dt6UKTW6sKHm9D
         0KcaFF8h4th7kR43cvRZxYQzFkJHT4NTNCnS7SF48De+W9uYyxHcesBvU1K8veA4xbQM
         5P6UBzjIQIhVFGDI4/kU7BJ5LDg6/SG81g/xtyCzTwdS7mV+IojUFFqQ/6315dDnCtfc
         h7aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        fh=EIZyXo5T6GRk4KoF9LVHWx8ixQx6Y42giLQciCaQGWQ=;
        b=OTM1fHYXUkGAneVrd3NpTNCKFHUMyvVHl0JTMbbsQ3F3Zd77XHoTL1HeLk6QqnxQAj
         aY45QLEyaSrP7YAtQDp2gLbw/sfls3RFuNM+v69GEAlwZZ3R7qwQU4WTYMrw5WqeaFC7
         6bb5+Y6gONVclfRoZAsmPl5oUKQDr8QETKspItxg2u88e8RkxrEVXMq8c+OvILBxR5IU
         kK7A+KVktqTUt+1ELyS8wdafIa81XksJO71HQ7q8NhNPatcYg7FL30MfROFU/C4fOHXN
         LO6RwGjSNJzSqyPCt/BIOBWSJg7yFhQWOdsf691aaFotu1C5+GHgg6HStXUPofp9PYA7
         CwpQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925648; x=1797530448; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=CxnYfYv9F4mCvmOZhnv+jE/GYaR+4Pckq+zHhSQGnGi7wea14k4qJY/0XM1zeTBqBp
         l29D4Iefe2yqbKWX3GQvWWel8xYA+q/275LkP2o/0MgBv6EjOI+OCAoCe+1pvy8l9CHB
         adbLyqL0e2pNuGkG9g0vjWjU+XorUm+Z9ns4NRZlVoxL9vh/dNo7EW/+ZH284WcdbhMz
         OBySPMmY42iFj6XMKPyukZeB6gCUTKql2KZGmvEDM7tp7joPu2i6nNy7d+p0PxoBTkTH
         AjhdqIRqr/Yhozqse8TPXM3HOd5fjwtfkRJuJET5tSb6E80/Ysyn++Icmn8EOqwwwrr/
         g23g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925648; x=1797530448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=ZVRmVnw8LT+wlqgcdQOtpoq04KzNhUdgFvTcGmo5Bu7OeK/CFh+rOh6rxn+zdHJfHk
         SlSxbUkyZXr6ydzA8u/xbeRmPimt+SYijEgTaIAiGroOMRPHH6/tG7PEastemrNw0gGp
         yl1XZtIZvVihnvxbOgYQhv70BshlWQTDZpEBayHT1JK2hSwqW3sJ3UItk8TS7NURJXlH
         hBG+tbvfmVrjCNaf3YWnPf889dSjYv7V3YUPAy8Sj9MzTk4Zi0MPno3y7i23pP2hLpy0
         eBLq7kUsVqPzn7z8uG9ugrLol0SSW9n7ZCKz9H8OG9UkY5OU5U66cZB7nCtFrZiZDc+v
         hMhQ==
X-Forwarded-Encrypted: i=1; AL+hErEjRJkkwJpL0FK293wTWTBOlIlymUpNApQk28b6KGyXTyunrjVXEB6eTKmhsUyMqdmIRwp6XoD7yBnRKhpJa8t3@lists.infradead.org
X-Gm-Message-State: AB4q+uHmsVVQFDsjLdrXP5iZwSJe3hMWFxVUPu9qz2mtJ5GlAffll6+O
	DHmdXgsEcv0OhYMtV46e0iUkj0S6RIISzB2w2IzYUliyX50egQ5PDeBRu4/i2EE5/W1GvnnerkP
	hnihxgfgtMJeUrA+WkFnrHmohv1tCwbXV59V72YMlml8YXjAS0oreDA09e6da929aOIn7Q9Fe7I
	1IEGVezmmhdl5P3+/O41gmcLR1tVoYwRBqSi5RTPuC6G3JXJbBgyO882rESZ82
X-Gm-Gg: AZFdTZfDJIdBSPyXQIAMXXu0K48Onk9hSUCKbcUMipmf6s3X4it9JnKirN9Xe9Cp5kN
	Xl7ITiEZerhg5hPvpAJiKtAhN1j1gvK7q4TJ9ZGhXy4bmD5HP2y+yqRbRDgFSbEXp0aWcAflJTf
	4oNN8ohRT2PadFuBXceU0Sc4kKiXU2+/i7XI3dPSTVx3Q33hECpNZa+E5OFA==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6987858a91.47.1796925647795;
        Thu, 10 Dec 2026 10:00:47 -0800 (PST)
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id
 98e67ed59e1d1-3b86f34ad0dmr6987817a91.47.1796925647163; Thu, 10 Dec 2026
 10:00:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:33 +0100
X-Gm-Features: Aa3M54q1uZMQOayedpjaQv4ADtgqbyECY7uEkPv3O62oQscPb-wAK6MFUlA1KhE
Message-ID: <CAPx+jO_uT3=JcjCp4Ys1MtsvU27G4tm2RHCGN4ev1QZzUOU36Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: arm: Unregister SCPI domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: sudeep.holla@kernel.org, ulfh@kernel.org, khilman@baylibre.com,
        tixy@linaro.org, cristian.marussi@arm.com, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/wZDFFAGtsnL
 Z8F13SbIrilP2RlmFhEYD4GNLL4um/uUlSQupqiCsh/j66wM4DIOdy3rls+l3lKOT3TTa3qhSCL
 dKLK3pmJpGc8/Y3G6aVxYyGyBhmID90KWH5kQGMJdRW49uM7KtJ9YgWywhMRNlNXEMkfhqEUhk/
 bwyAVEXSiSNGjyFFpetf0KidbW4gRt5qxI07lhMWG9cQdTX/vxcAvGLdn5pPVuxaBT/z2GvpYu7
 CA0uJ8VuJL5UsjrDAqRQKQ6NmmR6rFF231doXlXOrLiJ5N/s23iuhwlSzvsgdJxHXeTqsg8q6YW
 Z5EQ355FcbxV52PjULjWuKtIG6/bc0PqYUPpa38lTpjXCs3CBR5R3DhzrLFI60pmcyjvo5WKvXl
 mUqIVpNaxw3iLuzyLLqKGMs2ykin/wdtkLCYbVkRDenOZnzH7Mscvfu4u9yn9Uq0TIfhCwxkSa1
 FUb+1WWjgnp0McbkMjQ==
X-Proofpoint-ORIG-GUID: o6AMPXcmhJ2yKxt2VocD2iQjFL-TrJO3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX0x82+ZyoZ7ov
 cJFqXB3GWZxJoCnxHXTV8Bf84VhojJFotiUmV8yjNXXAXqR80jz9fk56hqlqflaAkXuooyO7TJb
 wPtpDOFjMqL4blp6Bo5lHCcIeispeQE=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8d0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=YZ_AWoMlEqyV6u2cfi8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: o6AMPXcmhJ2yKxt2VocD2iQjFL-TrJO3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100049_605039_67AF9BAE 
X-CRM114-Status: GOOD (  27.75  )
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

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The SCPI driver releases its domain storage on removal without
> unregistering the provider or domains. Remove the provider before
> freeing its domains and unwind previously initialized domains if probe
> fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 8bec4337ad40 ("firmware: scpi: add device power domain support usi=
ng genpd")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/arm/scpi_pm_domain.c | 41 +++++++++++++++++++++------
>  1 file changed, 33 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/pmdomain/arm/scpi_pm_domain.c b/drivers/pmdomain/arm=
/scpi_pm_domain.c
> index 1d55a9e548e0..d9fa5ef7c1ec 100644
> --- a/drivers/pmdomain/arm/scpi_pm_domain.c
> +++ b/drivers/pmdomain/arm/scpi_pm_domain.c
> @@ -62,6 +62,21 @@ static int scpi_pd_power_off(struct generic_pm_domain =
*domain)
>         return scpi_pd_power(pd, false);
>  }
>
> +static void scpi_pm_remove_domains(struct genpd_onecell_data *data)
> +{
> +       int i;
> +
> +       for (i =3D data->num_domains - 1; i >=3D 0; i--)
> +               if (data->domains[i])
> +                       pm_genpd_remove(data->domains[i]);
> +}
> +
> +static void scpi_pm_domain_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       scpi_pm_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int scpi_pm_domain_probe(struct platform_device *pdev)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -105,9 +120,10 @@ static int scpi_pm_domain_probe(struct platform_devi=
ce *pdev)
>         if (!domains)
>                 return -ENOMEM;
>
> -       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
> -               domains[i] =3D &scpi_pd->genpd;
> +       scpi_pd_data->domains =3D domains;
> +       scpi_pd_data->num_domains =3D num_domains;
>
> +       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
>                 scpi_pd->domain =3D i;
>                 scpi_pd->ops =3D scpi_ops;
>                 scpi_pd->genpd.name =3D devm_kasprintf(dev, GFP_KERNEL,
> @@ -115,7 +131,8 @@ static int scpi_pm_domain_probe(struct platform_devic=
e *pdev)
>                 if (!scpi_pd->genpd.name) {
>                         dev_err(dev, "Failed to allocate genpd name:%pOFn=
.%d\n",
>                                 np, i);
> -                       continue;
> +                       ret =3D -ENOMEM;
> +                       goto err_remove_domains;
>                 }
>                 scpi_pd->genpd.power_off =3D scpi_pd_power_off;
>                 scpi_pd->genpd.power_on =3D scpi_pd_power_on;
> @@ -126,15 +143,22 @@ static int scpi_pm_domain_probe(struct platform_dev=
ice *pdev)
>                  * The SCP firmware itself may have switched on some doma=
ins,
>                  * but for reference counting purpose, keep it this way.
>                  */
> -               pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               ret =3D pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               if (ret)
> +                       goto err_remove_domains;
> +               domains[i] =3D &scpi_pd->genpd;
>         }
>
> -       scpi_pd_data->domains =3D domains;
> -       scpi_pd_data->num_domains =3D num_domains;
> -
> -       of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       ret =3D of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       if (ret)
> +               goto err_remove_domains;
>
> +       platform_set_drvdata(pdev, scpi_pd_data);
>         return 0;
> +
> +err_remove_domains:
> +       scpi_pm_remove_domains(scpi_pd_data);
> +       return ret;
>  }
>
>  static const struct of_device_id scpi_power_domain_ids[] =3D {
> @@ -149,6 +173,7 @@ static struct platform_driver scpi_power_domain_drive=
r =3D {
>                 .of_match_table =3D scpi_power_domain_ids,
>         },
>         .probe =3D scpi_pm_domain_probe,
> +       .remove =3D scpi_pm_domain_remove,
>  };
>  module_platform_driver(scpi_power_domain_driver);
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

