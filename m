Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63CA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vRn6gyNG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NxEt+WvL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8/bq8G7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=; b=vRn6gyNGaEjRBv
	QUb3Hs5qFCod2/ynaBxpdu79CRozpMMyzddi/efRjcf8orq6EjVIxEiSCqZAmRFNUgAWYtFJWLrEL
	pMS5nc+DUAiHynlfUd1uAzN1kycaP8PqkVOqrRwUXKf0O2URpXhozuUVsOzP+FWaOxguk1HluwsFS
	UGnASejP2laytN6WMyhQGYvJqUEsadZVGhyI6UEAa2mogCnD7R/aaBavQiXXiMH0sLkN87Xq8fMrD
	nfgAeF1RGVVtfSVzXIveTTyPhDZFyxtJnZf3uik28Fo92E+O0aSse+j2R4IvQdB9R3czMoep4zD9j
	VBxm8PG1bLLXlkmsHdiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgv6-0000000FwNj-27PY;
	Thu, 10 Dec 2026 16:23:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgv2-0000000FwL9-0b6G
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:22:58 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWt3W3228260
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=; b=NxEt+WvLD2Rdk3KJ
	CXKEGSbQC+deiVXkidZYWNCVV2Qvf5Fxl0k0bLVLPWrgI2XcocScLGFBb4uC/n/r
	aaxQf920JioviuPccilqKtjG8gs6/+aUlM0J1cE45JoPGK+QnnW1Lc0wEPoBPu32
	OCdH7DbAJQOgWQcofZHhtYt6tNDZAdP+kkfkje7nKbk0jy5c3EQqGPxe3HgIYAVl
	2IereHfWQkTXmBwdfFQOjxbd7WmOe5Ryd3h1ScSSnhjs/v5oeJtJRoTZ4qndE/rf
	6NaPtYX/Jd29Cu5enqKDVF+7+FgZO7VXI/uk6sbAtw/gQEa8m/BGHQbGFhRlTjiH
	XM7LIg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8mtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:22:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so2224698a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:22:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919774; cv=none;
        d=google.com; s=arc-20260327;
        b=fQv3KxTdu2k6iQ7NPIA+OErlssS6SjKvG3kq6nYq3/UMm/IIFqZrpBfbc5w+MOuvel
         Tq3mMpRXiZ8H/fosCpCr6NAOW+J3e8hCGbuSa+uJWfBbQ0Hru2TFvbmyE0FRHN8AaGI3
         7mt1ketk/Nj7QLUZDbQgwP+U+SFtrDv2Z3xsk7N49Gphm6107dcUqcQF/ybXaON3Lm8j
         8oQp/DRDz0VS/ZK8qtOOxixzYpinM6F+m3FIq1Q08Hzt5oFgkjf3hmUAIrnvU3FOuhg6
         xMMB0dVRUY02QabYf8fkfeH2OdRAwy96IOMBDlwfu0jPsDap4MV5N2sN2kXBAQaLdt7P
         xwig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        fh=JjgU+fo2rFZ/EqA9zWtbBtQBpLCrJiPBm5muvZABJrU=;
        b=eQRschdI35n/7sQOJu1Ec5oikOCSaHEt5puF0fk9mzgOGnUXLt5fNGeYyKaRa6alfQ
         uvl6R61YvIx3L7YxuaVmxmA82bmOHLjzGwehldbWeX9iKc1YDStKhnF7dBZC19RClamj
         Q9ZqXuiY6hz3tgTMaZIPqaupFk+lQAyIn1lL5RPtADhcKlbHMuPPcAVl1MeyvLcEHNUj
         dPNIDAxX4gi0cyZz2zPbWC0ggSqo3/u0saut0UZoJB/O3/4LhFmr6Tx/edQezN+j6hAw
         luuswCSNDcfSc51PDiYmV9qHFL3H85qjmhIVHsE2aDVsocDiTh0xHC96s3kK+iaXtUp4
         AANw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796919774; x=1797524574; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=E8/bq8G7O28GvrpTtrJ467SmrgViTxvr4S1BA6dv37ho7UHokUhYMZZ0gG56TwLX8G
         ihlLmMrUYtMg0I6piKHB0DF2eO9yCh+zoKC8VxSs8GzmpCVYK6rGZosjAM0QAEPnWPcB
         pljzj4e3p4JsyCF1HOM4ukcZyvNNBmiZVUVlBaBgCquz2MZXNBeJtpJRYei+bqY0sADc
         HUvOZ3caWiIt7TkQHmHcpQw/LNQq8mLgKfjZMpKhri2RDb2ZpdMa7ecr+5H3WZkP9/ok
         MFUKgbgEO1xiQTre650JdzKlHRqFhMi1vRc6lV3LGudMoaw1KWLjmeYwD2ekmOCcOjcg
         LfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919774; x=1797524574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=W+bfgn+xmFef34nyMD75gElhwnbMUTQLnVNB6YFUK+jSiY+P7NZtvZjMXdMHsFOxgd
         b2H2WqeUsMurAvdb1nEEvGGiOsZHuNRuw/NBmQ+SAz+0g/4TYHVqPBI4U/h1OZ/I8yeh
         2Cdb0nSt7QZ1iAg6yhfU24ago+0+EbGGpVvmU2GNOdSfJ+2szhkQtfKDizDgD8u4Cr6s
         ZOsM4yeqSLdTdDWz0/3SxT6v3ehvB+E2Q88u6nyplD0zxP+XISWLa0wOxKzg/H0CNnVJ
         fR97NF0weGDXeDldYhYox0guc0Ys9OiK/FeqSjzi6eKuu/RWq+o+PkJeqAL3lnZhPdq2
         eiXw==
X-Forwarded-Encrypted: i=1; AL+hErGIUjWLHLKXKxbJqEiRE4Tf+UMxnbArHAQR/sNotyXutuqbJSGjfy+4xEPvzpAaIk9XKe+R8RzeXOpDS9n8zjDs@lists.infradead.org
X-Gm-Message-State: AB4q+uEFdM5O/raDUmN5TbCfQ7D2MBzB2YJ8L5fGmftY33QYKQeEt4YH
	tuEA7tSZMkJ98xT0tFMUyZmZiU4T8dcR0/oQzaySSDhA4Pdji5frWy/SCzNFjkab+DMpQaKMVeF
	CX2XYwZIhFFJadZifmYv/0kOdbqfj5p/wfoQWyNFD8GmZ2/XbHlb4vzK8eGWfDKq/RA99H9lA8V
	m35b1xBGkhhs5n+ly1U94HwhSBbhbQEAUraVjuHkRqA6WznzfG4ZvM
X-Gm-Gg: AZFdTZf6+hFl6aTWjp7Gtw6WRPiqzApe+H3EDvXL9o8Zf5TrKBq0bktpM/CE5O3fMnJ
	8gy7hoEt4EoTX9yEMTEi6yGE6BbeFKTKPwH8qW6dCF/0PfI0WZpTtt667D+GKJycBZqVSJbnAKm
	cVyiTBwrakIm93R9H/PO9+qaTzeKWcdCsUpzYhayJs6vzGVSTB3fF4C4tnDw==
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b86f3cba7emr6121524a91.31.1796919773765;
        Thu, 10 Dec 2026 08:22:53 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b86f3cba7emr6121501a91.31.1796919773210; Thu, 10 Dec 2026
 08:22:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:22:40 +0100
X-Gm-Features: Aa3M54qonLNigGjIFCvpbTSLKJ9seGv5eeYEdEOVSiWUdcqVaOBMnQaxbqi_5LI
Message-ID: <CAPx+jO9mJ7SrOPZ_cvQDfvqP4bLVJFW9DHVCM34=-GGeD-2G+Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: bcm: Unregister power domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafal@milecki.pl, florian.fainelli@broadcom.com, ulfh@kernel.org,
        noltari@gmail.com, alex.aring@gmail.com, eric@anholt.net,
        khilman@linaro.org, bcm-kernel-feedback-list@broadcom.com,
        linux-pm@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2s+nefB3gClL
 bxlxctUVUjS5UPRdNleHb7k0pnJKnLf04XbjSI0+xnZA4u7tvznC9uiFKN/QXBvJNl+aMxBWr0X
 uiHc11kV4d+bQRUaCq+RFZ59u3kRbbIClczA3/FTIpuxgThWwzi9DoyHCLoNVrYXYB8Q9oJLTh2
 nO017QrOVcWKXhj580c2CT+bGHd2Ld0aHKU2VOy9BzrIRUwRYY1fSOxwJ4orgqhxioOc1DTVnst
 yjlpPmTSc1B/ozTo/5XtpjRwTNI3UMRVvNjMryAcyDDtmZlcEWPX5zGgVT+t8ynvNahaXQnoexB
 QFcNeZbMT3mIbIkeyE08i7QFYoRlkaM0DlZPoxYKkVfc5RAHCbGBz7mSSlrQ6U3rF4tfWCts6b2
 hr0hOerdoj4eSb8GlDAYC10vhYLlSaKA4jaZPkVEZNaSn+QUWfxO6n9rMIz+KsUdWezrmNVb5sD
 gS1cbeYKDHIf36edrKw==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ad1df cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=Xvs16jVrlpJC5HsTT6UA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: xIiowW2TVsWxaNlSKekFk28v5I98u1Vi
X-Proofpoint-GUID: xIiowW2TVsWxaNlSKekFk28v5I98u1Vi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX39BPJIM1Jl3W
 pfJXQPTwEvl8J2P8zvM79MtvmVs4EVimjf/oOneTh5qUwwbnOX+2ULAajDC+oTlE/f57TTLVGdS
 MHm18XqX8s1J9vCJ1a4XOvQIyj5rW3k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082256_330086_6E01921E 
X-CRM114-Status: GOOD (  13.14  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Tear down the registered power domains in the PMB, BCM63xx and Raspberry
> Pi drivers.
>
> Tian Xuechen (3):
>   pmdomain: bcm: Unregister PMB power domains on unbind
>   pmdomain: bcm: Unregister BCM63xx power domains on unbind
>   pmdomain: bcm: Unregister Raspberry Pi power domains on unbind
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Looks like these drivers are not tristate but bool in the Kconfig.

It's probably better to convert them all into
builtin_platform_driver() and to set suppress_bind_attrs =3D true for
each driver.

Kind regards
Uffe

