Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C90B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZd025FJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU4ZAzJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=; b=eZd025FJ7cEc5V
	2gYisFKZUtdvcDETFE6LpRqtmPxLZ//yWCac3DrgUZhOye/N7GGwMdT3IoH4HkO0KnMxCGMm5QKTT
	U0q7u85bpdNfMZzOXHFtLF8nLpnUq5G3Q6/FEM3ArY4GvcXMRuSvfO69hQj14f62AJew18pYcySr4
	O+38xye6rQ8XuhSla0JQ6gC8x4LZKv0Bq2A/TJ9B7CBdBOtI14ecQ1MwTHUGSPXUMQqFP0AJ3jLSg
	yQYbOgp9/i4AqMgkowIh01Pr/Nw3576M+c1wEFLQ8rXbwUp633tBBkCMD9DnEjqtNr9o0WgCrp/uP
	iuvkzBVGSrsmJk2h7/sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8ke-00000008A3n-1xqd;
	Mon, 14 Dec 2026 16:18:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kb-00000008A1Z-3hoU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:18:11 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAxU51745112
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 16:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=; b=SkB7Q3B7Lz+ITJx6
	p+V39MMjvE9Hm+OgCS+9BWZb6oPJPbBF0G16coGwpk2XrGNSWll1LviY9ScspbAN
	rFaUvh9DTmYe84XsMFKf44wj85sMuqf2gprVST6RoCcC2A/uBCAwDgRw6mHY5Gp9
	MpJ1Ln92BWdhlNpzShWf01sAHiqIMikqE3N7dK2bS2CvmkEfm8oOno97fPNwHIFi
	GV5S26skAmuQ99hC2LQeZvfSr2ZC6yFVS6uWra/JAjL0xkjGUnfL2Gx6X0hwHU8K
	Y3ZtkjEXSa2nxtIpd0lRJ6qbf2f9zyZ225R5333N+TQMq+me3cJM+Xf8bLtZIOCR
	Z+tbNA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs7wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 16:18:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so343631a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265089; cv=none;
        d=google.com; s=arc-20260327;
        b=rFGt0545F48nUOuT8mBUTQELNIAcADEyVMrYcJqhfr+sydy3/A1MFtrjv0lpA8E0N0
         ov0IRnuD162ccpP87s8HVkzyBbXS9T/vqETCACuBgszFYRnXUJokSpr4fDf2dBI/biax
         kL6VWbzSMrbvWv0MGuVfnzx4I21P/3jZewcKb+d1edIteC3RXP5PbnTonC7oEzoZy4Cs
         P2fhrsjk2gRY3+COp25yven1r43LIqJ/+xo8pRFrcWu8bkbuWPI1Kzbc6uYW2Or76p5n
         V5Nh1aORIlND8NCo+xsAkOidyJQDu1N+jMjTXcIOha0mri5RLZYjK0jgeT5aNEYHcstZ
         1AEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        fh=3JuYE+SiegNgChnqlCYJTfG2+d4rtVN2sww+Oq0O7ZE=;
        b=cNyXCubXBQ8jfNr0lW0f3qBW9NEBmWtE1Bm7eX7ctCjUsO0+JpWfFZfOvLCceT1BCr
         /ch11k0ZVCJmyh9FqKHl9m8FGVr+00Z1DUsITzuRZGhtZzof3VPvr9PxBRBox4tmwc0S
         IfjLtVtPwaThHs4h+35cL0XwyOKD1DJviZwHa7aZx9JAjWvti8+NwALQ+YQFUGxBmZ66
         c5W0feEvarHmlP7ezRhMb4zhgiVUWsHTcMOz5Vf2II15RabpWtMn7NJmiiT7Zv9ywafp
         WykEnUUmBAhe4F3nrEUI9e1Xj6U73a4G7dR18XZL2aYilxghxYSE8+L9+jY8eBt4f2Ae
         el1w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265089; x=1797869889; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=RU4ZAzJK+n4pklQNHCxxSw5QmdSIpZGgFA4oYcsWRojn/lL2cNXRe11umWJQU8BoTI
         45Aw8sQfRWPtg+YT8nVft598Ru0FZQO951UmT8mkObQYyExWC/ga0FcasiOWI9RhIv7N
         m+VpM1KPNJK6aehPsLfI1rdrqHyvIOm+DYpCNpa0ZIydecKJdezp7BpC64Fo7S2Pj0hV
         034/iFVkcxx5/XRP3+lAtwLZNcUFsHBJ+74X6APsTSLW8pH5SH4JYsNhgIVLn50EuSYw
         kpSGH5jNY8/NvcoSapWC7xRotd8DraFWv0oGqgZeiOiSLAfHLPDze0C5+/xoJoxvB7w7
         j5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265089; x=1797869889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=SP453XGB0qvWJvGgNvQj44QggUyF3qJ5NsXQAP1JUonYjSSfiY/KOqPAoChhR9tTwp
         n2vhBh60bH+IllaZEoC+qlCGa2UNBYRfibQmFmVyKR2QNjU73ZRjNE8YK83kR55Lprgy
         MWy/h0ES2HBqgfGeyaaJCaeXT8jpqpB2zYYrVnBlTBrUIuO4XddHc5gsMpONSsgyUgn/
         Y2jyEzbJcXcu9lznI2ytqjRhCYX8qJ9DKtrX0trI7rlYUjovJr1HN8JXn/+2YNht98sH
         8dfCQG5iSIk85mjzNBd3NW21i8PTTZczkNnEXpdDguS4hY2bS8XwkYIjtGmgVrby+JQr
         574Q==
X-Forwarded-Encrypted: i=1; AL+hErHe8qZDinL97dij+h1bqKnVvfmLr71FXa+cGu2toafnHJvgzTLx+FByssfXDDFCLrG7SR/YSJBzsA8PXG6q6GjV@lists.infradead.org
X-Gm-Message-State: APuU4Z+ik1NvKwg2/DmsuOW5A+CjlCIdb0JdDGwq8wr0hU9t+9nxkr2E
	b/RfnuENTy0wlx5IVAFJ4s/NSrsql1mHWUSKTqAtQoL0fj2MTJ88u0UTh40IW8Zkk6ZYAjQzeJ/
	H/IsSyVgZkgXE4RpSksm9m4oMiu46Up2gUKOzwIn3ax3IwDnIq8isViZBgiYReAzwTxTJLX4Bdk
	QVZvbuOpk8w5HMKU/L9zBoyHEC9RM3UHh/DS4ZW+LDPASEIeYG1YXD
X-Gm-Gg: AZFdTZfLSSWJQ/XMqjzF3ErNCdQXGTxx3zg4upXOqUJis+0xC+cPzin5SO6NR1bsVfE
	8XiuMtsPWiafFGXWDYGuw18yA9y9wl/bAYSKVnngjq5ovLVnFcoRHLAaA7xKS3YzI1boY+Egpze
	R3DCpIBbiNIaUhEAk5os3+QLd78mBgBytVuRRy6ETSgiP3PfDC0UYMMEDr5/TChceSPm27
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-422f4d78a74mr6333090637.81.1797265088639;
        Mon, 14 Dec 2026 08:18:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id
 adf61e73a8af0-422f4d78a74mr6333038637.81.1797265088010; Mon, 14 Dec 2026
 08:18:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:55 +0100
X-Gm-Features: Aa3M54pJr9606ZeUNjO2R9xQQrf0NyXOYQMxygUT7coB2BoFwHpaGq0oQ46UbMM
Message-ID: <CAPx+jO9aD5R6v=w1G1w0R5rXTiRUgkmB0b+SfQZap=BA3=GOQQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX9xIYDs5u6Uad
 HyVJEIWTxtGPaIVNvf60whmfuPyZjuVtTx41+MH0Ww/2zZYoCAYKdhTVPJyavnimdZo+KyfLRIa
 MiFGETbgh/2Y3sH3DHtop4YFM5ndydWkWByftXarR7MsIR0S0ZyOgkEdMfLAziWtdwSfo+pY9l8
 u8Xi7fA0Zu46xY4BXTfZIM2JTUBKWGiQJoCVX0ITYdNzKe8Mc6wmNMT8eXRV5w9OLyVWEoe8NFU
 tX124YOCDoR9u7NZD4rcMoZ4stBVUzSUDW3LDQesIPXeCe1z8LruOpMxrjqUzNbREfA78PyVzve
 dz1e7nigmF7AugjjFmsTV9ki/W2eFFNaS83fMRaHqJxswTMU2LaxORl04u2TwtGjg9IJiPbvgMV
 +LytW7u2LorfnFs3VB61rHtFT1FKXEfvYdUOUUtqEfAEGJbmWlvBda3xXTspdAHyyFn+Jher1MX
 1loKUdIkqVxo+X9lOHg==
X-Proofpoint-GUID: UiBRsorAj187KBBve3c9EeaLiTXRXkRi
X-Proofpoint-ORIG-GUID: UiBRsorAj187KBBve3c9EeaLiTXRXkRi
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b2016c1 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=Byx-y9mGAAAA:8 a=TQXEUrhiGABe7icBU40A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX2zsoTFKJZHrC
 Pz/wge42P13kGOXhW0r8cq56/N/v6O10+Y8tUnV/CkmA+jdnDJsjgL5lzUkvfPl7gD6Aex+GHeu
 OxfRF0eC7TCt96Kn39BxHeiPS2MnoMc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081809_925977_2E531B45 
X-CRM114-Status: GOOD (  20.27  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/mmc/host/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc42..63e38bc 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -504,6 +504,7 @@ config MMC_MESON_MX_SDHC
>         depends on (ARM && ARCH_MESON) || COMPILE_TEST
>         depends on COMMON_CLK
>         depends on OF
> +       select REGMAP_MMIO
>         help
>           This selects support for the SDHC Host Controller on
>           Amlogic Meson6, Meson8, Meson8b and Meson8m2 SoCs.
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>

