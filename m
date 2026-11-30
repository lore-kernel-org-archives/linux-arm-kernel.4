Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2BB606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nhGSq21M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QqM5UetY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFHFPg+V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=; b=nhGSq21MSr59uT
	UZeJO9cqbQ0bFZV85mwJfoSRKUlyNSgPYL0gk9c8u4/mF+vFxEdl9XhBK+6nJNT4Uivgb2tFrYDOI
	VfPMFSCR1mYDwb0uKcffKTxYu6WFNdnl2Bc//+OrMmP+GBeqBK/STP8zn6lcCWSlq87acfVBDPbqX
	djJc6qiWExa76Bn43jYuKTD9QKFyMGxoIRDU/EwAc7iXyCHvJQfrNYI1i9LGuar95FmFjMltZ/hIF
	0Tha3iX2x3chOisjqwLP0gc7zaeH4ZT0JzvPnkaq2CqifOuKSwBIwBm8T6jHxzhDardDfsLiiI5bL
	I39u7e/gFC3btZ7/vIPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY43E-00000005Eoa-3BP1;
	Mon, 30 Nov 2026 16:16:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY42c-00000005EiF-472z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:15:50 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkFHT1407049
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=; b=QqM5UetYb73/vIQh
	ZBMbJNMSDwwqz1ePml/PoHlkIYgtYOBI3pj5oazZ3QBhEsufK77ICktVnK+KwUx8
	XOXbe8T1fWpuxZ6bFyZ3nEA1NkFuPC8iwwsAGQC6J61vqlkMhFnm0XOrlfAmbpDp
	twh35tIPRZkofuWPhgO3nlHkUfNXJF0uNzPBm/WMyB9br1UjKqTf55mLTOqW1e+v
	/v5IWh6ppyLNBEcMb8vxnXL3f/zBdlGUmBfr/r0d4+mAeWWH7xrzzN83pPAvy4/c
	Y57Wx37xp5OSgIgvMKoMMvKaqfpUFbEKZtA26HDcwLeAh2k4uL2M2Uwvic8et/Ut
	Ci7HIQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj5np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:15:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso6899000a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:15:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055346; cv=none;
        d=google.com; s=arc-20260327;
        b=OGknO/fOstmoUj583KtmOrxS+iFV2r4OEsIJAnQvVqlrnjVzv5Ft6ojbESpsdO++PU
         WwD6o5u1PwQuK+Sv1zTcpbWjfARTyzvFMhD2kVY8XCFmRYOS8fOPqewDJadhBiTCVcqe
         fOICRNUutuLFDYM0CB3qkybhotTBePJTdMryoThaQQKxpH6tdmx+PK1+R89WkBxzvHMR
         fEwMpWPXxqO4Pn78HMWy54bTK0Y9n4kwl+ID1eg12S+bIPJuhj9kXE9Sho5BxjNrfUdq
         1seEgKTQqjHFq7ph3IemMy56jgevoyVpgUBOQxp+hTPHXVoKS+eeEdV+wDGMA5w2wV80
         DtxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        fh=EGjLyDWnS0iyAMBBcJ+bXv2B4W62duPU4CJ/2C4rc/8=;
        b=Myu03Txz6Alszv59LUPFwTV5t+Ax//1TwHvbQeQ0P25wJII0BUNWpaufHokHuaVOLR
         yIx0y8ivoYEaP9fvOlvIb3tXO7YtKKPin1+xXB4/Heib5n4qIaZQlnRfFnMz2DsIjPjr
         sM6XKTYvcU2rmvp9b54y/b6dK2dcbTWSOd9W0yvQqMSchSz0+lDDNlVPGOm/21hzO6mv
         A7Z7+930vol5P5a94WMhdWYSIvLgcDaDygO1kJGQAVrAS94JK0ZmdHg2Gz8xQ9Z/6iKr
         pRK2D4I6TLXi4l1g/9D3BZHp8HhWu1gLfzFoLXQTQtAlKrLM06t5t2AYIff57YoePgYL
         J4pQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055346; x=1796660146; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        b=SFHFPg+VhpkoSOIvlVqkzVdPLWUSRL0ivOdsPqf6x1wjsImnW9AgHBSRYfbDa8J7aN
         cX+6CcFsYO4zhX73+4R67IokHMJl+xFv9SwPjX/R5ZQDnJstp/NmaHuFB839cMzefYoG
         1sJEPwIVIV/DLgoGBnkUXD5TNQ9gGR8jP0SRUbvXaBrINItwrK0F6Pj+/n2Tvxv+FXAN
         PmM/riU6f/pbhlM2jHzPNPGQ5pNqEU2k4IxBoRIGNZT7w3XBdvKxi0i/xN/V3eauVEhO
         dnOHDbo4WhF4Gs0bTVnSZ78Lpzg5z7r0Qx9YrfO1K5i6jCjPYnKiyhOb52XekbhXkuLT
         scXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055346; x=1796660146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        b=pJukpbD0CHw3QIx1doGtioAYxEdZ4n0K6GwefUospuaFGDaBrFG64G0hj5XsYy7TZa
         4SK3Ib+o6ZmyVmpTgzqJpNu91DNDqrLbCa7WNEPbRO+ITlaVnzKE+I8Ye8x99SRRawWb
         2ketVkQZGwCdMO+S8submayh4kTWHWQDJ1kKyYs16RcfDbYgKtz3TZMOQGXRPJ9d3leu
         YqetB4CWexeNG5I6fZbY9mOzW+aW23PaD3ZGJNfXRnVmiMFKUUpn7tU9BIqCerlfUAr6
         EtMzNruNLgwS1swI1rGoKggCnb79CS4xNjygIj/iqyZ9SD630ikNjCXN5Bs1JfNhonJu
         DfgA==
X-Forwarded-Encrypted: i=1; AL+hErF8wVOQOTIEOSwK+REvim5X6Ytp+TtmuEOLmMyVYZceNSpAGORlSbuUasCZ1xYcKWI4LWY68JBCDRnRz/l5YcVm@lists.infradead.org
X-Gm-Message-State: APuU4Z8AGuFuhG27xgunyZ20JN9FL5cDoKp1DQCAHpJA90Rwgej4yObi
	wGd69Ap5G34GSZGM2KmSywxeniEhc95L6QKSbWXnpF0Y/POOw9JwzDqNrvux91Pws8RgE41xbfK
	xl3D0eu5UZsnBnJ0ncgyfF4nPLCde5ykEAWRYIAT8aOCnD6JulohbST7yxXp/l68JBa3vll0JuL
	UPOMCJMMhMuXPh2TvEpq0+q3WRgoej/sy6q7L2bAymH3yehAHycY/s
X-Gm-Gg: AZFdTZeJ9KXRnx6Eew+9Okhl0CrvZBRtnqJSMcMg/eHyqfjfztEhqoaUw7E5whTedU2
	dqStgpQPxdB09BlByA1wXNew9ThvPJ3Fqxtp89O8LYGYwAfO/MvpjhCJ9qz+nryLe8Z/aMqyxjz
	ytuni8W9YIYSyZnJCBAC+uU+F+0a5KHAw3UPsTPGiIi0XQa/9QC2EJN4xXrw==
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr31272427a91.47.1796055345619;
        Mon, 30 Nov 2026 08:15:45 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id
 98e67ed59e1d1-3b41c987b44mr31272398a91.47.1796055345077; Mon, 30 Nov 2026
 08:15:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117020446.19927-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020446.19927-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:32 +0100
X-Gm-Features: Aa3M54rlKd2FofPXbb7YbP9IKNykpSafgjwTSfjZdYreHQCIxOaMz7z2cpTEGqc
Message-ID: <CAPx+jO8ZBGqrLoR=CAuUr6_TmuS9smseK=UsFY5UzfXS5Ss=5g@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci-of-at91: handle clock enable failures in set_clks_presets()
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Aubin Constans <aubin.constans@microchip.com>,
        Eugen Hristev <ehristev@kernel.org>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX+AWk0icVoa+C
 ratTZgp4ugHZClYlLIwxPTRUHQuqaE+lhqRY0WQdVCsNvUfdbXo8uOi4H00pT4rtG+kJ/YX/8n8
 XXgZgVA/9UGwe9fAGu7ZHwtywEKdcEGCRO3oRaqJlem9Ekp+aBgFi+AeZ9wdFeCeWKUD3LSNcAY
 30KQJMm3Oby2o2bFAx/nMzuR+dR2Kem3d3RXN+zkSUwXiPDmIwUvSMcuL7aQdqzDc7nCJC4Ka+r
 +b46W+HFjtxMc1YRU/nnOYZU0QjsW3HP6tUExV//rQTK3t34pMb3N8caYhLLGxcdIHD0asZbPIH
 4YhnKhUXoX8mMlkDL6pJzjCd3GR0N1d3hPLR1OL6xj9+BIY23DQ5gA5AlhkM7HDMDNGfWScspYv
 0/AKe0Plr8a5TboiPfN5bJtNG7RDis3ntCpZkqYl+kmEaDuWDQm5Wj8z/VbEjcgT7eQZQ0hHJAp
 BrIWORyo7oOQ0GiU9wA==
X-Proofpoint-ORIG-GUID: O2GqLl3GQvm2UeAsufT1_JSFUUcR9BgI
X-Proofpoint-GUID: O2GqLl3GQvm2UeAsufT1_JSFUUcR9BgI
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da132 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=R5C9hjxsAAAA:8 a=q6GENxCAplHb-EjahGsA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXzlBpxXKo93EG
 r5DOQe+F6DgZ9ExnynM6kaRgvp5W7TEYroxUJ54c50jlgdnyaJ8i8oSxXnn78tvw3kJ3+TDJj/i
 MLcBP+38hw0ilaB2cnjYfqBR0qB2WpA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_081547_024525_5D3154BB 
X-CRM114-Status: GOOD (  26.31  )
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

On Tue, Nov 17, 2026 at 3:04=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> sdhci_at91_set_clks_presets() enables hclock, mainck and gck but ignores
> the return value of all three clk_prepare_enable() calls.  It returns 0
> even when a clock could not be enabled.
>
> The function is called from the probe path and from the system resume
> path.  In both cases the caller continues to use the controller even
> though the clocks may be off: probe proceeds to sdhci_get_of_property()
> and sdhci_add_host(), and sdhci_at91_runtime_resume() calls
> sdhci_runtime_resume_host(), which accesses the controller registers.
> Accessing the controller without its clocks can hang the bus.
>
> Check the return value of each clk_prepare_enable() and unwind the clocks
> enabled so far when one fails.  hclock is enabled first and is needed for
> the register accesses inside the function, so it has to be checked as
> well.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/sdhci-of-at91.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of=
-at91.c
> index 7c4ac65f24..8acf2ddf58 100644
> --- a/drivers/mmc/host/sdhci-of-at91.c
> +++ b/drivers/mmc/host/sdhci-of-at91.c
> @@ -173,8 +173,12 @@ static int sdhci_at91_set_clks_presets(struct device=
 *dev)
>         unsigned int                    clk_base, clk_mul;
>         unsigned int                    gck_rate, clk_base_rate;
>         unsigned int                    preset_div;
> +       int                             ret;
> +
> +       ret =3D clk_prepare_enable(priv->hclock);
> +       if (ret)
> +               return ret;
>
> -       clk_prepare_enable(priv->hclock);
>         caps0 =3D readl(host->ioaddr + SDHCI_CAPABILITIES);
>         caps1 =3D readl(host->ioaddr + SDHCI_CAPABILITIES_1);
>
> @@ -223,10 +227,21 @@ static int sdhci_at91_set_clks_presets(struct devic=
e *dev)
>         writew(SDHCI_AT91_PRESET_COMMON_CONF | preset_div,
>                host->ioaddr + SDHCI_PRESET_FOR_DDR50);
>
> -       clk_prepare_enable(priv->mainck);
> -       clk_prepare_enable(priv->gck);
> +       ret =3D clk_prepare_enable(priv->mainck);
> +       if (ret)
> +               goto err_hclock;
> +
> +       ret =3D clk_prepare_enable(priv->gck);
> +       if (ret)
> +               goto err_mainck;
>
>         return 0;
> +
> +err_mainck:
> +       clk_disable_unprepare(priv->mainck);
> +err_hclock:
> +       clk_disable_unprepare(priv->hclock);
> +       return ret;
>  }
>
>  static int sdhci_at91_suspend(struct device *dev)
> --
> 2.24.4
>
>
>

