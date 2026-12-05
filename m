Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D753606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJ+dWAT6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mX7YBNyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9Gal2DJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=; b=ZJ+dWAT6gqmrq41i1fBiZJYEZK
	dkAlcTCerocDaq32sL/uFMN3NeeJlgJyEMFy0jeKFpzCRTnSqgmAanj6/V0KWEHHIwswRsSLiRCYz
	ZaSGwAvjapHOZK5wgd5MSImLQXWpJxjarSJVJATfHyX1pJ9bJNQBPGpen8GNgu4T660NNLiJUEEUE
	YWsGTr6z8oFqo0V83Lu9jqFU1/uiOo4st9N33GawDsCjS5oxc9MggSfsvD6EKchzFd5U/fByCpIXx
	+kMvfbONNkFTYogkOpKobM/efAdUKtyO/je1y4sC0b8yNtaFd8QcvUEa5y3jgOohVx4YajCpp4G3B
	hmBagoZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtjL-00000002jZj-3t16;
	Sat, 05 Dec 2026 17:39:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtjJ-00000002jZG-03Vc
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:39:26 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Gmq1h350097
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 17:39:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=v2O2gKmvEhVin+xEmUHZda6o
	3Zlp56lYSdvdb6qXjBk=; b=mX7YBNyCuDSjrxNBb1ndzM1HikwGYgharHY8913o
	ugd2qDqSkOK1HlOtdboEG/hGO3Zi1+hnXXVPIUJdOx2yfp/kb2fnKVSL78Spcxcb
	1ZyppFz19W8HLSCMgMh23n7/1gySZEFtpcXaFq4Zkk9bQFx2SXfcAVjG9zic8P6+
	N3/8iqUm5/+PcvQunLYH1w8yrcE45W8yO1I5Fi65S1sdzQ6uAGmR77n6/x1mHGL6
	PB977yYXjP9GO6eUcDPLI0YwgGKCmhATJDA2b7QuVbcrKal1YQAft9aFTNNlpl5S
	dNDtAQ0c9uPnkYAW+5gX0PiHSnMG65Ep1+AhGMJGwVxbdA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvsj3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 17:39:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d7d7608dso1218891137.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492363; x=1797097163; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=h9Gal2DJnYa1CX1QRK88VJSNrBznVrqall3NH06kT3SMhJ5GiI4fYra2YwqrJnAc+D
         ZVaR362BFgaEehnr4slUxIBhPXqNRc7J0n1mAPreGhnFM+eRvm6X4xkDq4AguaqgwFEz
         /wG2DhPiPb5ZfTmeJTf9qFeNb5v5w7/+bC998l18W+rac4sVBz3PGGoF5Alq7anuPCMU
         5LEVIS7Y41wBENs8d/p3USgAHrR6vWp6Ow12TYLHq77mmA60XkQZh7VroFqtHELKXjHY
         WYa8tTbwDs5/6RVG012QNTZiHgQ/O91sayQSBi+VsuJYW8aKiTxgSJzkGYnzjxTHuyTq
         J/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492363; x=1797097163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=DPWm4dTRNjUAk73n4fMN6EqGR0i7SxEy1b6pDeUrtjc9JK5Ne5fBxcksHGIdwc2rkd
         b827eTgvGM2Rwf3r6jfrCizbSWKSHhsDBE7qtYtYVJuyo4fbzU/Aj6AFshe5l8gZOch7
         b2ma5eLVY72lwNQtCauaQq3sqkIN2SDZVqikREEWVfZzjO00srIfoVaLnS8HpH7dC22s
         2oPZRyEku2hyiF+nfM56uMXO0s/KZu/3b32MzY72ywwantCDJB1i93sitapfckzEROmN
         FyJu6GI4h6siFf6aMML1/O2WPuCWgZr4ucgoGObDlLtYOqavaMFhgmNEuRJRWtAHKyN2
         kT6Q==
X-Forwarded-Encrypted: i=1; AL+hErGqN1Rvbf/x7qgqAnRnMkxvr/oPZWI3mwOoyyedUeP4OQruTY+C/eyhNpDhcTiptUJcZ3bS2FTvi+Q2cFHFyCTc@lists.infradead.org
X-Gm-Message-State: AB4q+uERQgHmprNQT++cDfCGZpPzdjIbqR+c+/b3D0dZt2jXANITTi8k
	ZozVSk0oH0pI1p+9Yw2iXhOEiEgDtfkBQcq1G5iGrqn1BxOMD2Sk86KEoMcwZr2lxFmmQO9ZEqg
	yru3bCB85yRd/AVM4Vb/ZMJ8X4GndG+1JSzJSX5+rI9Bmfr/O3E6Gn1k4M+Gtx+4j08vd2sC6PI
	JRnQ==
X-Gm-Gg: AZFdTZf0xPc2Uxd55qJfmMbWcB9Bs3TT+nkAJkRz09kA+R5VynviGU2DSlXRzp1k703
	oSuilhS303We1eSB7zafjXKPg4k5PPCfeaGgQ7D7BkX/YakH4kuy/3kEFHZkRAucoypLB8g2Ya9
	05QfA9eVxFnRWyolUV4ofxJmmMtuKeyN+qxRg50ZT74gJytwES69F6tdJ1wbOaVX9Aueuo32Pac
	F+4SrisdIMbVfoSuJXdvIeZw1cOPXX+wyDQgIvikckoQvztKh1zqiIhU4HMBZmvqVo3ZyjSrZfD
	e8KGqhYYH27+XWl+FoMZwBaceJPmRFhYpuA5VasvU7EsALjyE7RENgoCMRL1lqcQ+4sxhhmUZgC
	0T092mGtGTu4wcfm7H+lVYI5S4NSIFXauh4y+m9W62Oxgu1boThEA7tIMydwyYA==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063344137.8.1796492362845;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063309137.8.1796492362241;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm13045773f8f.35.2026.12.05.09.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:39:21 -0800 (PST)
Date: Sat, 5 Dec 2026 18:39:20 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
Message-ID: <axRMSAhP3s-hHPy1@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <179649221052.3305.15602691154606585271@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="G7yaP/+MrZOkgDph"
Content-Disposition: inline
In-Reply-To: <179649221052.3305.15602691154606585271@kernel.org>
X-Proofpoint-GUID: SCq0EBPSdgbDquFgEAGcRHhWllR_ShaQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX5nN2l4NQQzSn
 m6XDPWTjBYlCzBgyGP2gSPpe9pdAiZNRiryAUHvAlkqeuPM0YJqDlSftBuV1i3BzrW32xGlgn74
 YNZv4+htz9SadoEVH7CLiGquzSICZmbZaKjlTh4Q1XaXPSL9k0mrbE1Phz5oNHyBZ995ghjBky9
 mvPvxOmoSZKChnWoBNnPY6m3WGvPnJaoeRj7Hb7Eq69gqe+CGtncJOnWGHXb5hVc5PhYrjO3SCv
 pGIYe6mLpWammjuhloLbmlRejXDLg7/f+RoO4ECSTSRj2JsPOKc/bt88wGfrQlPeaCCMdEyvE2v
 Mh3Grtp4tGmx8jwEdolY87Z7kohoMGLJt/SyYNcewOvhGQ7vqCclPrlNmf713UOyoUXOtB+NeOT
 vV2Hs5UuZ5ksQHSzB1QknrSQaabsw3XARkFUPg/F4knw7cii224IRK2Mx9+n66v4V/KCO6lPViA
 DMu20gqHZOzPmBqtcbw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b144c4b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=B3okE6xkt7-XG4QQ1noA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: SCq0EBPSdgbDquFgEAGcRHhWllR_ShaQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX+6RWxIDDcrHU
 +c/ghUOPpSOwqoem+Cd+6FQWJGqAIp4pimcwN+Wtcz8UxrgW0C2djcjWotMQfE6ll683Ph6UAFm
 jzLTd71k0fTUdQhSKSxb12Dh89Dt0eo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_093925_168095_CC1B4C0E 
X-CRM114-Status: GOOD (  25.41  )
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--G7yaP/+MrZOkgDph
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

I tested the fix on a Qualcomm rb3-gen2 board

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

--G7yaP/+MrZOkgDph
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRMSAAKCRA6cBh0uS2t
rAb7AQC7U2af6qbCJKUbOHQKun9fy2S1Gs1RLC03T1PAwi9fCQEAwva4q7g5Zcqb
m/+WYychK6O4SMl7o+9+001ctdwMrQM=
=52ZJ
-----END PGP SIGNATURE-----

--G7yaP/+MrZOkgDph--

