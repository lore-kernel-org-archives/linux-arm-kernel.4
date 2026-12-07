Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785B3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WV8Is3LJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj0QDuuO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jjn+r9qS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=; b=WV8Is3LJeeRwwJ/nILG6TjQBzh
	MjIRU7ilOKJzVHmfo7V2CIxXvpaNE0sBm6V/ltc/6UTN/xCWMJwQ8hYbP6MEOV1VnOnKU9kZTlL0m
	eZxpnVhtxjpzKEU3+fULKIy4Uusvno0pvzhPxkExhTef6yIaoQ7C8WZFXPqV8ywFrf49n1Q26lacf
	A5LnG6ZrOCcOcVc8/JwVSmsy6h1a+7B5V6CMAv90pvOL9vNVX1a64XXKldrqi2OZyvroCevVUd0ZR
	yxu5yToI4jpKP73DMUMnH6uNwixn4q34gEM/jh238X495ebxPyetpb6rhQ3Mpqxx2LM3d9c3UGkYB
	MCPy+myQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVs7-00000005ETd-1nKf;
	Mon, 07 Dec 2026 10:23:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVs5-00000005ESz-0cnM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:23:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvkA2321816
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 10:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UM0/S4YQkN4FcxX7G6tuTFlC
	5zHTfD4429tPY5Djmlo=; b=jj0QDuuOEnqksI03+zp9ThMq+z1dqSMQOqY7Vx6m
	eOhFeto0lNbEoYFT6TKl1dbGve6QJhBdjDJxUTEBKr/q7/mDrZRFFyQzhef4Oj/3
	a0EkWxwWOfrSkX0hpHOT/QsTQftRZzkcy8rTkTksiAhMtoFPATIFtB1H66ATpESO
	FjJo0qeOkP9zFTzh5ZMqL/GdDwlx+wzVIgd2ReRElYCsQchjFfcmehefBfYppnAf
	oqTiAsp5iX0GpxPIcbVtm4gifgZ/kpyjahekCh3ZWe/JEk5z7CDtHAWzyhUGDbBZ
	baFZBusduqHWviaSa1rBEDS2Z3oJ0Kl9w55JYcFFsBwX/g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6ygw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:23:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639e1so511138985a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 02:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638980; x=1797243780; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=Jjn+r9qSztVbhbvuu1iWploAmL3XHm/TYn2Iz8SocIH6tBdgti9bGKuQyStCrQT9rl
         OzC2vDzl5DsGd+fsqQ7qTaqrmCWsL1Mc1VoYXyTRcHkDOPWD1Zkh6atPmddNjqk2AYzZ
         GxberK2Yrht6FjDykXxtmS9bAKIq510Jc8KxIG9i/YwadU5DSOrSmOigov2xAw7QUGlP
         XI7Z0mXDmuSleMDaFA6JNAzsfhM6FZ3BXdL0uzff26XyF8TvvdZbJpYeYGTatETqpbgb
         T5J5knVD0s0VjxdvvCE5rNuYdj2Y9a+yi6v9wtmP4i3JAgaVRbltsYOV7gwRZq7VbeWF
         fmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638980; x=1797243780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM0/S4YQkN4FcxX7G6tuTFlC5zHTfD4429tPY5Djmlo=;
        b=IiWTwOtgffUGXCRO1FNy4RM4Wgmok4Gkf57RLyDWZIQOGqwnKKWxS0R9cURpgRRsyJ
         Vb47K+SNX8W6V/RxR66QqSkt20jSerAhlZRYYrBvTN7r/ipZygRy5nERmBf6jSVlMYSo
         NpAQZboAABod1TCJkNQbZozyoYJeJ/H8BUJh3uT+mMDE32FSU0LsiY8gEVhw/nWWb50K
         goTox0q+C4E/qJySwbeD4ENDzQhjGkZbfy0BG86UEwZcjqgN3ts3KC+mSDbqOuypK18G
         D0jp5Iolxu7u0hkucUZkT8qUVSPn4jTO9z43Cl6b5IEFf3LS2Vpqs9/y2CIBtoCKchaf
         ukdg==
X-Forwarded-Encrypted: i=1; AL+hErFz8ocrM0ATMcL9+TdL7WYLteRKWJTJDiWrljgHttRrSpJZJxRqki3jPpXsoNj/ZjF2sPDdQSTt6DNUCoxdAtSu@lists.infradead.org
X-Gm-Message-State: APuU4Z+IPDSBftW/kwEDa3caPtack7L9N76xtkOuTwMddmEnE3bm/CI1
	mq7S7EMfSDSF20JZsi2fyblVWAlGZGq8Efd84vZHOIX6iuLy7s+k6rk6W7cKEHBBmZsiku8frVx
	X9Zx50UY8Knn9CU4oWq+ZgUSl2B0572cY7rQ1x9n5f7sRw8GltrwsfHpn7O5CzROPOHn+KJOtb8
	91+w==
X-Gm-Gg: AZFdTZeL+3Wax/Wbup2rzFPWF7lUWubb/sOBYiUUOE4WSGSETd+1IXeBWjPHo+sVGVI
	8l079gHhntYuDC0up6n8ltfK2fS47Mo1Af+UWAdQXt1m1l9bSUwju5T1LIo7mwJuJOxV0AkC9jF
	lC5tWR1ifQetHihPfMnXFiVT1qbTWT4yblbPakTVq+hgadofnTyHshXgHWBP0g5GPcaQ4UyBJ4h
	WJaK78EvZgXBS1gzi3GvL8B/GAmWVM6j49Pz6/ZYgl6gabj+naIdVEd0bUswVD5euPiiYvgcsbi
	mm1CzADq9GexVC2Bowxefyx7kXLI0BudjGU/ThTgEJ8s01bzgaeOg3WPV/1r9cqvN0A4r/02mXH
	BvTU58TQs1ud0jsWsgQhUoNCYEEWBfF7woKfZTL5yktawig9Sa7cghH4pMmDomw==
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213336685a.70.1796638979558;
        Mon, 07 Dec 2026 02:22:59 -0800 (PST)
X-Received: by 2002:a05:620a:439f:b0:949:735c:90c4 with SMTP id af79cd13be357-94a82f1e4a4mr1213335485a.70.1796638978980;
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm387388695e9.8.2026.12.07.02.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:22:58 -0800 (PST)
Date: Mon, 7 Dec 2026 11:22:57 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next 0/2] net: stmmac: preliminary RXC gating fixes
Message-ID: <axaJAfjiqRJKK8hC@lore-desk>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
 <179663810544.3307.1480841670894854221@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Ol4PZE1O+56Z0l1u"
Content-Disposition: inline
In-Reply-To: <179663810544.3307.1480841670894854221@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX488yUbb8VD8x
 LCyAD0HdpiRRc4MvfI171fcuixbN3K4ZP6G5ghlX6077ow1yK1REd5H7HjyqhvtSF3u+HONqSw6
 DuWa7UA+pkCFLj7l8DCoRSGeP3GOThb4UtMYw+WO5nTWpMfmouhWvxUG+QlEQthTxykgQ6KtJlM
 vh8jYPYUbTmVUnJFsE4gBKRbbGdMuPz9dpQ3F4LeoOZsc8HcO3Q8vpLhGfhDsHUJLLJxPNoFpjm
 dHG1y2lVNe88xl4WaZotx64wL64K7s5C2upl9k6jPTOurUJj2LuVkWwNwpQpmAu5RM+ChBfzR2n
 I+UNUr5agYTbtsLTqpV6ENs/3PZVm6MuGWciX8Vwj/AMxzawIVQAiyybs4yEMAVkeBW6Hvqs5a4
 OiyLGMhh5m6DVOrWVHtzMwTJNJTtrcFPDP59D0MvgKe4XvPCTBMGCPNO8AssjqN9Xai6RjuolH0
 r7GQZQqfJcjuyMamRQg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168904 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=qrUbf62uGwr0a3GrUssA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6CrU5lst20lY
 eOPonN7vUEXJ8KaUsy4i+rO/OuaguiMRkXm0D8whTzH/6L3STXsbR0G5Ay9eeLBYU31AXsIVece
 xi0Yc3K/qa2xohNq6Q9aGjIkof4XFDA=
X-Proofpoint-ORIG-GUID: GLyDajVc3pnDiisTP6TXxJBKmccLlcfO
X-Proofpoint-GUID: GLyDajVc3pnDiisTP6TXxJBKmccLlcfO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_022301_258989_DC69BA33 
X-CRM114-Status: GOOD (  25.49  )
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

--Ol4PZE1O+56Z0l1u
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

I tested this series on a Qualcomm rb3-gen2 board.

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

--Ol4PZE1O+56Z0l1u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxaJAQAKCRA6cBh0uS2t
rMukAP9dUNGb1h2aG1wxyfZm8LvKqVdNtalwjKCt1KmL9gDlQgEA7plDzpAzBEO8
LO67U97mNFaDsUlcYM82PsrZkWHK0gk=
=1sWG
-----END PGP SIGNATURE-----

--Ol4PZE1O+56Z0l1u--

