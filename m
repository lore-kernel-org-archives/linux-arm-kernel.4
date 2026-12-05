Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C001606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r9naVXQg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MNEEBEmp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/UHkqpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=; b=r9naVXQgA4z0Nc/bFiNFozdTrJ
	OWvz+FtIvOOQQnPMCHzjYwNCGL1/9cpHZRWBbfScQkGFCdNCLfktHK0QZpTBz0m3bMdVEqLCTaXO1
	e3cqQA1AIJWkEsBSVO1du4y+GOjYYMwrg4bRGi/YWfX14qtrM0eBFwncEJGvDZmM48QwG05O43q5X
	6FPzdzR0miXHmpMUlPRJMl0giAPDUfbPUrHDYSQGcQEp3rXrBAz+Ss6da9DUAqM9mIDk/SverkWf0
	q4ijI/kQjNU6U5cZ2qOu1+vdOzuP/Hd3dQqUfW7hkT+1u9jMm2+a6VNlMwULLU6cZzJWVdjD+/31e
	Eeng57Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtgb-00000002jKc-1WN2;
	Sat, 05 Dec 2026 17:36:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtgY-00000002jKH-1v8m
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:36:35 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmeXS2376254
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 17:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LN6p2mZ3VMpWbzg3x5keWQaG
	4OMYwzhFP3e93wAydKI=; b=MNEEBEmpu2NIf1Demt3wZH0KI5wDIEhknpITIMBa
	hg8nlYs8YtMrm4iF7B8Lt8m1nYCEnmV9lJ292eNx91Fv7ImFANqVP/ciXVCU6/Ye
	MlQyogKe5kTjht/NhIXfc9OOvdppzsTqwwYDnRoHoahst8wTziUGUPLxbgi1a6kg
	FSCtO935VjZKlGnjGswlrTmGT0x58YjjG0YXKpMz3jwaKPbD5H5iOnYSIj6MmfjV
	VkbGOlxxpe04GXhimAE/jkxGMb8u8D7o0eyUe3rKhWpIvjKZ6pAPf5uD/rzL6qRV
	rVnHtEfUUd8AORF1ZP3dIsSWQRLlcWz+UZIABGO4SVTJkg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc1j6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 17:36:33 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990ca9607c3so1032994241.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492193; x=1797096993; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=;
        b=N/UHkqpA10uXL8RDiUuPfRDnMbJoExikpfij6iS2PdVhMUyX00xv2wHCp9w2LMYTwY
         H2Q8mED3O5B3jetxr80ECTQQjPM0feAW/v2mAJ1QmsaO5A8x4xK+LZGwuWasADzkHAH3
         lGtOz2sfSCG0Wv9nwzVwNeJk5tGc+9kqMq5SfkVztLLNGwab17Dli0PzYSnnZkGw7gQh
         ezcUFkAa/zwt+an11Bq/Egz86wtsZ0yDnON5mbQSUr2nRVe7q9lhj55U516xzHfT9RPF
         W7tBha0jRaX7I5AbBHFlVosBWOtcFbXbwz7QZv6nA65nijEJ+cy8fC6urI4KOcE7/GCM
         teEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492193; x=1797096993;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LN6p2mZ3VMpWbzg3x5keWQaG4OMYwzhFP3e93wAydKI=;
        b=Io3K1uX/b++dUZntzdFUp0mohoUAp0tWplLMNnb2qcgcAlq3HRCtxVWyznkek0PvVL
         qJxozp9cFHXlblBtK5zLczv1JlUx8ln8SPO2XzMs1a3JnBC92R5buLsq3EGRBG5e0J+O
         7kRJweNG/w3fRSJlangb+jWIliA5SqtudlSNBDxK12iJEwSFTgj1PPW4MJZLKHMxc/Wy
         2wTp+YM2ClN4eMo75GdK7RLRrNwQbdBq+6QmG/6zEuvD3mgItpmX1qz2l2m4OLvJ2+6u
         TXMpCOc8i3C6AGJkebPY4lNQS1EM0PbnjuVfk7K/ucGOtM4vXqD8VJZP/M9vh9NAwnbj
         jmtA==
X-Forwarded-Encrypted: i=1; AL+hErHtrRsrahDCcEyGqfJbkn5kleM+5IP2Ve+lFfdKOmyPAw7gT1T2wuAu7EjU0eV2ZvbMZe8Rc2vtB/oF52TKwhaa@lists.infradead.org
X-Gm-Message-State: AB4q+uFs95d2ZNBSWNETanev1hTiZzAjtR8QaBbGou41WK+/jldAQ/+s
	v6oJ3SvrjXTkWNrQV4FVuJSbQBIWzqkytdwUsikkby3c7lkn5lHVCVyGM7fSHJmrYpb54L4sJLv
	CJfki7DMDgpOd5sWwFWbkNyKiRgXI8cRQcv0gw30H2cJrOAySK1zYR7+LzuknjbMPYZYA4bLHFU
	qRBw==
X-Gm-Gg: AZFdTZe89TLFHhbhsHX8cSmzac5QUcR/HowzM75uIEDBUmVF0g9FMESAJUYpbdevSWg
	LqjfuEKK6sKjUeO6x88R0Fo5O8ps9jrmmZxzdaOC4mDKabqRPSohUlU/Th0aC8rsdrk1Iw99Wxq
	EXsK/GKv1Vo3IEGs9wgu6wLMnaJpTf9bAkZAPg61H/3Cj+GgOVBEr2ZjRwgRNcFiDnlsVtwTdcl
	HQwrmYAVYczeUyiOkSZi2zT4mtjsMH8k8CrcQdpK1Em8RVfruUXGs2iqwSsw6bpJSE2et5yPPEL
	9fILL+4PZzuw1fYspm1TWW8dM+nwPd+3+pqE+Jyk6Jy3fKf48MTNHKPpr0DQ+jhWexd/O3cIFo5
	ZpTDvnkerPbXBQ/sPSxGaJV2ML8tSnGWG3J64chJzaa4nscTVuXaPLkGq83lcRg==
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr4936099137.10.1796492192601;
        Sat, 05 Dec 2026 09:36:32 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7a5:391c:37ac with SMTP id ada2fe7eead31-7daec795f58mr4936063137.10.1796492191825;
        Sat, 05 Dec 2026 09:36:31 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm11652088f8f.40.2026.12.05.09.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:36:30 -0800 (PST)
Date: Sat, 5 Dec 2026 18:36:29 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
Message-ID: <axRLnaG7bttJPhoL@lore-desk>
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
 <179649197135.3305.11939436772334098751@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rT3y3uqUJsjlmnJl"
Content-Disposition: inline
In-Reply-To: <179649197135.3305.11939436772334098751@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX9jNpHTjI4cIh
 uHE0MJSZPzOsQLxurGansr4m1JAZdAP5gLW2AeVolQe/1Bvp9FDVmzfxtohcy3pwG6RDHObSHPQ
 hTCQxguQMFcJz1psMyoM6tETgQLZK54=
X-Proofpoint-ORIG-GUID: p6B-GzfKivPiBxBIztNU_zkcpvIbF-ms
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX76zCrp7Vl7lx
 fKlk6rj1Nj7x9rEaBNb60uxkyt9IT44OFeBsWd5eqfEFJPca82yP5NXVlQn6s69hnMiUMIAxxk1
 8Pa69p49KUGiZ/Sh7TCyEM+5LgsljTIYhCejNCwY1N7k3oGXS7GapxlLIXntn/QInswy+mqk0up
 swpVwzoIPzoLp0PRrADa3zx/Lb/E+ai3N0T8ugCmW786Zf8hNnzLmyx6RGoQB6mWYGfttSxAamp
 E91zOsu05RMrsVvqUM2X9fjFSys11DaKowM3D/dyPWdMkcBAYBqJAhfOl6hHfu6lf8jBBdqvfbb
 D75H2KHOGhqpcQm80N6ySumJfzK9g0zH0HSg+KV6ZbxeW4zL3KYF/aeCADNibDx3wiXL7eh2dwF
 fG6JdlgqUIPUYrFlrmXavYP/ec0IfxDzjSn/WjMu8tIWhPVNZ1YSnnqch6ok5WWRw3J+V/deEuu
 FozOr5awA/aEbef2lTg==
X-Proofpoint-GUID: p6B-GzfKivPiBxBIztNU_zkcpvIbF-ms
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b144ba1 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=DawnFhhPAsYLNWhNuoQA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_093634_663584_62DF7152 
X-CRM114-Status: GOOD (  25.03  )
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

--rT3y3uqUJsjlmnJl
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

--rT3y3uqUJsjlmnJl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRLnQAKCRA6cBh0uS2t
rK/OAQD9+uhtefbvnkr1XaQZfe6/u3cJ/HmgMyenEIpR9fVdKQD9HQeJiNPfFi14
uRx0SrL9QGsMvi4Vk2CfCk+PzkaX3A8=
=faQJ
-----END PGP SIGNATURE-----

--rT3y3uqUJsjlmnJl--

