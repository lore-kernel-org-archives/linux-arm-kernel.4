Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92379606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1by7KCOs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DisUaWqO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZOKQKDQb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=; b=1by7KCOsvMUiRmFF/LLEdkHZjK
	6lApchuUrz5dg30EW6XgktKhvi1p7rCwFiamO1NSvthGjwhXVeTOYokAmquqOai+oyY0zv09g5kQC
	z9afxaNOPJ/yeKDTFefO5iTYYcvtlydH7OP8HbsCRej/Q5ND5BD6zx0fUDm6eiAk5dRiOwOj+rgl9
	65vJOlDv7GWKACMThFCMzGmOwpDUHJEvkJSGOXchFHmKQTE8TpgTezXm5GtiASVqQN4F/LCnba73r
	DzQeTHJmsoauLTGSokHP52Wgl8nDWLwWs1JUPmMblp4dkEyetR9DSBysm7i+CE64OoJZ1GmcBOqH6
	qm8I7EHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQS-0000000EnXv-14Z3;
	Thu, 10 Dec 2026 11:35:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcQO-0000000EnVu-41t6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:35:02 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9j21b3562438
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z8jgahLRwg3gT2VXv4DcAw3e
	LLJPLWOGlGGdvSVU2jk=; b=DisUaWqOdBxE3UXUA2kIEsq7vUE7/2fyScjcqWC3
	de9MWkN+bNVc4l0v7IhcHAY8GM3PfJjtkUHFNhus6ukD1GvAQ7CwcDnEH2Z5xMqY
	NPL64gFzPd9n3S2KsmaWfO9wN8BD1rTq0xjODF6ACwGERIV3GHtCdQnTIbS7oMpi
	E9QzjDEIUWHBwYLmFz+fCo8MzNGxZTuf9c6SMR37Nw5CYiKO7Q625YhLsaGC9J77
	UFPhh78Y+C/vQS2E+HX1PtafjF/9rST+9PqmVxhdL9+bOqWZTRj6yo5BHPikKnsP
	rLR/gijvfmt0MobmKrIU9O1fDv9PDfxb5GCDIMVGEv7slA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu4sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:35:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so40247541cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902499; x=1797507299; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=;
        b=ZOKQKDQbcLPTAXKYBJDlUWsAdUzOxKsMFM+2ZSOSRnVw2w0rbwkRJh+VJKBAFNeE0w
         1SC/TVwGMjd0PVgnqXUzNZqr5M6fhGUbbRqx2JAy6fxaWiIzxulDz+yYNuowXoe3qRgd
         kKK3r4YwQbg0aCdvs95+G7ILqdPnxl32OIVfye1WqamHFQPe2mg1dyHZ2fFxKg6etEEB
         M0Czgy97LoIwJtFiqLMVHRGvUmCIpDAdpwEGFQtEOuvM9lMyg+gdSVJOctUAyxdKkwEO
         Jjyvad0EPu080hOhpLyPLBJ0B+OaUB2AIT4osDJS2C0Ucn7n2y4Rr50DzP6RMgkcZBjz
         XMOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902499; x=1797507299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=;
        b=etvsWf2o03xyP/0S9mcQ9P6K6OzQEDwUGVeGy9X+l5gkB3t4SJfUA4U1HWvSciGBSP
         FRr/mzfDEyKiCI5Qzjy4LgMTvxmtNvzQSf6a7GKx3Ayvqt8M2GNypXnfefHM/gsgBKHY
         v/C1hffQ5Qr80Q5B//A10+ZXSJgHak07fN4znF87no/HCxX6ZSYZs3W4P3XxVOtbWr1L
         7/fkHrjOIMLI4xy2PVnaAkNLxZHEYd3APM81cNLn1ZG6Usn+yzGnu9k/CMV88lDJeA0R
         y24bGLj6PjvJ3+u66lffrhzgq/6MEOMcyazDcGeTeEAVhfomALnSIVh+SSIYfLE0ebQP
         w83g==
X-Forwarded-Encrypted: i=1; AL+hErGDXC4XBGhW6XVrvkIS8oBs/wJSzxPoDBIubb1vgDyL97S2KNjrV5JFVr7EiJDoB1XBCako8hq+PI7kOJQvSKa9@lists.infradead.org
X-Gm-Message-State: APuU4Z/IZTRAYmyTxF/Bb35aSQZsSgztukISs6fqN/aq7PUZRt7jDf6b
	quxiD6MBEd73aCWCWjwbCNuiXd2ZuyZPk7ZVzyWrBNOy36ZAXTXNYyRY2td5Ha1uGb8oG8xOWOa
	lTRAmsmJkQod7n8pYTdGYR7iYbcc4Kk2JTkz4y6H1Ji0fXup8+4xXWlK5yYynVoeruqWZNW1fvI
	DtnQ==
X-Gm-Gg: AZFdTZfUO9BojgDxbx+V+o2qd+JbNo4OZuHgm9rvMOlbszTYvHi2WFhSbdOXHmL81Yr
	tu9/5VzHe3s7RdW+21XqR8krqpU33MiIqZpks6boB6so7GQRDJfco6sw2TpNDkqEQi5VHbPh2sW
	oGP1MLepuAbWihLYYHYXRXpI1AC7ObMpfsrHrkCLG07chImMsKIPuAkpxNuuFrCKI+BlPjr/PVp
	ifaSVlDvHBU0r1KA/QkRDdJlFXLhe6QTyHLoLoamPw7uqocso4Xy9ep/mrTqJ03gVGsOgb3oD40
	kLWSXJO4a6Ou/M14mDsQIjQ6eGqbiw8ymdu9KEFV/wCz+ro8fgmrrdjCcEd21w1W2bXo6nQjLDM
	+DHo8sUWcaRSQ900CtBbdAy/bT/NztTS6vENjvneIJjhU/tD5SD+saG6r1iDTNqs=
X-Received: by 2002:a05:622a:4184:b0:55c:cdb4:9e73 with SMTP id d75a77b69052e-55e7da4fafdmr80353521cf.48.1796902499280;
        Thu, 10 Dec 2026 03:34:59 -0800 (PST)
X-Received: by 2002:a05:622a:4184:b0:55c:cdb4:9e73 with SMTP id d75a77b69052e-55e7da4fafdmr80353181cf.48.1796902498753;
        Thu, 10 Dec 2026 03:34:58 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm49755145e9.5.2026.12.10.03.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:57 -0800 (PST)
Date: Thu, 10 Dec 2026 12:34:56 +0100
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
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Message-ID: <axqOYKnc1stMAxsK@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <179690119259.3307.4563272471165147975@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y/3mPTU+WShZJsYa"
Content-Disposition: inline
In-Reply-To: <179690119259.3307.4563272471165147975@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX1YQscb8NY2wg
 vSplnCB/606ukJuc4/wXK+CS0YZiOqc8Cbf8TmO+38QZ7tFIb2gIoI9PJ3/V5GYKh/MKyf84bKe
 +MrueiZ69tq6XlqGKl5yxo1GocQFJH4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX40teeCawo13V
 oToZ28/eA0t95EmKyiIMGKMrvFDt2dgaR7dk+FF/e7ZrS8iFbJZLub7nc2LhF06PYyGdBPz0yj3
 QnO7lAa2nwqkjqOLjXnLNJZJHpGqBoVFUESD9RxQuNA6rzDK/8AmZuYQD6K5vUCPgNi+S5J61VO
 Wr4dnZ7otfNKjEmMBzkXngv4rsZkM6KOLbrpaNVy7J0pldvAY3oizsIU92/HNLHGCBcaVDBYMJ7
 jbHeiktWjmrf48LgYLVcaMVY3pV2SNVqAveMvEkEx8Am2Asv9/8eb7gOYx+kfeZzsZbHT3n37Q2
 Ca52Loj1JLPUmzyd77op8PW3PTTTeCoz3BeDfGXjjb5oUwIfvT9TNOqMu4WiSwAZ3u823UBu3Vy
 djozI9o+9jSnzSSJcvjuV1W5kbvxIFTQCBWSkPn/I9MS2uI3uNF2vJ88JCG7tec/oMQyJDj4aFi
 MDiT1ep3fkEQw05X8Zw==
X-Proofpoint-ORIG-GUID: FCkT4Crc17F2RY9Xkp2YrFBGLCs4d24i
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a8e64 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=ognklHNDKj2QzBCLbbYA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: FCkT4Crc17F2RY9Xkp2YrFBGLCs4d24i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033501_041905_230941CF 
X-CRM114-Status: GOOD (  25.43  )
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

--y/3mPTU+WShZJsYa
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

These issues have been reported by sashiko.

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

hey are real issues reported by sashiko.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested it on a Qualcomm rb3-gen2 board.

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

--y/3mPTU+WShZJsYa
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqOYAAKCRA6cBh0uS2t
rMWsAQCXXTVHES2L0pKzDDEyRonZZ5E35Ldz98ntZSDshxbriwEAy9YFNRFxxHTa
fm4MTMlkIsZ3A21G0zBR7t/KU5RyvAs=
=tGC8
-----END PGP SIGNATURE-----

--y/3mPTU+WShZJsYa--

