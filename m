Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0C3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f/288H4D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kE/1Uptc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=; b=f/288H4DU9RMxe
	pHTLN+Rx9frk/U8GHgm4jnLg2mUXatdsUPnUYb5V2ZOiFE+nUQ9nYW/BJHfYbtun213ldgBFvjIdd
	5qkdi5ZHpmwWSVgQrIDmjZRz0M5NcNB6oT6Nqv7PeyTSow9I5LO2UuXLay+ioEosnUnpfqNT8RalI
	5yd7e4Faiba7gOxBPiYY92P2G1a4kPHAdXt0bNPLzumeJfTWFwJSNWg8v8wLSk7ACypY26rClBe7i
	k4JDBmSxSM+74q0Vk4KK1pVGzIX0keV4g/FHM4ROQJSJoP9oorJo2/toGmfB2rpyAabJHA8y9UzFs
	vP6GMqgTlIgH47OHQaag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3hf-000000055eq-1uuJ;
	Mon, 30 Nov 2026 15:54:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3hU-000000055Zp-2Scw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:53:59 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuAD2696832
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 15:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=; b=LSxI4NKCcvDyD+pz
	4yLtpg3zQgN0ABxrr8pDXuIGQXCELV4xCJTQxGWBDE9rsfG2cSYhNb1dveBwR8Ut
	40+UxLOgLXJ8bQjK0Bk7a4/PtJr3EIhphbInZ+411ysgevXY0dOSeGyORvwspwlx
	47iwJL9eb7dRpD0p/xz7vwoVn3ze8S1BeJ1HHOMxJIKLcJfW3+L0wtQsDkOwFGKY
	LNeaIfmORS1OpLkyL98V0IIjMNgL4M88B4uyOOqFzcsT7bS5W98z1yhqAS/maDm0
	l129C2gDHcvPka5+Ycd1d6NnqbJ0whThW327UEj8SRfOmArnNALK/Y/2ktb2Igq1
	EPGSDw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hb53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 15:53:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2859931a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054034; cv=none;
        d=google.com; s=arc-20260327;
        b=r6+f5cqpEPtjmINtP99+7CidN6FzXW53htgL7R0yZTb6v8Kk5GWuM2K9BIyfQY0Njb
         HAiD+vDJk2ClHYuz4IyHWHx7FlLFd7s8GtDkmNPJe+DsWSE+KllVxM7Sy794RiRUG0Hu
         +MkDQLWmi5dUR4bdX+cd0E3xExqB5eVzWApCoqF2qpqpPZuEaeZQ1PFEvV5wzvuZ5tio
         3sjNVG/2RquX5QakZApVJDJdMUz6cnK+MvgoImsj0y7ls2JhRHIRlwRmwAfa2lFzaL3N
         WZBA/6diZ95po5oZa5NjkdKo2elinDr1lo8o6lCA+NfrSsAjVFQWemomxvgyR9BYAzN+
         OSeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        fh=LuDYY8FB1zRXl/gwiF+VuQs2Ngjo24NwpU3HmbPOQ4c=;
        b=i/oeY5GFUgWlQ3JvutXOMKqsB2z7Z8y8rakJ6W3CLNfovU+6WEnL/WTXy4JstNZmxK
         rMR4go6wGqSRZu5Vfn22qqHP7Idz/4+NyjVROUGojcRgWa5gBb5An5OmSfqV1r1OdpW6
         OEa8TN8lwagwZywbdZCJoNwViHLkJSDw+CjRkroC6keR4FEFe1jRlEIi7cLKzTF90GQS
         5UwGmTqtAC2qVRLaQx+mRUCBIKvGrLHrirRbyAbXRUe64f0NZCQ02H9Rw97VwOTah6Tc
         q3TRGyO6v7Iqb68dcudNHHK9KjKr0MlEneKLfn5CPXUddxVVZxgkVm+l+lcFUEBKRWo4
         yTbg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796054034; x=1796658834; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=kE/1Uptcb0j6GBx/04R3kv4tSY7H1QWIFoFFCLOYOe180xp4ZW+vOlpkRs7ySeNmT+
         MGnJyLgu8+4oKfYxqtnCbXTMSvbw4Z/0Rzn1j6/zlXJhlZYtLfkVqI4kUcKPkVHpCiUv
         dIQMI4ghKWg7oXCa5r5HdbrVIcR6qKw8JMBwqjZjdMH2zCJ5Nt+80683k2LNiN+gZhI3
         IOA+owyLgc1CqL6P8qd5pPmKPK5GN6urpS6ijBsvr1xsN0ION+gnZmHUnF2KxKXNMQ+a
         uCPnN1nQ77UqVyDTnL9qncskVljsXGtwfT5HIV7XBQQUvGvXeB77IJpp73usdWJkykt8
         +DGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054034; x=1796658834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=SjD5PiVSMPvAE8XRjZata8twGOSu49+1fHDCOf4oK9tPFR87ZwkcARQfUJz+HG4kqz
         GYASMDVIrimWGQf4i2sp1TE1Fw20PXYWiAVI4uEZCloL+OKZAoLEGPAUC8Wh62sd95JA
         q61YZ/++S6jciH2pmkoSEKkOpKVI4wOUatcOif7sbsshJqG3cLO2MX3oWBX6h04H6VwB
         MMcC+U6iMkp3RKcz9FzRrsykh3vTN+HaD/PvCi6DLY8HPKfdEA4gdDQnE6zCWlArPi4l
         XWHdgpZSl4yYRo5UBD7lzx2CAsL1FVhLx2d0N77hauYm+L5MialX0Tiyj4sdHX/Deyhn
         Isvw==
X-Forwarded-Encrypted: i=1; AL+hErGt7/TGhiYlaCSoOdBwZw4Ht+9tp5k7TbJvkicgyWEiHEr++jZik+aYLvQHW/FnQzI5K3NCT+em3V1yoye/0vFV@lists.infradead.org
X-Gm-Message-State: APuU4Z/m7bD4DK6u4gMzmML+b/vZLnf3mmVAPsNCeJP7PV9d98ouMdY3
	IphLB5tu43YgIKETI8t/KCvAozwlwBS8l4su2BGRdnjZFEbAF6k1eLGtcngPKlBh/y8Gv6m9MQp
	XdAjn+Q1I5pFJAy1nr/lKNZJV5hd11AKEETPNEObkZnWLOxrp3jmH8qEbjoaFNYQmo2GHmv2SaT
	qsRi35wYcyuDbhsODRJN7p5vOqRxoQAlyrKrcYVKoYvNKLJG5VBXkO
X-Gm-Gg: AZFdTZeRcT2OOAmls8JZKQt8X6+jfoQckH38e4uFhe4YMbp14G+rKjB1ubqHEEC7IYB
	dFHHqc7ykgnsK1nihDDOdH0l9kc6X6WnclvEVGBXYIaoypC7j4U0ou0lT6dwgN58K3SdkLxfvAe
	+7ksKO2JU4OFEDISnhTbXubZXZv5eNlcEVI0HEPzJq64R9H9UwhiB5Z1PNRQ==
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id 98e67ed59e1d1-3b41c9ba746mr31253769a91.63.1796054033568;
        Mon, 30 Nov 2026 07:53:53 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id
 98e67ed59e1d1-3b41c9ba746mr31253747a91.63.1796054033046; Mon, 30 Nov 2026
 07:53:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
In-Reply-To: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:53:41 +0100
X-Gm-Features: Aa3M54rgeCt7YoSMi-ablruM5UbNCOIcTsW8wu6D8djDBFN7wQr6DPv-GAgYPbc
Message-ID: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask (RMEM)
To: rong.chen@amlogic.com
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX3/6wEKWJIfk7
 RlIb0FhDU2lydLPHIotEU//6Nr230E86Cfn751+9gTwK/FAHBI7fYFPwdu+k+HuES07cuorv9I5
 2z+5jVGV/mESxsFYEEXFqUod44MPdV0=
X-Proofpoint-ORIG-GUID: zwomG3ZKs4lFTBeGlfD8lSrz50qEv4yV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXzVZNtZuTIxDh
 6xUkI7PkfxslJPgrRhP1j/2puXKn2FVLoxnAIv8rVTnyCUTDpVczrMlpi2+Jl/7Ua0Cg42LlAB5
 F60VdnRDNh6a0Vu5GAXFBuAPvf2yeIVHM6cMts07jOhRtNkqzHh/3tv/KjKf0uRPhThJW+mU2r3
 xTTEn0CZe8rr+htleemlkjpJimkAreCOQqzsTvnCNuPase8SGWXjqD/itiqa+rrfYAe235j9yvr
 Un+ZerrMhTiCRf7LZJBpG9vDj6AQg6EFQxzOpfPYPK8vN7yInaImINzB7ZH98WR7DTkPXCCG9Wv
 NMXFFq7xtEOsP2BpnaOIv6MEm8Tu1zbb3fjSKh2RpN5FXpdFscsRzIaz1d4TBoqGG9O8n9LMFyr
 O5niLVkFRsTB8P6pDNaJwVez4vhg5IifzvCnGqgYh40937/1H3Fo113JzO7CZSct26nzlu4VftN
 8LJ5dzczvO56KxU7HDg==
X-Proofpoint-GUID: zwomG3ZKs4lFTBeGlfD8lSrz50qEv4yV
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d9c12 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8
 a=RSESMYnETn-0nVrS6OgA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075356_750335_0CEF5C7A 
X-CRM114-Status: GOOD (  25.29  )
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

On Fri, Nov 20, 2026 at 6:53=E2=80=AFAM Rong Chen via B4 Relay
<devnull+rong.chen.amlogic.com@kernel.org> wrote:
>
> From: Rong Chen <rong.chen@amlogic.com>
>
> For T7 and older SoC families, the RMEM has no effect. Starting from
> the SoC family A4, RMEM acts as an interrupt mask for the device status
> field received in R1/R1b responses.
>
> By setting RMEM to zero, the device status is ignored, thereby
> preventing controller hangs caused by spurious IRQs under specific
> device states.

Is this a fix or just something that seems like the right thing to do?

If a fix, should it be tagged for stable kernels?

Kind regards
Uffe

>
> Signed-off-by: Rong Chen <rong.chen@amlogic.com>
> ---
>  drivers/mmc/host/meson-gx-mmc.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index 49df33bbd8e5..9d9b00b199b6 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c
> @@ -113,6 +113,7 @@
>  #define SD_EMMC_CMD_RSP1 0x60
>  #define SD_EMMC_CMD_RSP2 0x64
>  #define SD_EMMC_CMD_RSP3 0x68
> +#define SD_EMMC_CMD_RMEM 0x150
>
>  #define SD_EMMC_RXD 0x94
>  #define SD_EMMC_TXD 0x94
> @@ -1086,6 +1087,9 @@ static void meson_mmc_cfg_init(struct meson_host *h=
ost)
>         cfg |=3D CFG_ERR_ABORT;
>
>         writel(cfg, host->regs + SD_EMMC_CFG);
> +
> +       /* ignore status in response */
> +       writel(0x0, host->regs + SD_EMMC_CMD_RMEM);
>  }
>
>  static int meson_mmc_card_busy(struct mmc_host *mmc)
>
> ---
> base-commit: d2616724e01132376c78872b8324f38659af9f28
> change-id: 20261120-a4_mmc-dd4b9b36cb00
>
> Best regards,
> --
> Rong Chen <rong.chen@amlogic.com>
>
>

