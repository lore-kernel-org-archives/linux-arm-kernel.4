Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9DF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zURJp0Jb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a78C1Jod;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xs+jq52t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=; b=zURJp0JbMTSqB+41w+6oOFqqp5
	I13YyvIt8Qv0qgh+CQR6a6WvLUqpXOIRwyMAM46IK5ZNvlGZHbxndvWoHzpqoLanvMepUBGul7S+M
	4hE5oP9+eQ+UDQfX+q2jDxBY6t0hqRw2qgNiw7UPqVdcSU6YRfK1pPL4qkr+ZVGKcQdkwem0y+AF2
	Pfqs05vz+2cvzpt7DlAx/MLl/47FJDLy63TuPmQV3rtJzKlUr/vhbePYpjjo2liU+Omh9PvFZXJ98
	E6KnaDOP4ACqmVYk/KcuF7ECKWTHyvxyvmaEwTF4NCa5hkV8nVZwEp1EvwsAANIfXdEmcPzvJOF4z
	77XzJgmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1T5-00000000w7O-2ixm;
	Fri, 11 Dec 2026 14:19:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1T3-00000000w72-1N82
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:19:26 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGde3115512
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z1cd2Gf3qoPrhTtOI0nXduBf
	VI/EeyoPo1G0FjcF3us=; b=a78C1Jod2K9jtTLHIOWo+1TnkzM/8kkDKZuQypmc
	6DJABU2ekMwZjsWVbG58GZc6MEFQt0IkTwe/ZFUJ5olSz779T8g/f4SqNabJZ/mm
	tG8A1i7QEzESb50UiShkonGomJOqm0VqhIRHLw9n9THHSw++6n4eNtmCzd+qacCr
	6ikOA2SyKu6bas55O/w88Q6XZhYxEdW+dYKAaI2ntAvyWjD+QpERB7oxNI5E7WBp
	u5ofxZB+sWcxETmZAA55YaGLj6WZbwTWA7QwMrmUPSskV705SyHLKfMPEpNtHysN
	U8T5Xmk44oZZjXjBAVjrqllN3v59v4E2HP+r8bIY0IgBag==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htkaa6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc37ee6562so269512137.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998763; x=1797603563; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=;
        b=Xs+jq52ti/vliMtwTieNz1qiwg4TeIF4Hrr8LcaTXkxipe0qKPquupIJvRc+NZ7yr4
         E0ychxN20VFGYAwSnNWcX4HhldVy/qRBEswOODvv+uRdxGFC4d5B7KUu3t49bzIO8GNC
         oKw/1/dVGqewC5cgcLxXfFA1x5rRpGRBk2YaMFQpqim0yJil/Z/1SKAnF+bxVRZ+jjwX
         CbJx0EVurVUl+7t3WXJRn6jClj2+gf2ecbuFsRaLgd36JOlS5eWwb1QMtYAPpXF5tDDM
         xITmyZWkeFRnbYUT6FcLpnA+Ta7lU9KHd/vTBzI+G6cJHd8yUf7Z+XiNuF2eIwzs9gTo
         v+vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998763; x=1797603563;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1cd2Gf3qoPrhTtOI0nXduBfVI/EeyoPo1G0FjcF3us=;
        b=biDDwXa1OKSuX8fCf3dVkyGLW5jfyQ8CEkTHHB8B2whIqsrbBwA6uadwz7dpB+Lavn
         QNBlfMUbPFY7ADOkvMoMS3jJEMhiNdtgEZp5QVG5290nkbHQ3Dit5uX00N9CADcV/wIe
         hGcLVdlvSp9D0d76EJ92r1fi2BX36zEEN8nMDHm+FEQMUPt77Xz1lvsrZLpjXu8NItAt
         NSpp2fPcWWpy+NTkbK0LSyFP3I1KRBuycTClSvxq8EyqsLU8XncYcsWVXeaP37RtawwN
         AV6BRZiXU4YNOIt92Akkzm+eSfHvQoDHGy1LYvq7Rm9uJUFo9G2YaJaXvwTYvom8oZYv
         kGLQ==
X-Forwarded-Encrypted: i=1; AL+hErFAqDPtz6njhhP6rSmem4xxjYqpSk9HtorA/aDzwlbDxvHUbItXwSlcmMGz5t/Xbw3PHvxvUGWZA+O0v5WSV62R@lists.infradead.org
X-Gm-Message-State: AB4q+uEwuTNLUtRoQq2jknQcquj+vvnGDbmmgnHLlsCyteW3w0Cm4Cl2
	PpU22L2PPk0+VQ6I681NsJTfPa+7ToZ6wiGNjW6iV8n/FRnl/58jgpfeM06Kq2R+DihTZLtsSlK
	tKoYEoxxuwaxDfArQI/FLlp/dqiyF8KpqrupzjuA7ebg+yQvSJP/fN1Y1JLWyJlz/SZwSDMFWnh
	CHEw==
X-Gm-Gg: AZFdTZdiUTGVzFxIl/tbEZGMgkVOHPXdkAgIiMy+5GyyPnuADgib/s0COrTMrRAptwh
	+7mwmzZZqblYZH4it1QgCwDOcHso0l4uov/+RY2uriphn4RsEAeO0KoHEo5525TD8R9x1hQrZQC
	rWfsSZK4bny4WFC5Ng/NEf2VF+wMMOpVMEC5Qm8eNjbAcXknKzkAJmBvoBqgwWzhaAIUBdoOZet
	F+A4jJOm7Bv7d+UJEo65NRj8YLsiyxkJa0VqiAGEOuyqirTV2RSr+Y+MwKzJVDR84cpu6hbP/5s
	pcD1jWCUCwMKuqip0Cdf0UobFUbYvEy+XA1uN7kzFXY0s1YKC1MOB0e4xdlnWrbIZiMeaMtHnb8
	nEtgxZb3iXR7adkJbiL7ILSi9v76LEzPEfFdxY6fxuQuU64zyxamC8wEUeQq08fA=
X-Received: by 2002:a05:6102:50a0:b0:7db:1765:cd74 with SMTP id ada2fe7eead31-7db7325802amr2013643137.25.1796998763295;
        Fri, 11 Dec 2026 06:19:23 -0800 (PST)
X-Received: by 2002:a05:6102:50a0:b0:7db:1765:cd74 with SMTP id ada2fe7eead31-7db7325802amr2013601137.25.1796998762638;
        Fri, 11 Dec 2026 06:19:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee10csm5690560f8f.3.2026.12.11.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:21 -0800 (PST)
Date: Fri, 11 Dec 2026 15:19:21 +0100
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
Subject: Re: [PATCH net-next v15 0/5] net: stmmac: introduce XDP rx
 multi-buff support
Message-ID: <axwGacYcFSCzYZnw@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <179698515162.3307.13704169718840554349@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+oJ7H7Uu/+SDnelv"
Content-Disposition: inline
In-Reply-To: <179698515162.3307.13704169718840554349@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX28C24H0bF+em
 wD74K8Bt6aryCie3AvqMk6R4DFgEsitMUGzjPElnf+IGmnCxBw2je1nX8v/q2oBN4LbVNvbf+7C
 00AXm1dYG3gQCziGIwd6ypP3lI4w9KCwcquMxKjS8MDKxHnAhC6w7RVLslcRT2SODrYKI8F9lX2
 upq+gdFelz/dtiWVlkSajtpdeIJIi/JXPzZPL7Kt+1ytIC/m39PnhjzmpHZN/XJ8clBa3W9rvpD
 tslhL+gywyQVjG1emw63bbVNKVkqMwHzj/kFunfAD1aBgVvmXmvGBnmGc5UbJicut07SPsfc0Y+
 6PqxAv8Tx6yVFeCIRrRoHMKJXaPWEdA5FGYlPmegF59wAAwLpbTH2YAtjZoAVo/vLe//oe0NIt9
 1n994p85ABWo6pdncH5Lg370TwLLmx6Ybox9eClRMe/SywwtZFmSUyNWqBEOuVl3PBfTb39eMU3
 /unTz+NL7vuXpu4XSHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2gGP0OA1kbRP
 czNp4F61o9nVmq+PsbDS4QKE4wjJ+Qu+SCRR921rRyhNMi+s23Nv1uQhi6BoSYn2c5MoC7tP6L9
 xEAEVedNhtEr6cd/K4+V0GoOxer5znw=
X-Proofpoint-ORIG-GUID: Sx-PXBWQAz3gghOzO7ZYQtzk9nURkZSh
X-Proofpoint-GUID: Sx-PXBWQAz3gghOzO7ZYQtzk9nURkZSh
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c066c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10 a=EP4NCcJkHK38aOTCqSYA:9
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_061925_506876_295D2721 
X-CRM114-Status: GOOD (  25.05  )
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

--+oJ7H7Uu/+SDnelv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 11, netdev-bot+sinfo@kernel.org wrote:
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

--+oJ7H7Uu/+SDnelv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxwGaQAKCRA6cBh0uS2t
rLKPAPjUmqxjZAdyTsKCgTy04e0NocGRkjadSw00NvJh1jHvAQCVv85khB5EhZ+9
C0qsoTJR2ODL/5F2CLV4EjMnCL+YBQ==
=0lRI
-----END PGP SIGNATURE-----

--+oJ7H7Uu/+SDnelv--

