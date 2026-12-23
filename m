Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E73F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oBciJaeh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G41sezOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1XYazQ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=; b=oBciJaehtu4qRHVhzAiStkITzh
	uIjD/Bk/fCyxFz8QDova8sm9HRV2/9ndDNUqO2RhW+x0rT8IHzzkYcOpBV9eDOVG/oToLdVCHcInh
	z5FKqyy06gLSaT8Koyw27o74XmHNQyI+HcAlhwl3bFBDfHUKSBbTLb81o2iz3ggvEBCg1oUKkXKbO
	q6gw3LnhT9d0O/E9DLDmb5+UPlKClPo/+qjOstzvy3Mh0YRReHa48Z2uk7qTFtbuN/bGwxFwthd36
	iLsmYgUhsoZNaRYHvHaY88mNmD8AZAg/AFanVkmqFHZFcYUvuWF7h8x19ulB95q5+8F0kxDku7/Z0
	IJK8QEGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOcu-0000000DkLX-12HU;
	Wed, 23 Dec 2026 15:51:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOcs-0000000DkLD-0dn3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:51:39 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpWQc2941486
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:51:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DQcnV5RLwOzMt2AG4FZt0/8A
	6EJdQ4yJ/UIcrRX0KcE=; b=G41sezOEdCFXSTxZSSIKRhngyl00rr1Q2kV0kNkw
	qWsNyvf2QjQHICIdK4xStMsag6LewpnsT5r6NY3FG5Srzda9Jf6Wd5gge9n9qP6h
	q7Y78SAjxBVYD5CAZZGEYjfiDDqw4B766sNJdWJepJd4n6EI7msSdLDlL06npfVs
	y9+SXky8Zol/5HyDkDCQ8K/La96vEU15FWeVkz367vMWzm3sm3fvhTG+WnV5E5pp
	vLnLXpdfmOpG3x7Ewygq6AP1sO8230zVBUDdwUul7InjPzUhh1qMnr5SYAiad4EK
	Eas+kzlh8g/GCIdFqgwR90gACzuhl75Vd8iNkn/4Emlbmg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgbk8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:51:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso471129385a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798041096; x=1798645896; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=;
        b=U1XYazQ7dO1eLpqXjgOIgk+q2jCTgJz9oFw5/yNd6HVputpt+Hpy45aX5fcNTR0wij
         REjRrSiYX1RnqQsTKLE2kyipA2NRYWoVS8OrFLFV4tdCyg+nZ8fiOZWI1HEv0Zl1LOgJ
         mzWku6Khlia4lEfvJEI/BrZx6sJrkEVAtArkslfoit7nKSe5ISKF/82AUBZ/eO3DE9iw
         xIycLT+KZ/OHGT6EnRZZrASV9lgJPZbmjXaBWxDgT/1mG3LoAiUc6vt2F+T1UeOwzI84
         hFKirqi1ah6BiKqNiHIZOJbRldkOAt6sVtRn2joD/1HITEaangni2owyLcKxgcBk6oK+
         Yv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041096; x=1798645896;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQcnV5RLwOzMt2AG4FZt0/8A6EJdQ4yJ/UIcrRX0KcE=;
        b=ACp1UyJrZXUgv9Z+7Gz99RMCmdXIRSMW43Z/oRSDLdEBag0kUhrF3ugabGIpwYquEa
         9wZzqyq1vKK6QzbbHk+TrxEt9efOFTN4JVPy6jvmGY/tV5ofVY4dOsQoX2ocMwdk3wwQ
         wOikkO2kRrd5+v5L82giWOqOu+XBAJNmdUe0d/XMDCd/LDlv6IsH5LiBSmFRIYT1I7+Z
         lZoYpcxZ7xbtmBXJBqX8bIXSVgVPrfJz7IzPqlnFhS3cZcymz0sfwt5DdlJ1osp1pAMC
         7zJZD6S8pqia/Vdj64G4aI8V/aru0/WaUHhYYlt1RmDTtyPK17RlPC90TgaY+gsKDG1U
         +tEw==
X-Forwarded-Encrypted: i=1; AL+hErFB2INt0Hzc0/DW5DKnuDiZoJDHsQhO05kd62rooyKlvIUy9FNIrv9/wZXLo/UoMdQZvIXp1GG+JYDIsmQ0CG4v@lists.infradead.org
X-Gm-Message-State: AB4q+uFBMiZjRriBuW6+M05BYXmtldWssJWxgS1K32tWXS/1W5g7SVp8
	bgug6eLzJc2/IjVDcvK6TyoOEYama7FrZII+k0+XFcIS2/ugYrdxccYh36lKCgOUVzXuiec8BDl
	OIL8B2XUuG5w2hDqGTNHEM4g8NNWKydMpri4midElDusxTQsR1ZirWNNHrcChMghNI75GNOhqsN
	Noog==
X-Gm-Gg: AZFdTZfy87tzAIutNWla6nvO5OMYz9Ej35RVtlBNMpaNvSD0b0v6LSAGx+Z72hELpG5
	HqBglbtGcGHrUUn1TKaTmmo55TZRGQE+IQRffZEMMs+imQbUn5dggkVIiF5pjJq9mDizlYhdYqu
	W4s+VUNiFsV4GXXli0QyVzjPu+H+Fmx3HLNOXq0hdBybfHjnQQ0e7HHkbHqEzBDTYS9SyvlBW6s
	xC4dLWsdJi0tWwqbFioH1SWhaWXiKzsXLkeHSRfez8u6hqOkTtoyKAQ85VLP0wkjE5wr+NivAty
	EZEjkiNCIHXZ6UGoQYgm43u4QjGUv3dCMr5Akpqm+Gl3A8JbBz3su7k4IxrvNS/cAzxhPH2ANnP
	7PgXTfoXQNoQNGayZoDQlXoBpefHXQvt2NF6UnJ8iT5q/ulzFgFH2nQERgnD8cwx5dvU0zRWEx7
	M=
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id af79cd13be357-9562c003ffcmr1037762685a.77.1798041096370;
        Wed, 23 Dec 2026 07:51:36 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:94c:978e:6776 with SMTP id af79cd13be357-9562c003ffcmr1037755885a.77.1798041095730;
        Wed, 23 Dec 2026 07:51:35 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm255024925e9.5.2026.12.23.07.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:51:34 -0800 (PST)
Date: Wed, 23 Dec 2026 16:51:34 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Peilin He <he.peilin@zte.com.cn>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: restore xmac RX checksum depth limit
 for DWXLGMAC
Message-ID: <ayvuBsN6YQJSIVke@lore-desk>
References: <20261223-stmmac-fix-vlan-coe-dwxlgmac-v1-1-f02b13b92346@oss.qualcomm.com>
 <179803234069.3287.10655544732108432756@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="a9RQAcrNlZV2dNuf"
Content-Disposition: inline
In-Reply-To: <179803234069.3287.10655544732108432756@kernel.org>
X-Proofpoint-ORIG-GUID: e5tDv2yHD4m-KR2FKYJgbAwCrdtSbXB5
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bee09 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=jeKYxtEjmYGD5WCmXysA:9 a=CjuIK1q_8ugA:10 a=HN9EFXHyHOq-MI2gXscA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: e5tDv2yHD4m-KR2FKYJgbAwCrdtSbXB5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX7tQ4Fnoda87B
 QgOD1Ms4B4keDa++oYtrutOpK10GeovPejZ8Wy+8wv7/ylZ8Jv1GGqy/eTztf/ngS2es3HFVsKt
 jQVhqpAvdvaVcDTvWgFe2AtN/exaNuw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MSBTYWx0ZWRfX6tP5DJhvcqff
 uahHVPflhj2XR2bO+SamJoq7sZeUmc2IZb5e1L3nhyPlVlyNOIGIulxR4B/FJUM7H3MnOKyd2j1
 8xMIj/jCTbmHDeCu4WXHDYJ7EWTMa6P1+SHjO7BsDp30e9bBXqPEoSt0YT99NuE3ly2yeBI32DR
 tyeDUAbBWUUbV4eyTDytp1vsB5eQq4+v2eqVrfaxb6e/PZ6cZKxYb5B88pUn1MCKWsvUgLSmRmP
 BNXtb59EOgC8ERJX6Aa9PKmdfR2UJwguMzhzhm//qId+9iZuvcEkDaqUZgZmnICJmwuyH0yJ1fl
 NWaHUmM5kX87hBmIR41G40391v9JM58v/JX1aA6c5FkywB5hwpe72L8rkQiJaCaFxVdo9QdD1Fl
 meuwKdurBtN8zw7pCn5O5I4hKoINVe6jm67rZXI197q/nPCBOFmS9yuVvu13aesbkmh2kjeYOLv
 y9O4AMe4nQvv4shc/zA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_075138_308934_6100E3FF 
X-CRM114-Status: GOOD (  26.43  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--a9RQAcrNlZV2dNuf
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

The issue has been reported by sashiko in
https://lore.kernel.org/netdev/179772814015.3147.13873630655765076704@kerne=
l.org/

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a theoretical problem, I have not been able to reproduce it since I=
 do
not have the specific hw.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the patch on a Qualcomm rb3-gen2 board.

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

--a9RQAcrNlZV2dNuf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvuBgAKCRA6cBh0uS2t
rKTSAQDxurbvnz+jrdhXkQM19HtJDq2ZOxyXqE5mzYFK6khDnwD9FQFJLvOqWPxg
X6Ok59TPL0XmKztl82EBg7qU2wZaWQk=
=aPAa
-----END PGP SIGNATURE-----

--a9RQAcrNlZV2dNuf--

