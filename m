Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF79606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cz/2N7tn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oi8LMpWW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TaCrCK+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=; b=Cz/2N7tn3mBB0s+54mgCzQl3QU
	c5G+xMS0Vtdh0fQPOgFSFcWhjJ3GorB9zBsgW8V+rD7pWHnoT9MMpeoOP9sJ+49RRi4ppJH/4v+bP
	6Sj1EM3UZW4lJnLcoRuUVhNR4pnVhYh/O95ugI6WYwVU2T6EwRIl31X5QlE8n9BrTRLLYTDSjmUhY
	NaO0aHnCKzvHjqddgSgOfgvNzQNeyef7jLj10oNbZjOl/4M3yeyngFkLwG6lTzADZcdnKyr0PI04G
	ANJw4uH8xS3gJVHp6ZSPVsGqNDeJ2NBXZKdk4rCDpuCd9rSGySL75zNdhsieL2Z0MHm3ag96i0+a/
	hzBLjebw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip6x-00000005DXr-1Meb;
	Wed, 30 Dec 2026 08:32:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip6u-00000005DXV-3AZ1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:32:42 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aFAd1468144
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:32:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l6CCuEFU6SY6tj14W48uNjPb
	547Hh2AnUKiE90BYTC8=; b=Oi8LMpWWdw1AI/6DLSJRdbLjcxzJvzw8c2nrd6qQ
	m8mPwlr32S53VRD2cQ/iQavEUHXfVmdgCouX0hESpsSdPhXLRIK/sJG2cm7bB/ck
	snL9V0MzbifNs09v0Ffiboid/nfTVtekAkuVDGTW+ceOMbrbgKqLxAT40UNVY15M
	61WibKnj8YsGJIU5xX3ZBAQBa35fCnIls0nz4+ySn+HcPCOnV8//y4I6KJY1dVOf
	b2Qngv/lYuizH4+3seRCEkN3vzhSQr5KCFJiaYuP/a8AtKeEFDHvI4J90NYodAkA
	rVlkhLP6ASlSqOT2w/UZeqfoQbe2apvT8gfpDIqnDyJX8A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa410vq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:32:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1263428385a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619558; x=1799224358; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=;
        b=TaCrCK+nHG8RckOoH/DwIsikNeVxzUKjk1oSNaPrnBiAGzXSVcGyI1MSzJrvM41+Vd
         +KG97nFgLs/3MnSSLJFyidZ6QP3+yZfhfSNw9b6l7m9b+be0seu/b3W8MPKZieci9pds
         +jlJ+jv5S3o1Edy7qjPP5pk0VAmUWJaoLFsOl8qC9uc7pBjgHjER5Byq8i5aXRmUMu+U
         mgO2pxSdstKE0UmhjGegUa+9A+suGB2mgmerSginWT7P//aQGIiWUOKPATW8KnEScKak
         G5UTDPexUscIej/6UYOclvB3FCqOQ7RojKXGdd4hffayc3SNlMrjGGrdDX6SVuvsUchf
         +CqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619558; x=1799224358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6CCuEFU6SY6tj14W48uNjPb547Hh2AnUKiE90BYTC8=;
        b=cbr4wWXVsq5ioyVSk53hwuo3ZduXRTCZRVqJTuYUyi8AeEWwBS3BUDvtXLCBQNj+gK
         9g9t3Tw6eWqWkXJiNLDRYIFh2km8q7Fo0tV2EuA0Uz6aJzB83JFAnGjWd+BiW4v4zNq1
         aeqlC3DGiMaHD8YpEodM8WfXUC9ASZPJwoPlGV1md6FH2KCV06ereh5oI3umBHgl+80Q
         DFRSY+3inT0AJqW6ZWCpTn9RMvOE6Vm+kdp2vyKnzVnKAg+WN12ZpKyx3W3wrH4lvUtb
         jAmSbCZB8NdKSQnPr9/fbhBtLc5Aq7Bk4OiYkLEZ30BS0kyO5V7pwvrZChuvNb+JN+FZ
         CDMA==
X-Forwarded-Encrypted: i=1; AL+hErEZ5/bK0AlQOduaEPhxKYCFshwemppNnVCXRgHyNuAnyotBgoeIg0ZtsO/KBPTrLxdwwTVeDqYtfztW8cUhkVEL@lists.infradead.org
X-Gm-Message-State: AB4q+uHap6ju1MloECvPb8njOfrlek2J2oGjTo4A2v9kdt6c/ur+BNZS
	wrqsFziWCOVKUa4zbgFH9+ORoigOJYBI/RGZqthQDJYQhsASPkMp6EfstvZNCqhaHRs+aZqvCUe
	AV2KQ8y4irbNCSuCBxJKCztLJp+WW4p7jp9jeWkQO2uTGy7Ihq8iHKImElBCp05VP76Nl6Cw5vg
	GCZA==
X-Gm-Gg: AZFdTZe/404NXjtYvrVvyggNBM9f1Fm/K0zzcKdXsBnnfB911nO+ejgKPgi9hBL0oN4
	SujFwvcGDLE8/Fgn9sdHfWHzOUnekpUAkLPgPjFp7Pq/x2uwZim7XuQKRqL4ydcGOfX09lwwO/5
	l71TMj3mWGPtWIXs08XR9VCEUSkFbTUtAbdohH4MqzJa1Qz+mHlssud/odhTTPgHSzzapfV6Zlb
	OOwCp72bjJ0JbwngCz+viSMmNzINX7gfFL39vsP5uvFoOhLfk3MniDVQ2I43wBYL2zwpVT1/cqY
	vum6OGVLkJdHDpZcFvsBZpsq+HTsF6XZupdYhDRuFXzH69vJKzUs2E3Tmb6CE5g1tUDbQOleHir
	tfhNKmpr6FbDqN2jy0n2b29p2Kvtj8I9MMiWWoyy7CSW+EvX0gLia0moYT5/pfsPkOmzGDw==
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4832483885a.16.1798619558360;
        Wed, 30 Dec 2026 00:32:38 -0800 (PST)
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4832480785a.16.1798619557774;
        Wed, 30 Dec 2026 00:32:37 -0800 (PST)
Received: from localhost ([5.30.7.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm616605275e9.5.2026.12.30.00.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:32:36 -0800 (PST)
Date: Wed, 30 Dec 2026 09:32:34 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev-bot+sinfo@kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <azTBohUM852MukEL@lore-qca>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
 <179803234069.3287.10655544732108432756@kernel.org>
 <ayvuBsN6YQJSIVke@lore-desk>
 <20261229175333.67734c21@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="KO9OkB25FEKMqUNr"
Content-Disposition: inline
In-Reply-To: <20261229175333.67734c21@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX+dTboZITWdPz
 3bPgjGV9L4Z4pMGsDgq2mvdr3cF/dE+bfa/4hhVfEyFJcozQJZZe9dg4eT8dEzikFd2NmyQ8/J5
 vt7wlWqlICUxXX0xdx254nxcuL4E9SvxLL6UsXLXPZwf4UzRCMf4vO00/Lm9KAxJhCpLXPEqnjx
 QwfWot4BrV6TmPzGmFiLTIHALJ/jo/RQ9I2wpGBSqwFICJ5+bLIdJA8zqz6H17iMdyAT2jS/DBt
 xk5nRE3HWwFAoPrH4KZOGheVVL4uAafIypumbDyomld/IfIaQt9OOIwuQkXQAWTGhHkew7Ue2Dn
 /3HaN4V99n/sqaBFanIDmfvpESD5Ru9ZjTOpaS6MgxkpXC50jw+UHcXow+r2kqi5BGFG4ZeJ4Ak
 mxdFpRehgoIgV+9FxnAFZA+kgZ4BMMJ731IEJZPj5fmQkefetxmUPmrA54hYISCSzNVGUD8arcT
 3QJZ2sy1kf25nD1FTSQ==
X-Proofpoint-ORIG-GUID: 1E3dPvBGaDiC201Z1HYHbO2xwMH5FBBX
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34c1a7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=V7fhSTsUpYQqxhHPvmxt+Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=ZSqIyXEH5g7ALDuOx8sA:9 a=CjuIK1q_8ugA:10 a=Iol8fLeiY0a50Mz2J9oA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX3tIJZLmfIWVN
 TS+d5gJMwm+GahU14uyjYneeU48PMm+Dry2RBZROia1MrroarGjsyqm93AFmyZVo4bRLz41hkLz
 C8eWnP5NYvyn8VIO3v5M3f8n2MNmUMU=
X-Proofpoint-GUID: 1E3dPvBGaDiC201Z1HYHbO2xwMH5FBBX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003240_921109_95084707 
X-CRM114-Status: GOOD (  28.72  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--KO9OkB25FEKMqUNr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 29, Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 16:51:34 +0100 Lorenzo Bianconi wrote:
> > > This is an automated message. This series looks like a fix, but its
> > > commit messages seem to be missing some information:
> > >=20
> > >  - How the issue was discovered, e.g. hit in production, hit during
> > >    development, syzbot report, manual code inspection, LLM or static
> > >    analysis tool scan. =20
> >=20
> > The issue has been reported by sashiko in
> > https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@k=
ernel.org/
> >=20
> > >=20
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel messag=
es. =20
> >=20
> > This is a theoretical problem, I have not been able to reproduce it sin=
ce I do
> > not have the specific hw.
> >=20
> > >=20
> > >  - What hardware the change was tested on. For driver fixes please
> > >    mention the device (and if relevant firmware version) used for
> > >    testing, or say that the change was not tested on real hardware. =
=20
> >=20
> > I tested the patch on a Qualcomm rb3-gen2 board.
>=20
> Could you PLEASE start adding this information to the commit messages.

ack, sure. I will do next time.

Regards,
Lorenzo

--KO9OkB25FEKMqUNr
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCazTBogAKCRA6cBh0uS2t
rBQ+AQCmcBjrS6VV3Xz2X+xPanpDfUTRFvKVX2wY1rD1QrgMrAD9HcSQL5SWbbwO
V6Ee8cETBXv1buhQlsYOrn2Ie8BQ2wc=
=8yMK
-----END PGP SIGNATURE-----

--KO9OkB25FEKMqUNr--

