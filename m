Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BB2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kE+GhoJf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFtovzSX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AIu2wS+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=; b=kE+GhoJfu1ZeNF7RbB+GPvRg/H
	kCg3s6jjoFKcEhU2p0jkdRZbghd3N19HNKwoTupfM5aBlxYPpXRoF/HwdEmJc6cbEnWMYbLTEiRy+
	rCeOQD04XcUg9hOAGAMziOOV+3MdEkz8ggSYZLKHMFeUvkIhp/kiHU/aKEPUQBr/Yft9opULmBTEz
	NMp+ymIwjsxWVpPGAD6neBzfdI5o4o0Cmwh9gTH1VOhLw+xOBp/dAqhUMHN/GMmwAAlDGJjAZjhKv
	WvHSbM+rruDljUTUUQtVYfhWaoXrM65wO/1TWXrY7bGJ8k/wusXvAYieHHaWvA4KEDlPAB1AK6vbm
	MqYrS25A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec2g-00000003IlZ-45q6;
	Fri, 18 Dec 2026 17:46:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec2e-00000003Iks-2SbK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:46:53 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtpxp2659405
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 17:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5oCoDRM04M/6Ia3Z5uRtr/Ie
	5NQi5tW8EKZfXM0kxj4=; b=iFtovzSXQ56IuyCZO+CBCQQVK4JAQbX4KbIN2VsD
	yK3Wu8ElsHQ1Rt9V5NYEzHayGlZxIB6T1HAel89qQJqcQsjFbD8sTDsIH2Nv8XYw
	2P9PXvQrp2v5i1tiGTyjKPKRpuVnZDr7NU4P+lwBwHv2Ivc2sgzyj7u9drU8LGAW
	4ktian0XvhPpSK8ZblUioMnBnXTKl0X5cZpQjmYANhdMVNjI1y5P47RVUC4ckT1A
	lgq0bXUUeHpB6Ronc55Vth1smICZZhOkAPrDyiijciRTSIWK1FyaeDGZy+p/DDTF
	XPPKriyUPT8lDYYe7V4nfLiErYM8FRalzO4LsbS55zPOlQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5bht0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 17:46:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so523493885a.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616011; x=1798220811; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=AIu2wS+xmHYSw22CtMCiFNcWFPVMHd6Ih7c6trCLBDpUF7kCry8j6+WWNtZBys9EXM
         1avLZXwrcyOkNQaHApb9vd79u5CbJnYwRmOPnHmVmH6LO8ysoL6oJxUK444NJv4FYi0R
         fOePHmv/loMiT1Hpk5X0CMvTtxACp3oHQBDeMl2vOzF7gmOmSJVlrCKi51RoZzzAo9HF
         teGsFWuwjOLYyxwz7Nqe+a2e6WO96XSG9hmxTkN2BeuwpCouXLgOd1CmgiiJO4xJGqTR
         Vos3xyTbTATOyKDcMlTeyQ7RqPHuh3d6m8qBuOQlJYJbzZnO3HQlHtCIVQfPnmNLmCTj
         0aWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616011; x=1798220811;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5oCoDRM04M/6Ia3Z5uRtr/Ie5NQi5tW8EKZfXM0kxj4=;
        b=QaQOQkE6/1J95/P2zmOZ0fIsJPEyuWUKsy5vLJmK/K5nOvzuNhBwcQER680PO2mN6N
         MNhuHCLP9xOIQ+dkdAIVMtO9BBVq6XuUtI9MndfLCu+CboHji6E+t+nk+LSmBcZ3OBCU
         DH0WBpvkDn63+/czTn7ESs/aBdVeNE44MDcReKJZ9Krfrqm7V3vuft5TtbHCBRGnufvV
         D5fTn3L8aLlhScIImC2z85+9uxJXu2G7e2ngN1GfNKBMUEQsfcAy8U4cZA7WhIwFVJx8
         ZxnBJiYKLaawIPLWuFO8Ko+Xf0m2Tsqe5C1HMKitlk8usJOz9Eq9UZIpwUwhzXOWnVtI
         u7IQ==
X-Forwarded-Encrypted: i=1; AL+hErHDQ0Ac2pbh/PhVNTJ/ozNnZzHnhXYzZ+56HIt78Gx1wvP4UnFZ/moNYbY+qEz10XwytmwQ5qpnLm8rbjIIeySP@lists.infradead.org
X-Gm-Message-State: AB4q+uGjJfsiaZ9nR/qMekkY/tr81S/XT4EMmgpEIPrGTI82YKfrE+Mn
	dcYangbJiQ7XRpP40ySJq3gdUtrFMHAECI0NiHO0E7OJorAyv3JMUzq9nMBjcXbvsDcqQNPT/ol
	kj+pmnmpNyBLxTVfAeHtGXNsfp2juueIJw8Swr5Se3dm79t5y16KsQAwh4uqRdjuxKkeS6VrVFf
	Ev3Q==
X-Gm-Gg: AZFdTZciI3R+uN6LPXeBYIjouBbWWGe0T2hRRTGzJmMrY4hKvUgzC7+T/lHcokKxpoo
	sd+b1mo5DaV6++COIyqODp6TozrNE1Jv9b/+uPe2O/TO4CB44mtCLCOPLzncb/i8/gJENav1Og+
	SDTX8ZsqUsOPD3ZAHI4PLXXGUQJXwg5mBveYw5fyP1sLH8v5BMAF/BloA8ueL2ufwcom6lqeH2k
	eDjxZSv0URixM/KpIXvS3ziZ7y54R3PAopvGFbvt4y+9oldVOqSRJnaQlEoBw/92kSzTs8mIu9n
	RfBUAIL0Nb7jRD8gmTlNZBq32zxjC0JauLKvC+ezrN6pi29733lHlSpywzKKqQWQsJdBogk5bEb
	8GsLxLoavHcvknR7aLw2Gx3nTI4pgR5nAewCMLBPcWR6EEXGnHd2L+7pJU6ej9ImWdiqEq10yww
	Q=
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130465685a.8.1797616010512;
        Fri, 18 Dec 2026 09:46:50 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr1130460385a.8.1797616009959;
        Fri, 18 Dec 2026 09:46:49 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5093sm9953375e9.1.2026.12.18.09.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:46:48 -0800 (PST)
Date: Fri, 18 Dec 2026 18:46:48 +0100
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
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        Peilin He <he.peilin@zte.com.cn>, Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx
 multi-buff support
Message-ID: <ayVxiNbpJi5Exqsj@lore-desk>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
 <179761092846.382735.9681343076371487738@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="YcGVNJJVauiG6s5t"
Content-Disposition: inline
In-Reply-To: <179761092846.382735.9681343076371487738@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX96VXnC6UWjRV
 rgQ28UoXIaRZs1K8EivtSw3An8FAo4cJHbCpeVburnewIoZQMScUGSfLFkB3wTNq5PVHIYUVKJd
 J9rfgZEvtoeJn6RN+TBNon9yEV/GrXMVY9XRDylp50OHO5zzigrNWbtDA2BjWwyEGYzeb7ogPOA
 ENXTF3XFq4d1wQGIPPEBFfTNZ57ZM98XQEUyWDem3E08wa9/K5xSEpumqtGV6yXdBltAMXwiUjE
 NjsPxXs4J91ls/VUZc0D7nG+zwWJs2HyFSUydiXWFxt4by0YDoUOCaeuxHj02DeZBWwet7B9JCb
 s2JBGuphqrWgLODKOH22OtNzE9tMYvxFHBg9RWnT+UmQzIJVcTuIUtFjV9Qa1z84Tmb8UOsXeDI
 zou9HcAZi5kQjLZ6vaJdQPuIxqj2vi7pxJLcBaP6yl43y9/7hfGmchQn7RTNpC0BRKEx8dRVyHW
 A+ghv0NZIof/mBq50sA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXw4zs2VZMTSa9
 ktOjlXw4uB8e1YhCqvHzByxEKkASb/SrlqtOW/vsMK50iZcyQTn9RZJ8eVzbUnI+JuEFnuVzkJG
 TTGvKjy5oqtTXD7zR0nqcG5DrqYqlEk=
X-Proofpoint-ORIG-GUID: xcZ3X9qgUvC_U-HipD2k2ynzH03xBbNc
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25718b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=5Ya0qptI5zJjs31VOUAA:9
 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10 a=FIC2d_jRH6GUlD4Jw6AA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: xcZ3X9qgUvC_U-HipD2k2ynzH03xBbNc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_094652_648198_B1FDC480 
X-CRM114-Status: GOOD (  22.14  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--YcGVNJJVauiG6s5t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I series has been tested on a Qualcomm rb3-gen2 board.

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

--YcGVNJJVauiG6s5t
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayVxiAAKCRA6cBh0uS2t
rCaPAQC8/NmqGpJEevRoX1teARw+2w/nc5wPUE2xOOjZSrJ1owEAzqLmNXa8orKM
7KCfQPabkw/ZnNPz5bBQYUcR5kr9yAY=
=+EOr
-----END PGP SIGNATURE-----

--YcGVNJJVauiG6s5t--

