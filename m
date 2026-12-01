Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA85606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WKqr35Yl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjvzCdIi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2Bf4ucK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=; b=WKqr35Ylnpen9+
	6J0h4MYA8mGsqoNHLvSYeiGM4zCvxsJqzXeK47nwikziQaWOJSs9NAIpPcX8lfTnOrdd3vDd5QmsN
	d7Razeydasvxtrdfwi8DIHD76oRY21TFwFHGfuBBDpS5D7Ui8Pjz64n7OaV/yBterN7lkpNF8OJnh
	L4sf2rduadWcFGQPD6t3bEC8neO5KFamSW/K/PRtitsi613BcT75yqK33YN+pntZDlw5P8XTMFO0W
	QX5qiJ/mRfONY19DNgnpL6C9Bl0dgv4uhwaVqdHh/ySh2F19oMBAas1ysu418H65JbpoRFJXt8zf8
	hfc1eZePvCnsdP2FZcrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKi8-00000007IKw-0OKG;
	Tue, 01 Dec 2026 10:03:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKi5-00000007IJb-1l2W
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:03:43 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mhul469121
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 10:03:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=; b=WjvzCdIiCV3whJJw
	FKPU1qs0GvY/cF4MDSDTOTT1bqyBlItaEiZxm24fDckNw+nxxH+j4r3PJJt3kNxI
	RPz9UyMo5GZyq77IoaoZT8P2elwU0BxOCd2EruBol4suCVZ+YdaSNn6nPtkzGWIN
	8qi3GKO7zIE8pX+IRM89bm4fEF9q9EV7ltt4rfQvGUgqYdJ1IEXTGmKFa9gnJ5lE
	3qvFcHRrKNuJAKv8febwFqkKhaQjKWqC4yepbu/S9Ya3V9Nlhm6Yc4xMCu2AEgwE
	9qWd4sq+e4wWJiARmenTDdMlwa8A2VYmouJjj9uAQin48g7Mbxp+ZykX95qftHio
	u2IXaQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20thu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:03:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so8036280b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:03:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119419; cv=none;
        d=google.com; s=arc-20260327;
        b=jkVc9PW5Ey8ODD/3f4+QbxCtWgqYV2UOuGTiL42k0tNe+h/Vbj/nXV4/YPkMrrwbYZ
         E/Dqc9JfQL/gyeCo9TOHxhfdpOpi0uleVaoszbnGyZCpeZ0ZjOEfdg59QChXpt54OEqH
         WAuF+sp5u+L7rK9PVfXYbsjCv+f4Ogz14DhldgxISdAUxQEIAd42HVCsyX14I02069e/
         WsR7ChrQ6HDMB6IOigflMNFL7zV8Mqi+QejUeilil0dMOXKbCEEg1Tb46PKf1qlRbTN0
         tbsVwA75ouzjS6BuEW0RJ5pyOHKSMw0BWqjGvMo22qY0jqpSzMrjKdxOF6A1tk7hTTOw
         yh2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        fh=N4JMCb0U1qEszWA0gjzQeF4SGtneG0cZ3uoGwcW1sD4=;
        b=ax9HcsOVE6rR/x/AMmjkWRxAYwKHCPzk0jPz4QnTAB/R8zad54LniBVqiRaW0VSm1q
         /1iH716BliUE4mWui/4yZCeF/wpTMJbzQ21O66CY9f8Tv8X58egu4VQQoqnyxU5aH5EM
         5E+ekamQEsIu29+ODk/YdnFVj/LOTBxq6/WOPM/a/utRkRuwOb7GZN1Kh3DTxxvPZa4y
         pEsa0Y+hohRlUXk++Ib8gEkEN9weF/ChUs5T0Z9vZZBFYybi58+4rRQSDjKlLCYA4obV
         9WmmvjdTwK8KpgbJNmzInme94qfMEk67FmKnZiD5DDa0AblnWWBonORqCHv7RBdmrVcZ
         cTVw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119419; x=1796724219; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=h2Bf4ucKz7c0Pz13dDXoKLq+yXnl5LH2RN2HSOn97aDmTF4bAst+NySlAlZU66lMcH
         mgL45hGSi77KCzuZrPXtxl88fiUJ/DgZsccAtTxxNmW/T8pvsE93lV4dCHj5mIBmn46R
         +cXE9zNnv+aoG8CsVw8Ldrl87ED0HcUBRRwip19Aan+fz5mMsERbD+i8N6q1bmomaCEb
         b4ezOz323UuJVHZssg8k5Xhp/Gd4ELy/Lxbd+Sk8RMLC1B9asROZA/boiccBzdtZ7GqG
         L1/BCOAW+XhIba9U0ffOjS1KP0v5jh0X3I9WYXmQ3HuibA9ME4V39UMHsPhOBM1piQtD
         Dv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119419; x=1796724219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=YytAJ/+Fz7urpGFE2p3SP5v40dGh5G9gWbHfY+tQqUVQ4Pgkr+RCQI8V2Gcyr9sJCJ
         kYJTTGcd1IWvV7STKTsIGZ17ChbTsfU0K9QG/w96dAFJ12u1CBw+DBjRkq4Cx/1a013L
         +bg36mF+c2h/szG7yIMje4QzO+i/tj7SFfBgimzexuK9APBWADiQPOHPoePMwHZOohHb
         Bw2Vc02u8gTeoa1UsKiNqDb40NFxXspagrwrenUSvMm2xgeYmmiC11crrCHtbtyySbUm
         t+WYzJIbKyqSm+1FL/TY/yQntFG/i74dpbJ6kHZuS3ui8bmL8kiIS7FbQDfy7oUe5wGb
         UQRQ==
X-Forwarded-Encrypted: i=1; AL+hErG8hrcHYSUOhJQxVTUNmNlj2D4dPjSYt2oeqQYbYmmL1Oiz346nfDav1JGMwhwcXLv7huwxk8J36gOubZei06BE@lists.infradead.org
X-Gm-Message-State: APuU4Z/+v6gyLTjziBr7FGRCPBUMTthtRNgO647LkjWrTjA/jro2TkXR
	F/T6UOZGk+nahQUujxWUkzLsJxiYM1pdR2Vx5efo5tYEmbAtNTru1LtMW5Uqy3CPgg3eON5Hz3h
	HMDFt26VtHOwyBG+LZNKBEPIGplwrnJc3MKdn+c3B3GdmpbWqSv+Oc6v0F5jvI7U2lJkxq1RCf6
	evR9aG8xkrl5vaNT75q65IbNWgOTyhhzBGT1PSkIB83yhMk5VmqddJ
X-Gm-Gg: AZFdTZcRx+N5fEUiO0dWpFtMx+LY5wDBKP12v2laA9rIhzIb6o7tLkdz54xZ+TBR1PJ
	mv7ojeX8qh7RMZyrVp1Hab+EbJHvFfD5YRbfgwoDDEjACKhwZIpndmCeKtS/7vefPgORVToDMJq
	WQoZSKgpXmLYKH2Blf9ahUSp8eTCi8gCCsYIbSx+s5bUyu9xboALtcjHHfIg==
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id d2e1a72fcca58-8c8792b667dmr27545640b3a.3.1796119419051;
        Tue, 01 Dec 2026 02:03:39 -0800 (PST)
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id
 d2e1a72fcca58-8c8792b667dmr27545600b3a.3.1796119418279; Tue, 01 Dec 2026
 02:03:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:03:27 +0100
X-Gm-Features: Aa3M54qZHFwVAe8Vzh2jpQRJ1ntXmAvjeftblj02Efk53ohqvLs4wixDj2mqhSA
Message-ID: <CAPx+jO-Dqw94c5xbT3f10bcwS5pzzsNcsT7RU43KCmp=STpDhQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e9b7c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=8b9GpE9nAAAA:8 a=SRIYwMtUNH451uaLisIA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-GUID: XOKfoEUjSOzly1qpAErPPR_bbifvy37j
X-Proofpoint-ORIG-GUID: XOKfoEUjSOzly1qpAErPPR_bbifvy37j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXwCwnPGL+7m39
 FdZ5B79P02h46sBrPJXWBgrdoUnlN0/pf2ZHNubARSmFQAhg31g/VpjBvHuEbY1Q/j5XF55bGrs
 1007Jan/Ulhgr/cji5IktjNWsdAqVNE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX3lDwODBgGZRM
 g6AKd/jMshSTOwK5t/6nL5SYOH9cXzfUx4dI29JwVvdr5PY6g6RU9uDIMft2tYBCN2Iry32dxyY
 Kn9IzLrjZK++1DFKQSitFGGScYcApqORNDLB+ihhwS5ve+PniS3gFWz6AZryGxLJCkitWL0cSTE
 R9lgcVcvSLdodGe2y3MXK2V2wu74eecB58kQ0CNHhKvIE5IiqGpHR6C2wpI7VIq667gFfSq6VTk
 ROU7I1SGACzgGbBj14ZjQbWcCYhP6BjrICb19CFdAYJZlI0A8E0B338BcHqAuzDemb33lm58s7c
 HobCUk/vN45fDEeRXCFtjZSD+JErboMOIaBm9ahfQNlNFMr/Alpivmw4gdYxeZ1h4NuCA0C/IBT
 U25L/CmQz6zFhIyjLj3g5veO7OIc8uv0zPgb180KyenZdWf7g32tZms/CTS7hOKIuYNB2DFJdfP
 GjYeKj1Mrfr0UFeXK8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020341_759298_B90B2150 
X-CRM114-Status: GOOD (  36.96  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Register the STM32MP D1 functional-dependency domain as a generic
> power domain below the PSCI cluster domain.
>
> Devices attached to D1 require the cluster to remain active while they
> need their RCC clocks. D1 has no hardware power-switch operations and
> does not propagate active-wakeup constraints; wakeup routing is handled
> separately by EXTI1 and the retention domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
>
> Changes in v2:
> - update commit message
>
>  drivers/pmdomain/st/Kconfig             |  14 +++
>  drivers/pmdomain/st/Makefile            |   1 +
>  drivers/pmdomain/st/stm32mp-pm-domain.c | 128 ++++++++++++++++++++++++
>  3 files changed, 143 insertions(+)
>  create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c
>
> diff --git a/drivers/pmdomain/st/Kconfig b/drivers/pmdomain/st/Kconfig
> index a77a70211f61..da8a54d44158 100644
> --- a/drivers/pmdomain/st/Kconfig
> +++ b/drivers/pmdomain/st/Kconfig
> @@ -1,4 +1,18 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +
> +config STM32MP_PM_DOMAIN
> +       tristate "STM32MP PM domain"
> +       depends on ARCH_STM32 || COMPILE_TEST
> +       select PM_GENERIC_DOMAINS
> +       default y
> +       help
> +         Enable support for the STM32MP Power Management (PM) domain dri=
ver.
> +         This driver implements a generic PM domain for STM32MP SoCs, al=
lowing
> +         the kernel to manage power domains for various hardware blocks =
using
> +         the generic power management framework. It is typically used to
> +         control the power state of devices and peripherals on STM32MP
> +         platforms. If unsure, say Y.
> +
>  config UX500_PM_DOMAIN
>         bool "ST-Ericsson ux500 Power Domain"
>         depends on ARCH_U8500 || COMPILE_TEST
> diff --git a/drivers/pmdomain/st/Makefile b/drivers/pmdomain/st/Makefile
> index 6d8b617eb834..0e8131b7fe9d 100644
> --- a/drivers/pmdomain/st/Makefile
> +++ b/drivers/pmdomain/st/Makefile
> @@ -1,2 +1,3 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_STM32MP_PM_DOMAIN)                +=3D stm32mp-pm-domain.o
>  obj-$(CONFIG_UX500_PM_DOMAIN)          +=3D ste-ux500-pm-domain.o
> diff --git a/drivers/pmdomain/st/stm32mp-pm-domain.c b/drivers/pmdomain/s=
t/stm32mp-pm-domain.c
> new file mode 100644
> index 000000000000..1a6393840f56
> --- /dev/null
> +++ b/drivers/pmdomain/st/stm32mp-pm-domain.c
> @@ -0,0 +1,128 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Implements PM domain using the generic PM domain for STM32MP SoC.
> + *
> + * Copyright (C) STMicroelectronics 2026
> + * Author(s): Patrick Delaunay <patrick.delaunay@foss.st.com>
> + */
> +
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_runtime.h>
> +
> +struct stm32mp_pm_subdomain_link {
> +       struct generic_pm_domain *domain;
> +       struct generic_pm_domain *subdomain;
> +};
> +
> +static void stm32mp_pm_domain_genpd_remove(void *data)
> +{
> +       struct generic_pm_domain *genpd =3D data;
> +
> +       pm_genpd_remove(genpd);
> +}
> +
> +static void stm32mp_pm_domain_release_subdomain(void *data)
> +{
> +       struct stm32mp_pm_subdomain_link *link =3D data;
> +
> +       pm_genpd_remove_subdomain(link->domain, link->subdomain);
> +}
> +
> +static void stm32mp_pm_domain_release_genpd_provider(void *data)
> +{
> +       struct device_node *np =3D data;
> +
> +       of_genpd_del_provider(np);
> +}
> +
> +static int stm32mp_pm_domain_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct device_node *np =3D dev->of_node;
> +       struct generic_pm_domain *pd;
> +       struct stm32mp_pm_subdomain_link *link;
> +       int ret;
> +
> +       if (!np)
> +               return -ENODEV;
> +
> +       /* The OF node must specify us as a power-domain provider. */
> +       if (!of_property_present(np, "#power-domain-cells")) {
> +               dev_warn(dev, "%pOF lacks #power-domain-cells\n", np);
> +               return 0;
> +       }
> +
> +       pd =3D devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
> +       if (!pd)
> +               return -ENOMEM;
> +
> +       pd->name =3D dev_name(dev);
> +
> +       /*
> +        * Domain based only on PM clk framework, no GENPD_FLAG_ACTIVE_WA=
KEUP
> +        * support, the wake-up path is handled by interrupt driver with =
its
> +        * power domain. GENPD_FLAG_NO_STAY_ON as domain no required sync=
 state,
> +        * domain allow low power modes even if devices are not probed
> +        */
> +       pd->flags =3D GENPD_FLAG_PM_CLK | GENPD_FLAG_IRQ_SAFE | GENPD_FLA=
G_NO_STAY_ON;

Do we really need to use all these flags? I can see that the
GENPD_FLAG_NO_STAY_ON makes sense, but can you elaborate on why the
rest are needed here?

> +
> +       ret =3D pm_genpd_init(pd, NULL, false);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to init power doma=
in\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_rem=
ove, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       link =3D devm_kzalloc(dev, sizeof(*link), GFP_KERNEL);
> +       if (!link)
> +               return -ENOMEM;
> +       link->domain =3D pd_to_genpd(dev->pm_domain);
> +       link->subdomain =3D pd;
> +
> +       ret =3D pm_genpd_add_subdomain(link->domain, link->subdomain);

Rather than using pm_genpd_add_subdomain(), I prefer if we could use
of_genpd_add_subdomain() for cases like this.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add subdomain\n=
");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_s=
ubdomain, link);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D of_genpd_add_provider_simple(np, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add power domai=
n provider\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_g=
enpd_provider, np);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D devm_pm_runtime_enable(dev);

Instead of enabling runtime PM, I suggest we call
dev_pm_domain_detach() here instead.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to enable pm-runti=
me\n");
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id stm32mp_pm_domain_matches[] =3D {
> +       { .compatible =3D "st,stm32mp-pm-domain", },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(of, stm32mp_pm_domain_matches);
> +
> +static struct platform_driver stm32mp_pm_domain_driver =3D {
> +       .driver =3D {
> +               .name =3D "stm32mp_pm_domain",
> +               .of_match_table =3D stm32mp_pm_domain_matches,
> +       },
> +       .probe  =3D stm32mp_pm_domain_probe,
> +};
> +
> +module_platform_driver(stm32mp_pm_domain_driver);
> +
> +MODULE_AUTHOR("Patrick Delaunay <patrick.delaunay@foss.st.com>");
> +MODULE_DESCRIPTION("ST STM32MP power domain driver");
> +MODULE_LICENSE("GPL");
> --
> 2.43.0
>

Kind regards
Uffe

