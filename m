Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC154606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKqvO1Lz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+DnjDGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d58945WQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=; b=EKqvO1LzdRcZyB
	9C0TQRaP//86xQCqDO9SIlyQcxNTFAoLF4tqMHmjSR2KPSFefy/Y0qGoJ9MVOcnDtc5Qq6FxzA4Gl
	pQRmobsw3CN2rmgvd+aVvb/Zmp18PpVNsK38RhqmTuExJA8TzMhNw1wC5CAFT4rg+vrmCxXbb+Uvp
	M/L4mC4X1WZndljuC4Tb7SBnbHsy/q8Q1RlBOIyAm1Sy460QG90cRi9xweepgR7oZDEkDf+gUkI1A
	xrY70ARJA71MtVMzc0Bbpcv89tbvSzkjS+TbdanBGRlt+il3ZQKWYRxOqNehCZCmOgiAhisGaQVnE
	DG6IK5n0cOFetHenkx9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiCX-0000000GAIS-1gL6;
	Thu, 10 Dec 2026 17:45:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiCV-0000000GAHk-1Vws
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:45:04 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADSUXE3749395
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=; b=F+DnjDGfvj/0fGrc
	fV9KVd7BEShT8zKUZp51UmL7d1L3vxbRusLsolLYFOmLRv57VJmnskL9pTBwpseY
	q+PNtpVmWQf1cIFyb+dCt+KprM3Zn8xvlUszU8TGpknBYVrXx6A5ZIKa+WnN0oZe
	hzwsqmCjSNsb92e+WRQq99AK5S0akMOxDv7r0FzGB1TQXDFFBibQYDrPGc4hkmb0
	/ZEYsV9tgUZGs7hF+B1Ynxv2iEYZsrxRy51v375QIXgAMM0qTmh9QegE2YKB7IoX
	NQA5Og/eZLCVavD2gTnBuncwTfN9+CV+DS12cV1p4n6O7BfoyKHtoSdzHukQoRaq
	aFCj6g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpjr3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:45:02 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso78234a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:45:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924701; cv=none;
        d=google.com; s=arc-20260327;
        b=mAc8X6v0mgwbea3xo6uIkkYRJbQw4iwhc+voE2ekMB+u0ArDC+mkEfiXmpmuy8AZhh
         iEfv4ZqVCK+5nQv+yLP1c7DNjpA29AxTDRSywtx3xZYdb53Xfv70maPyx7cGnZ0yVftY
         lEBxuKMGEyGRLL3ViNYibiXllNbBwOSElZmlCRGiv8Yl344iND8PPSgoXXg6uZr0Qzeb
         I4Nh/FpFo/TA4JGgZUjx/TcB/GsEkNkKf6LwM/SRJ61Kf1AQBfM6moo4/es+mSHYtdE5
         x2PzuDWNNxfW9mt1gIhmK2ri/0gyudn2c4POCh28F+Hkf0UTXXpNBzQNsfH3NFHfCX9w
         CC6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        fh=uDN61Hu9RAtVcvIBLSPYtiqSeyfWuJniaFZSFefM8RE=;
        b=JiSxBAzSkIaGDcfSCJ/Rckrzpl1cSPcrGDLk1+z0VGci1F0ZiEhUQwDRi1yYxG7g3X
         MZmky4hlR8xuc3aCiuh3SWFTBZzrc4sOOldG7gWZJ1DvCYLUkPebzScJ1OugmwMJuCvb
         cHUyLPH9h/8O/vSmTgkU3JqR9PCgh2ZemXJzMiAhmmIF6/hcb+EAdARZr7OmfDnkE790
         B210mX2GVul0bDP5TDzQme1ysmotYukQt4Iu+KDKtaOVW4J2kcAllX2dlBvOONWWGiFl
         AUkz5mb5TF4FrqzpWvsUbE+Xt+Id3JbFABzwDQ4Obhhmt+sNFcopBe0kOcnqzvN0zZ/s
         WHIw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796924701; x=1797529501; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=d58945WQrSEe7JT8JcjwU2DnwiT3IrCKaikkqaMn5N34u7Jf/ASbkPEqSumlSfW94i
         KQk0KIrEbRKMApk7Kf4NxlOVuexQAIY1TETJklCn4foBduoi4Yg9UYzeoB1ZKTT8ncDH
         G3EfHPiWQQ0bNjNMWCSYfA/YDo+rImxVFTykTahE1VqfTOR/LczHfKS65Y2FqnIsFuGy
         RkvQcOEKN+i333KyifeoKgpI2H+YwfMzwzDg2ukw0ub4nR82sHucsh/10HRF8QdrELJH
         nlqF0BrDPdh/hJSwXgF2rUH3egCWubN/p5RmX83YLIDPeR15Lhvh12QShLZu5ftZ6teh
         sS1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924701; x=1797529501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=F4Rxl0skuvJe2I4vF3GCG1gF4DLJytFUTlnzDTiWkPoYnCPcrLbu65cKgdFubsxyV4
         FA4iJP18bH3ygVDnbSQo42NcljJbxC0BJ7DJjjXjIRRJ/ZSyrMt79TzsllEq3AoQ/5pS
         iXpgRk/oCbHR1IG2vSl0/RVdGWHh7Kso/L2wOgdUJ6OOKRu/kOb7GGUxZXOZ78F7+Dco
         32wQL6tU+gR3l0GNvnBp7wmfaGUM6Ht9QU6eSvIK3NIz7tZV2PepeAOVuYm03XJU5JER
         yNoyCkm4l8KS/hYxvbFn9cD/BYcoBeH1FxnF0pKgvL6OUU9OUdysX0hYVLhGxt7x19vu
         YFbg==
X-Forwarded-Encrypted: i=1; AL+hErFmoJNTnIdQk/rjw8t6ZitO3Rtl/8eYfsGpyd4Vp8Xl3B+lKaV/a5FA/bTgx/uawQKijn/5BgjzrIUFLOSDSVkY@lists.infradead.org
X-Gm-Message-State: AB4q+uHFjCQQJLns4HSUUVor1dnwkBkFYAwK17VEM9f26mdb5wh2KU5S
	6KBPE3Dalpf9WQnMEP5gySoquZP1SY2xBSaK/rCLMned9cGHTzJWMvdDBov8SqBboLvJZkzAGCG
	uYjfKsfG7TwmLdlEYtteEvDk70+6yU7fGjvIXSprOQyZRaZpfMXhFj9LmsUh9BfY3fBYqkYKmbD
	1JJ98q6SN0rgkouliixNKRHe9iBylDY6w74QxpDivTHzQv4nAxuQgh
X-Gm-Gg: AZFdTZeCZuum31PeTPa/t+ZIxrKMi0u8lcc5B24UbbbIquR5VYq90BWYzmTLb5sYKYK
	XlKHfb4Z+mJhj0vqEiIkF1iN2ayKPKzQdQ9E80JI+B9Av6Xjnt2YRNUmP5Ndl32kNwZscMqLrYK
	bkaw7ebcySIrvTfutmZ68kdAkcRZLu5cYf2bLya9dlBdITBdF0RjwU9dhrPw==
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f47bb0ff10mr1089525ad.51.1796924701223;
        Thu, 10 Dec 2026 09:45:01 -0800 (PST)
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id
 d9443c01a7336-2f47bb0ff10mr1089195ad.51.1796924700622; Thu, 10 Dec 2026
 09:45:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
In-Reply-To: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:44:49 +0100
X-Gm-Features: Aa3M54qJ88h7lekT-TbyJCA01EdOiMy7y5A2ukflwTjBqXMyIG8iO4qS2vPyFrM
Message-ID: <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: YoungJoon Lee <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX478bbp+v5ihG
 XzCdZZ+lKATpTiq9dt9Bp9AATsgVQF1Z6j1rULuY0AphRVm0hb5YeATkMm5NumRxiN1hj+6nqlh
 SovqEso7dizsSppAJUCTUwp3TktiH/JlJ7d3PRbt7EXxJJpJIc3VRevUnm1l0XU7p9K1iGIzbhr
 Zwg9sIAiJZEFXBWn81npNvBy3AlRipcPoop0NxhAOUHQoNmnpDT86t7O+UnUeKm4ML2+UlxfB5F
 vq8nu+nzpfOeLt37qDqSHzwUB3pY7Jx0eKxlBLYmH5YoHVVZbvPwyW3njUqKIS8s4TtOYqGCVQu
 aAPHVmq7PLZSV+U0iXsi2T0iqr7jsAruVQLSd6WH5gQbDHAUaXvgqeBOpMwxcX9G6SrjXEkZ7w/
 HhWeZcnV/xNkUZraQDKX4pt8Vt9tlah8y6cLdInq/gIiKVLokPKhFed/CTxQXW5nN1NyptxeA2b
 4tz5j0GH76F2xhBYwIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX3e6fVSAXm6gx
 ms8iTx3nSLDZgFznSwE+lLQ6E3WNqLJrIXtugWuP6i0EqRcgfkNFVsvncmVth/ScLTrQGfZBp7y
 Ygyao2B4stKUG3l6E+NkC+UIz4J9YOA=
X-Proofpoint-ORIG-GUID: 1xXCfz2vB6EEexGw2IQvys-07LriyBPC
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ae51e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=WC0wwKVH1BbVo3JKucMA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 1xXCfz2vB6EEexGw2IQvys-07LriyBPC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_094503_525872_1568AEB2 
X-CRM114-Status: GOOD (  24.34  )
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

On Sun, Nov 29, 2026 at 1:27=E2=80=AFPM YoungJoon Lee <getfeus@gmail.com> w=
rote:
>
> On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
> does not resume successfully when the SC8280XP cluster idle state
> with PSCI suspend parameter 0x4100c344 is used.

More exactly what does this mean? What is the reason it doesn't resume
successfully?

>
> Match the board compatible and the parsed PSCI idle state parameter.
> Let the default system governor select a state first, then reject
> power-down if it selects the affected state during s2idle. Keep the
> DT state and runtime governor so runtime idle and the RPMh
> next-wakeup lookup retain their configuration.
>
> On the same GK-W7X, a power-button test without an RTC alarm
> resumed in the same boot after about 122 seconds. The cluster idle
> counter advanced from 130 to 1014 across the observation window,
> while its s2idle count stayed at zero. This test kernel also
> contained the separate RPMh KTIME_MAX guard.
>
> Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=3Dkebi1OmiVc3X=
4CCdFzHT9-5Q@mail.gmail.com
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Kind regards
Uffe

> ---
> Changes in v3:
> - Replace the DT node-name check with the parsed PSCI suspend parameter.
> - Check the selected state after the default governor runs.
>
> --- a/drivers/cpuidle/cpuidle-psci-domain.c
> +++ b/drivers/cpuidle/cpuidle-psci-domain.c
> @@ -18,6 +18,7 @@
>  #include <linux/psci.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
> +#include <linux/suspend.h>
>
>  #include "cpuidle-psci.h"
>  #include "dt_idle_genpd.h"
> @@ -44,6 +45,40 @@
>         return 0;
>  }
>
> +#define GAOKUN3_CLUSTER_SUSPEND_PARAM  0x4100c344
> +
> +static bool gaokun3_cluster_idle_state(const struct genpd_power_state *s=
tate)
> +{
> +       const u32 *param =3D state->data;
> +
> +       return param && *param =3D=3D GAOKUN3_CLUSTER_SUSPEND_PARAM;
> +}
> +
> +static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domai=
n *pd)
> +{
> +       unsigned int i;
> +
> +       for (i =3D 0; i < pd->state_count; i++)
> +               if (gaokun3_cluster_idle_state(&pd->states[i]))
> +                       return true;
> +
> +       return false;
> +}
> +
> +static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *p=
d)
> +{
> +       struct generic_pm_domain *genpd =3D pd_to_genpd(pd);
> +
> +       if (!pm_domain_cpu_gov.system_power_down_ok(pd))
> +               return false;
> +
> +       /* The firmware fails to resume from this state during s2idle. */
> +       return pm_suspend_target_state !=3D PM_SUSPEND_TO_IDLE ||
> +              !gaokun3_cluster_idle_state(&genpd->states[genpd->state_id=
x]);
> +}
> +
> +static struct dev_power_governor gaokun3_cluster_gov;
> +
>  static int psci_pd_init(struct device_node *np, bool use_osi)
>  {
>         struct generic_pm_domain *pd;
> @@ -76,6 +111,13 @@
>
>         /* Use governor for CPU PM domains if it has some states to manag=
e. */
>         pd_gov =3D pd->states ? &pm_domain_cpu_gov : NULL;
> +       if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3=
") &&
> +           gaokun3_has_cluster_idle_state(pd)) {
> +               gaokun3_cluster_gov =3D pm_domain_cpu_gov;
> +               gaokun3_cluster_gov.system_power_down_ok =3D
> +                       gaokun3_cluster_system_power_down_ok;
> +               pd_gov =3D &gaokun3_cluster_gov;
> +       }
>
>         ret =3D pm_genpd_init(pd, pd_gov, use_osi);
>         if (ret)

