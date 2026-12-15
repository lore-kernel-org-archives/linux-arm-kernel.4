Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C828606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DVL1mfDx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVyfDFgr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIX8O3td
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=; b=DVL1mfDxzbVY2cRUHRM6OrIVTS
	Dt5GMqL+AlDsH4na9/MhjOrmwMHSpnLA3TQlIpSEU3CFaBexgiEgzkS1GBuJA+1ryhdSCBEVpr/eC
	P9aK+bNE1IZiDD2UdzOtdTSb8Yo4cJ4IU5uGmWxgbtUBgg7AU7j14pStnbWIJBjprP7G4cxs2gSFG
	oHZIjlRbmQFsxR8lFrKVqEQklE62nHb9H6XSaRoI8sAVrz+Bxv0d1j8CW+Bpa68cUQxM69mDeOiE3
	MFcTGNYwioiiqUvoyhwsZYYK4MmF3hN9fjj8/Gz2Qxwviq7cdYzznkvSgc6j/cUFsgdj2QL/1z93J
	wq9uDlqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOa4-0000000A025-3OO9;
	Tue, 15 Dec 2026 09:12:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOZn-00000009zrg-3pP1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:12:14 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8sGXV4126544
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SX4T2VFuW77vmdonK0A/T/oT
	caaNxYpqxLG5qiEPkYU=; b=nVyfDFgrif4W2aMAsnT6CiRzznF4f/eWCd0P35ka
	VKhYc1qE2Peyp/X0OUlstUcU8IPMOsJ/8k3THOC0oqa8NZhv+pv5eTCZ2Q8DaU+s
	BFJDZ8Yd3xqksXQQxZD0H8trpOWERzIlrz6RjGE73LQ2PkOGg4Q3kIYWBG6xUxwS
	SgqSsA+6wVlINuKq/ObTUD8DLUavf04/6OC7cl8AjoEeB2UTYmkH0l9p1AYSiaGJ
	N8B/MWTND/Y4xO18Sopj6li6N6jKU/+6Hz1/6COb667U9HeWtJGJzpJXv4tjYmPP
	90D0nu9+ZqBnR3p7tA1Wa+ItJwvgZqa0WMbTWbjct8kS+Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1twa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:12:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so7313951cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 01:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325922; x=1797930722; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=bIX8O3tdWuQ9WI1aPdVU25cyW50aR6GmU1acrskT6cQrHftk3EDCt/k6oA3/tWQ47r
         uDQ9+YYqVZ1DBYMK8nNMhApQHMjQjmNvZqHmLayNwiG28uxg/eNKhF9y5WCeKq4/2fDp
         4fvB5OjTmKOe7YZPY4IKFJST5qJpkari6VTFugXr0+kQgBGMva4/TSVDlh2MaxQVBHll
         ew4xL9PeLd/syAW7qO36wizHPSO6sbY9luN4PL3Fp89V4be8shkSPN4pZy9VlrYs0dfV
         zGzzu+qXnqiT6oB8vxGGMwZP49d7mBsMs8f0+nJFaueSjATuLoWmJcR182L75s0VFVoo
         f28w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325922; x=1797930722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SX4T2VFuW77vmdonK0A/T/oTcaaNxYpqxLG5qiEPkYU=;
        b=HLFV62EVC6lDFDFID8NjlcnYJiBBYdtnCq/fKHRcd/Ny5g5/JTRq9X0QxykZVERtG/
         FXuHFu6iRaE1xFt8CzmKav3crqMxD4LpydtVOd4vucji2tn/5jzkyYHWzUSfGDHhT2dH
         n9qER1CRMqBM5MyYwFenG8SAGSz9Vzqj2oO3effv66dUgjX6KvPh1hKIx2QbV0GaP44M
         Fo8w2dVh8b3r+mjE51rWyF/8Ya9PELn6GoIeUBXP1KICgdVFnuQ/xMKRbNZEMCrCmOzw
         0VuvtrxxrNEy+9rPK0NkqDGYYpzd1qzwaDdaFwFAUqVbIv2JJwOgpF5rQwd1QKZ5u0Ae
         KW/w==
X-Forwarded-Encrypted: i=1; AL+hErEt4sQ9AogUPKGdDOEez8R/gwAkkGCai61KTaXlN3YR/Fc8OpcbCLbZ0gm9iVzbXrcwLvSe1p9axATFkcWSYnOt@lists.infradead.org
X-Gm-Message-State: APuU4Z9ubifMwPlNIsq/3FUp9cLj4igsWSeoSEWNjK56mGus376mYNG7
	W/A+DXinBSITroPhXsGYWgGuVoYaDMVwkvrn91SzKzVf4UI9fXY+2FpcyMTmVH+p++IlxS43QIN
	lzL0P/hsFrV42SzrDDFgO3wBTpTu8jGBS2fbYbAc9M7D3DkwwUe4vhhTYts6+5HOFK+4Y7QytHX
	7Xig==
X-Gm-Gg: AZFdTZcRnCn4bjRso1GX9gGOdP6MNkNQNcafTGNAuxSx5AU7l0yF6PvPZHUjVeNzeG6
	0T10b74vHt0pUhiYuKck5Z/Cwrg5gDR2H+Wxj9Wq0xWJM7ZCAl6iPrE5WFuctPhzhCUX2jIovEA
	grDC9/vT/H7pnUDBABTOFs4qW4YiebM2AXLiUhXsYHxNNRATrGLDmG0dwvo9qUUuFKIVgqN+BWt
	62jE2uO7+6DE6PaTCAXU+DsEKN6SfnHwsHsvIyVWyRXfTyhtxD68Akqpg1EwZ+JLGjgSxl6bBc0
	61nLz/0oqHyfyy+A+aQySZ9Z/uz01aQ52JbTyAZAkDPaUewrM7471c4p/ypzR0MRT21dRsQ2nYL
	MNg2yP6ZAl4ZMX/9WQ0MR4pk2cc1ZF3nP9ssbOgCj0JgHwx2/0+8ik8XeITCA2jatogtaOkKxqy
	4=
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362451cf.61.1797325922215;
        Tue, 15 Dec 2026 01:12:02 -0800 (PST)
X-Received: by 2002:ac8:5fd6:0:b0:560:2999:ed66 with SMTP id d75a77b69052e-5602999f18cmr69362051cf.61.1797325921715;
        Tue, 15 Dec 2026 01:12:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm50502815e9.1.2026.12.15.01.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:59 -0800 (PST)
Date: Tue, 15 Dec 2026 10:11:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <ayEEX-6Dr-4Mw2F_@lore-desk>
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
 <179732471391.3294.17878501813801075374@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MbVUUlUnmfHeNY1U"
Content-Disposition: inline
In-Reply-To: <179732471391.3294.17878501813801075374@kernel.org>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210463 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=aIZG6MNf4ZqybCMPAnQA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: SIxRoCFmLPHDSc4JnnW-xHMKov-3VIoe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX9LwriWwGE0dt
 9ywQ8IihW7w1gUQa0flvpeRTlrCVe7Owb5sY6+bgwno9wWRQVdA+MdA2QZyjUVP1ufhd0PInb4v
 tKv/3GskDqdVsH4C7dZX9fLYABkBnJPWiFHgPrJuXc48ltZXykdaaNx8W3npD+TI2gbRuxR9Lef
 v0J5qtcS3gx5kALWVeF8FLoA5jfkeUzmqaGWHE64JbhN0zRoZlQvhKUAncNUc6UkepGREYMSmmh
 u5uYsO/KgEhiB2ssIalmc/wHQmXTqjSWxJieojY/PQjDP3Ed4n12vl6sf6GoPJRb0I15mb3OW8F
 siS+LyLBBPQ4DlFQvtwN1Q7BKOAYekMVsAe/9zi5gXuCcfFm2ObohDTPYsxS9iwRCxqqMa0sBJU
 xOCcLBaUL+DxEwm+EYKunvGYe5nTnnqD2+/VCb57SevergOA6HAcun6HyQ07lj63EDZvrGjvYDx
 z45KkfPrX2XpHofQrSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1Jza9VlU13/N
 sl90Wwl2qI4uPeTxmb8VlEO6eObbG3zlNgqx5APt7+xUfg3780R3dxcjFRqtalB3W3KCkcrHcDe
 8JeBIhWBaBhkUEZXxuwpQr2/WCZKMms=
X-Proofpoint-ORIG-GUID: SIxRoCFmLPHDSc4JnnW-xHMKov-3VIoe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011203_995703_2064C096 
X-CRM114-Status: GOOD (  26.41  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--MbVUUlUnmfHeNY1U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue has been reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a real issue reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--MbVUUlUnmfHeNY1U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEEXwAKCRA6cBh0uS2t
rDaPAP0ZzQpvgpMsjLd8RKzWK1O4QiK9vztD07ywSztXZy0ftAD+PloLeC66Kssu
QAqmzyZ1swgPSS+5T/5q/uNNBRdohQA=
=b/Mq
-----END PGP SIGNATURE-----

--MbVUUlUnmfHeNY1U--

