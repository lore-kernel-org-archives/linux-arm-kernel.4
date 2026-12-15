Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25E5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jJT+cWUx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yeg0Lztz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwVG3mcG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=; b=jJT+cWUxvD+8axwfJDtDpaTity
	jytVqH6Qik2dBYdelsQ/gDz6SoSY+ty4CvQ1Zqqw8oInozD+XmDGqsh61COSvqZj/guSEKawPtLod
	vO4dzKlaIRTZpg4r2KKAUF+LL81nDfwrbVIlxzNol9VXOKYVIfKYQXJGv76Wylk9UY9kAOmPUSSXa
	16LrrgT2TC7t5jzzsB0yFrZIiyq04BCKQdgZujSDOcI/zadsoMRJ1mLYvpWgdEb4sm/lq7Eo3CMF3
	4rNYI2zlISt5RF/io03foGvo+7q5Nkk4C7r3ar0yk9B6tWahZJ8lwYwvHYB8AyapaKxYS5KFSRDuU
	du/72Z3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQXr-0000000AJ6w-2ifP;
	Tue, 15 Dec 2026 11:18:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQXp-0000000AJ67-0CEe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:18:10 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcLG24029908
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iDQ7fL4OLnbDfRJmMAW9fLfL
	cvlsTd0RsEiPRpaVDMQ=; b=Yeg0Lztzref+1mMEOfZn3wIie39UFn2v7Y8prXrZ
	Wt06/fWNLeNyTW77055klvrS17KvGTWx/0g0E+DNshSKJJDl+ferL8Nr/DbxwlB2
	tUn2my1x5fzu0qztsh1E4G3GNRMIcw7OP6/t6Z20QTF6VjW7viNKLiiDUVUrOraK
	w6OLBS9tLsiio14KAhuvA4ZgoyBz8YamIdiWVzWRpkF3gPaSU9fdOZ8+fMnzoehh
	yOGVWkmaNUufTLiCefsvPLTPIC50R4JT6D+oq8aymDRAxnoOLjgsE5RB/MLatACu
	4/m7gHFX4t4KgiKjQOCG94eTnTx8524sBi4y2212FvslVw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09fqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:18:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54af6c38092so6881861cf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333487; x=1797938287; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=;
        b=OwVG3mcGJsX7wMVVDwURt3PLc7x4bgUWzCmFDpH/4iIN9+kIPK001hqZktUkwLIYPo
         HuAs3Bspf5Vdr5JNFJuOozr/NsEbTi3a3zWGcmvKE+/BKlv3EkM7Uwy3MzZAhuhQMlMA
         M0Trarn1PcoXMnKL4uupytMWuViZU/4CFSKVgZVSckPmj9YeF2WMp8FZ2rTJj498CXgj
         673EfFxggoa4WJstU64IAXql+oOZ1IN3/llkiQ2LVvx/72yCCJkLqu9rFOUz1TkZ+Mme
         Qxk/e0SaFHlRKfgQ6n3BTVjd8PsAvGlfqLbrqc0J5sQa9MZTsHdNRRsxhbkNkafoxVA+
         vFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333487; x=1797938287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=;
        b=Wn7Fp/HJKi6Bv+hjdssmXEJOaxcUn6ZMqdkwF9BSSlTskCDCiwxCP/+vZN/fHRKLdA
         qoNfdFUFiX7yQh0tSpDIc0xeMZdfwEJAodhnvTyTmbAvnoG0DFZBXKQ9/8/IgH2jek9I
         HxIbhKtTQDuaH+o1RKmZW9v51krx8pDQQyrzMChwAvF0lrhQtBlnf4JenLAxKGganHzB
         /UFJSM1tVym0VSMz6Odjd2LESzW2kbB0xIfBJspERvRZgt/OVGy3hnFuxgL1FAOmfT+c
         YGDZRask/I6DeX2lQflRSR0ASEIzk6sF+/Uc6Q23D3PE01b34k3z9tagvEVxGVhS/8LQ
         HwBg==
X-Forwarded-Encrypted: i=1; AL+hErFXEoHooqej6CjExm2QcuAknOZqrdBIVOuv7k2rTu24FPSzG5lSJb/v5RlQU+5rFVgoubh2N7/qZnwO5Zda6l2h@lists.infradead.org
X-Gm-Message-State: AB4q+uHAHFcMwnO12Vyn/OBeyWYqVPC1w6FbCbzUV3toMT98mXdwY0zi
	JRGHOkkfI13/oO3B8DV299i2XF3Oc1Kx6mYstfRL2wQBwf8BVWxOONbAEct37jYivPv6H0kGHv3
	Mjr9pkUtUIonGGANTQkTR7ZvGDv5cT6kK6pnX9+Lm3GvbmAqCRSxECj+GEGt5AyA4e4aDQrwQyn
	W1BA==
X-Gm-Gg: AZFdTZeCY8fIqh0/yyOvPfOiICP96cUGm4o2BkjFE03mualujxumRSPVG7C8OQInpJs
	OUtLEsdwNsot0xWkfP2XQFoK5OdyBJ/Hc5aHW7IRfT70IgMjNh8ckvTrL3/IgXSUzLS8onYG5Xo
	dSHH4zxo4s8Ny6UZBSmagKfykz8hGyCQ4gGMZ5u/XLQgcHGBf4sk7eUBVpzshyBxOEo/88DwO9f
	FKWs+62qfcoVOkDAdssrF6QamZVYSx460boriFbxoohCwvShJf6vJB/2x1Ua80fMp4LXApH4aCL
	y2kzAU3cKsCAQ1YFLeUsWe2jRirvXOmUIn9YtBsp4H0FIN+qtQ3A5n0RYURZltMCtosHuPmdk1/
	E8ONzYFf4p9nUkhHqSDNJ9Lg5ZsDubpjnf78dKDgx+OjV2lYggETS/f3vsJzGEsnMwJzUkj/NhJ
	M=
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr136352501cf.52.1797333487063;
        Tue, 15 Dec 2026 03:18:07 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr136351841cf.52.1797333486374;
        Tue, 15 Dec 2026 03:18:06 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3052010f8f.35.2026.12.15.03.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:18:05 -0800 (PST)
Date: Tue, 15 Dec 2026 12:18:04 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Message-ID: <ayEh7FV0bOcGEXCN@lore-desk>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <179733192557.3294.10962987771671125039@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="MyifRF9bK15x5gFK"
Content-Disposition: inline
In-Reply-To: <179733192557.3294.10962987771671125039@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX8XS7CcraMsGC
 o/vTVckIhijVRTtlz+nGXX+imK/eG5b5R3LgkAp38XlJq0jOqhlnqMANfCg2eDHNv31QyGNn1yv
 ILeaRyDA5chje6OOSHOKyE1TXLOSwARa4kRIQZMQLhg0cCdVsXhycUGcTefcrUxneJuSwiwiTQS
 MIb7QZ31Kyw+CWplcV945qIMhW9vJe7TRbii3J4ecEi99VZT1H2hXe9Q3clafsVFT5LqnpMx/aa
 ufaRQUl7/YF0iSPstrCi9qD2Q0R3TOBvWgO2GnznlPIlxDO1HtaJlkMuZl7lc8s4dA1GLhLnJno
 Aaa+ZbzRYTG0DahZCUdPfScP1c6hV+gY3bOetQHgHoxfH0llX3KsSLogGGXPvKsD1LC77+kUStn
 Xu+NiVOMC5RJWrX9rHUfg/yHxbSz66gmxg7HlyWGLoRvPH2/gnkCP4IgHQmEg2elu0E5EmP/WCf
 GsmgrNNWt3QnENYTWhw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2121f0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=6Zs6w-SHuZGTWxFKPF0A:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX9bkMB2p70k2Y
 3/JQBmX7CkgL2EcX5sWfy1NnhsBySzuoBPjbgRqxHBKDHQvUj9/EWAhEyFIPq+VkL9t37F04cbg
 VMO3KeM8MrmF1QNd3/eUuzKnr9GYJI0=
X-Proofpoint-ORIG-GUID: p0p14vbQ8xW8u1rz6gUJUU232RybqzpD
X-Proofpoint-GUID: p0p14vbQ8xW8u1rz6gUJUU232RybqzpD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_031809_088117_B74B2ABE 
X-CRM114-Status: GOOD (  25.75  )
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

--MyifRF9bK15x5gFK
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

These issues are reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are real issues reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the series on a Qualcomm rb3-gen2 board.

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

--MyifRF9bK15x5gFK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEh7AAKCRA6cBh0uS2t
rJfbAQCWOl+GvxoszADAw8R2p3fNGrIntm5OuFko6p6KzBQErgEAilslxN+mpBYu
Np0vpf1qRcjHFxi4tmBRt8BKd4JGzQg=
=xCd9
-----END PGP SIGNATURE-----

--MyifRF9bK15x5gFK--

