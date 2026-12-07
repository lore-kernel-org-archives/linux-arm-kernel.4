Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D75F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Us/j/cdq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJFYfiYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pc6ThiUD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=; b=Us/j/cdqC47NUeT79alcue+Rcs
	7U2ONBYHANkVvQ+gfReEdeJxQc2Gk9FGWtIcMFIsFOMMktkVq+Aw1fBzoZisIuFVKQa+S0vmTpbJi
	7F1/hM1baRPoB5ezSdnjXq0fh6APxPmvDYzOlprF3kj7gTurviC85GPgVWH7523l4MR+Y0BmLz+HH
	WtIGcZNYF0pW6TZLVD0nVj3CWnqezUF46/eqHXobJCkTsje9nVUX/dPSJ0T2h2Psinjdcmt40vedi
	zal6zBp4BJzPxKILg1CrJv1Qdpfk+eCZW9pL+y5DVqAIPGAB9Fwn8osKBaY4IPCh72JF2+0JdS3td
	Iakp7WNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXaC-00000005YWu-1ewC;
	Mon, 07 Dec 2026 12:12:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXa9-00000005YW4-3rfw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:12:39 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQCZP1408827
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:12:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CsCxjcbnXCxtHFvg7nFksZQL
	/dhnVgILI+Mq4k+AVSg=; b=RJFYfiYmsSmDt9inH4js9uDvg5PC6+d46ZkZTce0
	u/zgU34IFUxR4DxsGETrdFD09IaV4euN96BrnOugoHhRi4TcI5zzqj5CmhZYqY6t
	WtNkM3/hIUUYPAI/XSeP/CxrOapMeXC5lwdeZ666m+ikmsaJXa8po9tCFIiXUyAI
	cnSB7wmrm3NOtShClFzvTq5AzPKNezd0oEmZ4G3udKKVxALDpg+moaIqNnyBm6r/
	JN8DfYy5ahX4tktZ0/umnslPIBlmzKKK7t3svwT2SeOel3DH5bYYYOBGF1uXQFa4
	FcSzhUSosDUOG6pggVKCbsS5GsQnHq9rNMtN9ApnbbJAiQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvydqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:12:36 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6dc2so2692636137.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645556; x=1797250356; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=Pc6ThiUDIFIX1UVqhXWg/lzEN3P3zSXQzUfOP/qIgw3B2fhpTTkzKNxhZooekXdxRW
         PDr9zHPIifWQ6B8iM/bn7zJwM+us7BMg1sLKoW30IIOWb4svvV1vRN7/uFHy513+x2Gj
         yMMOHS+fAn4sYymHXYKN9gBHdap2y9JsPJwLaDK9m4kTBii+EzpmAbRnCUVq/rEJ3ywL
         KEPhVEQeb4uMBUFe9o2EdPPh09duWyPILNz2kBcX7FCfzzySDq61L2Or50OTpxwUtqSF
         Hy1Z+H5vuVUS0mRsuxRqWMUIFW8IgtsIq02ITwxn3psXC3+zf9R7sVptecSoo26cKLGK
         ErNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645556; x=1797250356;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsCxjcbnXCxtHFvg7nFksZQL/dhnVgILI+Mq4k+AVSg=;
        b=cYddT+2IDpkKUZ/MhqTmABGKQIo2LA1wD3WT6gKeuAUbkkAhkADQGh0vYWEiPckhim
         nVOOrXgyTYISkCdvruCu/qxfjecoHI/tGihSC29BQihXV/+8dEPoz0X+xTEh1C6ZNX/p
         /OyL4mCt/i66c7PXg0fmPKKPeAOrjt5KuBDWAN7T/ddyLHdtc7vhgfIPQxnTSyeMm9QS
         3cpjTY7A5KrAjYVlpuAOy593MNGcFkUFO+sLUaCCXO5OuU3bYqHbw0BFbMkagpu0EuUQ
         GPzDg+GfeRXyl6egxYAy4HUlOjANzauL1GGGTAr+3pFqmwKysneiqGSnlJbSx72ou6VC
         Qseg==
X-Forwarded-Encrypted: i=1; AL+hErGKJ7hdSZMTINPQW+KpTzWLgtj8TcDWVbv/qy+mAmUmyQIXfd06DdyVHFr7zY5bd7GBXPZQ1WsLer/m7bfoGHC5@lists.infradead.org
X-Gm-Message-State: AB4q+uG0LMkVH7iRK0Ety8T0NvMgTkObyS3Kh8oSCFk8dDhDnJ7cMYNr
	fl2I9vtEV4GLd9c8JI4og5b5aMVtxi2SLGDwMXmuJgUO0VEq9Peziv71MMjwYKQHRRixtjjZsLf
	yFtTNFVu/xUttmwUZA5hP048JgMS804Qj4HfwL2XnPj2yGJDNuqlR6OANO7IHHrqBwYwL8uMNrf
	y4hg==
X-Gm-Gg: AZFdTZfJIodcICFfvK/0Ba1d9ghuM+kmNP/06E1OyBJ42D1YFalb+YEy9tXCdQY3dqL
	Ctxn2/Dl9KiLZWwBfW64HMUonp80YnhThhi13LWMzVZlJvKcd2KhFV9/r+7zNzEUUL3TEJ9gWI4
	MFca7TNATx9xlW8J1QVNnsfqnGQKHfDnfMEVIP8YhXPFWyPDiwgJUIhBQ7ieG7Ng3qRstRkiwbp
	AN026klRYNIwp1e9fk1neO9VWQ8IbGKHLVDPtBeu+B+AldSXta9MH51aS665URm7Fpt34PlV7Tm
	WKQm2QgEdHH7Op+kjn04SSHXqXmow3bdfzDKgOCz6C4VW014EzR/0fovt0lXpgat3suXxVoQVGW
	m34b2WHjWhQjG1poeiT2uEnAh/JN8QfbR3WD9HBtf0rmz0mvm0XjNjZCH9DkrkQ==
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446751137.21.1796645555765;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7daec7c31femr8446717137.21.1796645555253;
        Mon, 07 Dec 2026 04:12:35 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm2055728f8f.58.2026.12.07.04.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:34 -0800 (PST)
Date: Mon, 7 Dec 2026 13:12:33 +0100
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
Subject: Re: [PATCH net] net: stmmac: reject XDP TX frames exceeding
 descriptor limits
Message-ID: <axaisUn7y2KWnUxn@lore-desk>
References: <20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com>
 <179664531075.3307.18436633638051675762@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pC78hkWSKbE4fbMO"
Content-Disposition: inline
In-Reply-To: <179664531075.3307.18436633638051675762@kernel.org>
X-Proofpoint-GUID: nqqIoi0UrEd-xjTlrvF406UxFDQ74AZy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX7FF3/nGWpOXL
 PxSINvSUxBBv2AXTbLfPF7AnyXI5cKj6GMWyGHRzJ30+CquN+Co5J/RKFcSkUkMI8u9ue6d8pPD
 3vmNqa02lalkiEBlDwwSgckrZvmQgJ9Psswo+a30DF7+GL5/T4DHjn3ihvM8o24sdAxMxIY4BDa
 ffepq185ZZKw7/djmQA9jLNwl/WMZMQcXhJAtJxlqKca1eUAdGBCLA2objuBsE3q+1wSM/JkFkY
 Hbhvm4sj5pVBXghk5s9DQxV1dp1A3cd05PR3teOw9ZMzn7XUm5NPyadxpZGu+h6iGexPvV5uA3k
 2neXUJ5GmGIN4gmRDu8YieAH4+JrixTPsJ4Ag36rUJujuJ84TWlSIr+rwk8wVNfn1Noe0ZJAKRx
 Z8bHfj07yNa7kxKmPF8V4jqmYrOSIHL44+KbFMDUqcqz/hWdPzrfBg+QkYG4iomXPsGLy/1UxYA
 634seYhwvEyasZ83/Rg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16a2b4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=tNWLXHXCNqi6Uo4PuuQA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: nqqIoi0UrEd-xjTlrvF406UxFDQ74AZy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX6tP22Ew1ECsx
 f0jtUgT7EwVwiCIejC/IrUH2eEtV9y6LNt/2M78bum8Brd9FR3aOJOfGwIG39/S8r2DPWUIMx6a
 7bN7odzfo3DYLZN01PBVM/3acLW2A+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041238_080351_CBE1ED54 
X-CRM114-Status: GOOD (  25.85  )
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

--pC78hkWSKbE4fbMO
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

I discovered this issue during code development.

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical issue, I have never triggered it.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch on a Qualcomm rb3-gen2 board.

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

--pC78hkWSKbE4fbMO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaisQAKCRA6cBh0uS2t
rGcSAQDvQeE+4twqj5CKIGgDnr4oyldbEZlt9ba4ntJMHzv3DAEApqxPEAaoZ+eg
lIXriSOtvHXoVeC6B2EcDpPC2AYz9Ak=
=5dSb
-----END PGP SIGNATURE-----

--pC78hkWSKbE4fbMO--

