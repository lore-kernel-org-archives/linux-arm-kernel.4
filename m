Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7C7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4S4u6L7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WG8Au4nn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=T4S4u6L7eoJTww
	NIbBNn6k5wSOFZOPTXKKxZmw2GlugrDUI0LyJrmPmF+x6LS5+uAf04IsERjI3X8mjVe/6km4VoFfj
	FNKA2r5wI1gVt7ChK2wtKFgMCrHtMBIo73wXmSTB23eu0xaVDUvrJf+NKNhbJOnzCYCtoYNjpW9eM
	qsjK96wYTN8RBud40zmEMGtbD8Ld+liWIdU9zIKZgIDQBAz/Mpza2hXYlBRczM8o4StDXnKL30Ikb
	J5AdJfefadZOHL3aBffUc6w6bxNzZFB854bRS8/kjb/yzHdYYLbeMYD5iUn09NUr6fOJXZV5EswYo
	DUAQQFtsXfRTz0iFDFtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1js-00000000zk8-1oxJ;
	Fri, 11 Dec 2026 14:36:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1jn-00000000zgb-0G0P
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:36:46 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDO51483945
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhnu8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso8836315ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999801; cv=none;
        d=google.com; s=arc-20260327;
        b=Dtf4n1tZ9c5Hi22RF0cN6jki0zgLkZc+8LO5aelJQCmBMBfDCJMsK5MOz3KZrTK69t
         uvFQYlnrfG+SqcQM0JwnhICOy7qpQ9YXA36M5o0lPPjti3rqB57c9EifAocvHeNbANLu
         JDG2+m3Lm5fxN/7h62BNevZv1F1nbA6RB7Wx+oiIimzvBWYzrArQDYUVmPv87ZAtfBXK
         E3lMVhxI5opPRbTZeXsXVfXtDo1LOp1cFESp4uLQALzrFF0m+BNJI2NH+EeR94vHc6FM
         31WD9KQvxWWrMeOT1CuKDnVuVoKMtabZrq/bEJ0XF77AZskouMG9J5j1Tw7o7puqr+wn
         UAiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=vzq/1A9XUYQIebkG8wxcKfhb2tTXjAn+m67Sc8sCQaU=;
        b=jhtiiKR50lBMJ8hfoxAxAImgs5QfE2bPaH993NqqXBa3m57gBBUWwT7zqNmyL0HHV8
         G833kJRD18B6WHWdKppq2HHtnV8YZj2D2Sz+W7658TUFI6x2EccHcSQQdMwIqkSdwbxU
         eFP3woXGi9R6lZqA5P5UyUuoNJP3CXtm35/abGxLhRITflbYd54/fmm9G+GikxwQPEBf
         hqIOLPZLe6k3Ha8x9njl8esE7ZZdK6aEaYERrBwN3j5AINkUs8pIBNZg5XRJxWPeEQcO
         5xrrch5+XPy9r0xRY8tM9uUfLLi27GqVmsatPlmr8dEvNH2R0ZUkGG0/7qNbOS9g64X7
         IRVw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999801; x=1797604601; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=WG8Au4nnfxKTwCFf5jI9MAja1bNnbo5q+WqJ6Dae52HsWdP6A0RsJWyKs36JyqwyTg
         V+4Jkb1kqixX1ffrpmyXhmKHlXY5BB6bEIas6YKzXjaiDS2ktkTY73fh4km8Pa99ss5/
         OmZIm5Ggh8pvkZ622l9/ZGOhEFxKvsSdbBvSWlSqxg/G0w2w8O9NT921p/WZ0R6dCFb9
         zLRmEOf94SOFwuGa8tJqvbo2U/EjxFnFmi3WZD+k+vJV9/reYp7HOfR5iTjf802w4lRN
         r5wKMBAkU46K1bi6yd+nLQYclrcTorSHgAhkdhU4oXoSfb0pi1Koz3tdkl/2NlVVVzEH
         uSVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999801; x=1797604601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=ggr2/pfiwCH9a+nhe/c5lO9pVmcZYkoS/yyM13luuIMXdT/9LWETCbJ8yYVlf/Blz6
         NQCm2/vbQ6khnT8E8+3PiLUzs7RH1dj2ho8dzXO8HwEpfNLYYaU7/KLSRcuv4076/A+p
         mUlywTX2EiClmL5Uu503kZRu2J8ypXB7Z9IiwgJaxUWvOzQfeUN1JH7icS3uhslQ9Cp7
         GXiHXGomvJfIpOlG9jVUVR1KLIKKJMQzZI1JUXRHDUVFoN2dKDUBSpQTeUmL9n0XiHDd
         tGADOTc8Nkjg5jDpJRNWvWaGc9sYKM9Ghn0CQ3llF4rvfOf/Sm7x3QsC9CfgpHYqtBIe
         uzFQ==
X-Forwarded-Encrypted: i=1; AL+hErGxshxQhLUEi08/6BRGF6DDsX65z6Mzbf/HeRI1ZSQmANbA2VAmaGzu3c3aWUBiYTdAQzr/9dyNQy8i43hvnsiX@lists.infradead.org
X-Gm-Message-State: AB4q+uF/MNyFbnB3HHFWb/QE+1tikUEWYrnslKr6wSTtrgtF/dtswYTb
	0anns3y7+ExOkKNfrG/zT+Nmscq0qWUbQOYsq4awUIpC94Cn96ombsGAcdH+zHfyXPk/UbGXgLF
	k8ZuVvlbvBFMIzhc3ufsBQ+TI9cspdueNkzExuPRmjMkMKaIKspzatpsQkQdqL5faRiwi53Rp0v
	NSoBOe7tQt6ZpA/oXF/Ilqdgh8NOv7knODtpFD/l89HaIPksax3zGL
X-Gm-Gg: AZFdTZfSQXLamy9Pg69D6XKuwGHhZ2eBhHFfUd6gFY9l/9reO0DsfpImhStdyj+IbXh
	1dMkCO4kUIk/h6Xml9bzAo0I3g88O09TEUbd1Yg3Io9VxZzfD5v+TpXItQy383vVFkt0qEb5huS
	4sp4jwXxnoDhECVi9hYtZ1Z00GcDETm1Nps4p+07KTRmOyfI668ZNnDah8HxmMt3xIt106
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29221035ad.28.1796999800503;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: CyVNmCrgKxU4X3SbnLjQ7nbFv0TxVf40
X-Proofpoint-ORIG-GUID: CyVNmCrgKxU4X3SbnLjQ7nbFv0TxVf40
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX2KOcIIejBeZW
 +0sjM7VZ095pI6GuKp74kSd47CQEEc/QpwYEUA94Skj5njuElBbUvw0GAZ5GC7wDjCFY3ZFinlI
 Imdvya5FwtVcby02G+yatPElYO4xHKpmSKTARBivjOFa31F0G0WteS1mxwvevj2fH/1ULHwmGjf
 zEHmv/6eCu3LklVngaazR2cjQxLh6KVrBCesJ7IiBxGTpAU5Qs8G2jtiqKq+Rds1C2QRLp7r39c
 Aavs/cA2d6soG5v9JAlvfjbAwbsQpi6GE0VvG348RoMFuDHb/KP9Kj23MLFo31CTguwOQnEy2Da
 jbmi5v1IZpSun2Lk1osGblfs/vUPXyjeiXS7osFSUJB3bjPtET9dt0hBEctFBKdziu5HktpuyHL
 sGYPe6JzTyN8dGXM/HVXdFbDsibAJAZfGts2TK8OhX1nLEtqxxVx5R18Q9d4iN4wVQ6kKj0G5wZ
 OnhIEgG66Rb7T/0qgzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5amX/c61f59+
 B+j36zahsm8vaO5G+nq4ih9hZ3uipF+72Wz+yYaFsK5UCT2MrKDYW82elgLIGYY+XDLdB4Qv/An
 ekN3D8nVn6F0XRDrHQJJjeuRsxND/uQ=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063643_389240_0FF4D9C0 
X-CRM114-Status: GOOD (  29.48  )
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

On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> When a power domain is found already powered on at probe time (typically
> the VPU domain left enabled by the bootloader), the driver registers the
> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
> are not touched.
>
> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> bootloader that enabled the VPU without waking every memory block
> leaves those memories powered down, and nothing in the genpd framework
> will wake them since pm_runtime_resume_and_get() is a no-op for an
> always-on domain.
>
> This is a preparatory change: a following patch drops the explicit
> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
> power domain to power the HDMITX memory.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

This looks like a standalone improvement for the pmdomain driver that
I could pick up for v7.5? Please let me know if you want me to queue
this.

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..b3ae5cd7bea8 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_doma=
in *domain)
>         return 0;
>  }
>
> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
> +{
> +       int i;
> +
> +       for (i =3D 0; i < dom->desc.mem_pd_count; i++)
> +               regmap_update_bits(dom->pwrc->regmap_hhi,
> +                                  dom->desc.mem_pd[i].reg,
> +                                  dom->desc.mem_pd[i].mask, 0);
> +}
> +
>  static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>  {
>         struct meson_ee_pwrc_domain *pwrc_domain =3D
>                 container_of(domain, struct meson_ee_pwrc_domain, base);
> -       int i, ret;
> +       int ret;
>
>         if (pwrc_domain->desc.top_pd)
>                 regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain=
 *domain)
>                                    pwrc_domain->desc.top_pd->sleep_mask, =
0);
>         udelay(20);
>
> -       for (i =3D 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
> -                                  pwrc_domain->desc.mem_pd[i].reg,
> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>
>         udelay(20);
>
> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_=
device *pdev,
>           * prepare/enable counters won't be in sync.
>           */
>         if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_po=
wered_off(dom)) {
> +               meson_ee_pwrc_mem_power_up(dom);
> +
>                 ret =3D clk_bulk_prepare_enable(dom->num_clks, dom->clks)=
;
>                 if (ret)
>                         return ret;
>
> --
> 2.56.1
>
>

