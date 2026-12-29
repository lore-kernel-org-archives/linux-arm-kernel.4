Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EBF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bjfUuxyu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEtU6/wd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=bjfUuxyuyWvhxg
	0R+F6Ublxm4DFQJFci26n5P9JGD1Xlkl7LrWyHUNIom+ngn3M9VrIYNCrT5buwv82HNdyuu4oZN3L
	/tG9xX0DpKxLXE8pc26shJuEOGhnD/cVoq88xQ8v+6LJY+6/pD5cHft9shOZXuQWMIyBizeTFWeZD
	qItf1R7LVZoRy7+maSNnSla66/JAXHoHdXtKNfoQaT6Mto7cBb4I/NUiIds1zuEK9G8EXsAqNdIxa
	SpDp+JUWdKSUvmRi95cXSCmPaLvsdaPrupglnAjm+VU0vWBmBSndQOJbCZ9glHqQzSOdDQXNQoj8h
	wSoM2LFqQlwvTyvCKoJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWi7-00000003xqA-0IO7;
	Tue, 29 Dec 2026 12:53:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWi4-00000003xp9-2HXF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:53:50 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkrVJ2066682
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2yce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:53:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso5868987a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:53:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=RlW/EYqdFdvluu13Cw+9btmMPAL/h7OPj2EFKQO22v4OLURvwRGZ17lBjycKkbRbfn
         AuqLGySSE2foCggMZ3fhJ7GGXju2Kr5ZGKK1/NDMBwe8hRJ1qiA6+INHb4ss/0mrfi0m
         jZuYVvBYuT54sboiU3GSCrgDgdBBsFM2zwm/2bD5h0w4xSzAnngjuG3SHh0iJucoF2kT
         Y87Crpi/DDel5BlBLanrDWlhfWPkl+zitKXmhtjBgTW/FygCYEJq71EbvqeIBu6jUDxi
         C/oNPiPsAVVR+XooFDwys7IKtABj1B6aWM2HPDj6vDw4UAsIvMTyaXtzXZ92Rjw5kBod
         vgqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=7EVnAYrm8v0mSCRCk7jpg9a7NrbyRSgKDU2/bxfr5oU=;
        b=hgRBG0e+HtknOJwSUSNyRK0PdCw+tBPhEcZDvNM+tbMm3rnpfHONbUis+imddEKfM8
         6gNoCAyCO5+NuwG1H0+ZZ2Is6DcbKW9qSzDGR48wvO0+qHYrrKa1GlxUeaDswqaJfi0I
         1zRvI45m9aXZLcZXRm4saUrsBf4L7VyBLbTzKYYSG4Qos/q7UKH5uCDiI42pwR5KAlpj
         C2QiglGwY9nKhUmRcaVyoDrRO+2exbCCbTz0QkN37e6xEKGtsDTxi8C4RcFPY3P1QRDF
         MpyuO0IW3wE5t57/y6IsVoG1OQH/xsRRXWMb1YjmQwt5qicLHp1Xi0n4seyh5tvs0M4F
         wY+w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=MEtU6/wdkJGsIkD47IShSgqPZSNohGbuwSgXsKkPiO6U1L65LKgEGPREUV3AhBiUCZ
         gfnvrDBB/6l7xFJyMRZhYC4VGDQiJwepSh0cH66A9q9geY6/g147v/sx+5IbQK982AXI
         Nsjfx/28pHXLbpkocXVXKSMNOCby9xiM8dCf1yGv9zGlkyNGwXmnzsGcgK7Iiiw7W2vL
         IkYhUB3S3GvHAeIcgfIxgyL9D1UTzwj6O5bwbrFJRCVeOL/Nv6rFsCFksiHSL/+5vwwE
         NyRB97ks4qEXO8TDmQDP5c+bFHLFME1RjHO5GFEExAN9yRGk06RFK4XWvzUkj0Vx2giD
         raHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=vK7oQLSBpGPb72660/R7t0EVOmYHFVsxmw0tP24oG5iRNK2QcDzKE3BKPQYGW341cN
         p9ZjoyKJEd1yez0XlEfOGUpphU9+sVOqlAb/Pouq3NHIvIl0nx1wRzZlG4HakYewgMzF
         Ql68QSHgXiAwD1bcxSXZWzePHwUmWf/vaZaa4wZNWmgL5YQQFt3aYnhOGFvzIDQfbdL9
         BFyNxJIxdFHcZfWA6qxzpbEmupqcVQh9PZb6ar8B0y1Py/DimpWXWJgwM2i47ji3Dr6l
         cPkWcc7z3dlC3yXi6lMH/KRM/ieL+iEruasdNynviKlmMRu4bH61luhDFwUJyvYwC9ff
         uP3w==
X-Forwarded-Encrypted: i=1; AL+hErFnljxdxjusd9OhRRASlbAiWXnRHjuhJ5VZvq4mthdjbGYX2nP/19BXrKsg3M+nabpwYUzBZn9SgmjEd+VnWlWS@lists.infradead.org
X-Gm-Message-State: AB4q+uFUGVOo4UlrQ1hhFEv+Ituz1sW5tpcmM+9aWGQmzbUgUOfG8/Y5
	gvCf6j9xWmvbbtyy2ia5SjFhDvgCz9sZXThLq1bPL7rAhjQI7DyPsOKZMM0LeE2E20TmRvKlqug
	KRe/N3W+VekZ1NbTiMQrfIDs0Wergw5i5ThSwdEO9OrAzZSnMxAqoncO39NH670Poxg/jdPkCeY
	pZ9HUJUQKYMuoRgkhBxkfrE+rJ1+sUiK2UhICghcEvfulfZpXo9roi
X-Gm-Gg: AZFdTZfqsVgBujPjXlHSdjStmsXNUZOlEa7hih2uS8tcT4Fa64ml39TV6D5p8d1bFtG
	O2nUKqomIFD13UQtuB02pqwxL4C750e7lHiBVaECmwHEGs2EGn/X9MoTFi4AR9lc6tQVJPe7TGY
	mdiZ6K6RHPxLWoQCB72E4w0S7xn8xW4PBKvu5ckYkqfkvnLygo4t62afhAN81nVUSIFBFw
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867480a91.1.1798548826184;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: P0z6WSMUU7Bkiwz5zy2dRomSD6pXdU5B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXxIpgNq8jUjgp
 9eQ16+IV8XVRzf0lb9TzSLW+dp2xjRrn7J4159uVW3pZONuJiDU783CSY76MZjL2fKfUVZrTcMz
 RtnW7vlK85YK+mPcuc1248/e3g3lp5Q=
X-Proofpoint-GUID: P0z6WSMUU7Bkiwz5zy2dRomSD6pXdU5B
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX75Qin2cD8iSe
 KdDKZLGcFLx4Xr1xwbadPy88CIWZnxklYZynCL3I8bKOgjVQ0pnXOkXMerB8/yiapRZE7symbiD
 xOvyvsS6wmRzzdRUiFpa24qin8qsy+F+I09uptxcfJuLHySCdFk6OIiAiOLbxAsWXSoeQA+uTnc
 PZp0U+ZGjzLtEZNbm/FtSm9u5rSEk24gwm6nT4jAdRGFUjgPT1aLDPlsarvMMhCfBscLzmHbJEh
 2Atb1g/ziUPDivV+pkFe/eD+d0ak7vC6ZE6WuMk5Lo2xqDSasVb4ZTp22fCNTU3WuoyzatL4yE3
 5/7Tx5KLy+6jW3r3DppFUOH0lKshZY16GjnshS/CcdaKelXoPl95odm9RBhUfO45ImFam+jGPJW
 r3PIKPu4EDzt8mqCA3dHuK6oSyQ13G8u6z1blDZAP7kZIwhW46X5vmIV74AcmWSHwvg19OFW3DM
 iwaHjEaR9blJpiOK69Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045348_590929_47F80FB6 
X-CRM114-Status: GOOD (  19.91  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe

