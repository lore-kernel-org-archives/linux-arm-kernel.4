Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A40606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rs4VtpV6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gdXeEw0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=df5LPyRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=; b=Rs4VtpV6c6Uiu1ZzCOkb8/TpVe
	GzoQJQChJFMooWtU4lOT8lowFcX+ZBDCuB9VOxBBm72iAl2QEHNo1nIBDepKJkW+jtN5ieofFQ5Nh
	hlt7hEhUbfacrXNvbsq482DBvI3A0N5PwdOGv+LuF4YCHiwWgqfgpDG7Pj7XsSmqGaQxkThyDUFjM
	jAZrYDjRB0ky1NBKmLQ3+FKbtG/MDzon7wq4Jf+it8MtQ7A0NS4itTpJsMa6AReFGrGFZtAXRq3xH
	ruNSAJN/zjHfVOPDYvFInn+wj+49io99oldJY+xzgTBtd/yP9Ejyid9+CXD9y7bxxVnFz13CoZp6G
	xEjAtqRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwcX-0000000092L-1NAH;
	Fri, 11 Dec 2026 09:08:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwcU-0000000091b-1ahD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:08:51 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5Y51483852
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mGPF9w5aoyFQNt69RjI/cyO5
	NbbeOO8nL6xqlJit0c0=; b=gdXeEw0/+DhclyZ6mxVELpAqWyUSPT/Um2FsL/Tr
	YQ+jcKd0T3D7/TT5zzW7GV5FJIleSlgGbqOs930Kpdi9q7P5XgTL6ByY0KiDY2w4
	NVvsgVRHUAyEotmsQzjuVp+AuaekPNXMdyzZSO+MlGcl4i5wvhd4DW1/M7E2rUfH
	u72pFGBHJJ3SGPnMLuzC98oRfnp2NWWispNupbiceo6YBf6zjdknYT+aUR6aD2n3
	dv1YrEROBG5R9nsaazcDUCtEVx+Fk/P3zX6+3caA5JpXGBLa0HJdVvbJuEnGXcMH
	0kLai42PB67hFvfbqRBTF/b0VvWCClRP+hIQwLHtElmOsA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgjs0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:08:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d32f54d21so11047441cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 01:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980129; x=1797584929; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=;
        b=df5LPyRB97rELFLIwEA31OkKOaHIHpaLDeRVLOK+sRVqObTElTqj9zELNBjDh8r+Ur
         U+P+hmGWYiACFRdNOruo/qnGxd6bvJvFRYUxDfuYlN11sictjym59/RmhHoYPnrULJXN
         6v8aymYT1M6YSd8d81TLLXNrcmWyoAlxMqzSfafr71TxUOgksg627/I3y4yLb4dIrWub
         WwkjemGNgNc9wcgyDZhFnqZUEkAOYlPccsasrVcLN/BfAzQsvHbD3FwMxWP1KS5LVqkr
         1b960fFMdBCg29j47v4p5FESuFm9ZESTwCuZVCif2ZIpQRB4X9Bl95fnOprQpe85Zm4v
         dpig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980129; x=1797584929;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=;
        b=dron0++sTtDG4Uz/57ucWXnYbGDUlA9XVRToby384evmoBFNAdKdTHDZESZE0vkRyn
         nSruB4g5rG1JpmHNrLoyUamIL3XY3aXbqQvU93d8GmKybYzwNNhI5XIeBiQbFJCE82WW
         LhbzQ5MCOdM5Y6vdd8/1rQJ5VYaG4hSt3TqIadUFTMYnaCw2bVqMeSniiVMg3MJqeet9
         RTqHwt7xiAAPo7GLq9RZQ/wiRPQ8gUBrIW6bRb172XY2J8pD9k9ktZzh/omH9iIwNLdg
         Wly1Xf8zlDKU322iOpuRJwFyheCYO0gsHtkkoGKLvSJ4QtAnEi1B3L/F633+7b34gq3q
         sWIw==
X-Forwarded-Encrypted: i=1; AL+hErHdPHlvJBWPGfOBOIa1f+0vzRIdTNu9BBa22k8eoljg/0qX1rWybsWBWcUwnPTAjExPN0om1Ntm51PY3oPZU7Ak@lists.infradead.org
X-Gm-Message-State: APuU4Z9Tde/Qjc/e6V6gU7Olu8bYO38oRy2ezQJtbKadGf+kw2JW8kS/
	SlKMFsFalGkJx36qmXdBSUGzDfwkqv+44j6W90gDaeuWPChAaSt2LYwTEwZ2+XomarflpnC+V7k
	qN0raZVi8D5tDzwxrhqngzl3MoGmVbMoofcirOveQotol7S9hpCyn0ssDhSNlQgu022fcLNRJCB
	YsCw==
X-Gm-Gg: AZFdTZczNNIcsrGrfh6rSW+89cNz9vHcdimo7w1en4w1iGC+21nSHFfpQVLZwup22i6
	qqTAGKBbzO7pIDj5O34LHKmtk7IIGFH7Dr621vzfdp9S4dkZRbe46m3BhPqd4y9R68OvEDHWJPR
	sP4cM3J1AgUcHV5xss9DWo9W30ynuPqMrt3/MpYVqfSOci/VD8KWfha52x5H/wh9MsvsC2yo04W
	IrJnPuY9RSn1zWX84nCJGFlmoZrlsKGDklJ5fFrBPOkC/0p56S9DdljIsJCo0cJpIveffBrmjMz
	D5L9u3prQyRrm3oICTwuVMUpSzVCAGGnmOSsI9/3dPe5OoqRNhcTYgr67AQ1BNTqYEb1RXcZ2y/
	hnsmNdItxvMwvYm1zcSOf9B6ve0zLda+PYHY1QFWA7Y4pJLw/ltiO6cKsOLYDMLU=
X-Received: by 2002:a05:622a:30a:b0:55d:36a7:81bb with SMTP id d75a77b69052e-55e990b90ffmr36109901cf.31.1796980128639;
        Fri, 11 Dec 2026 01:08:48 -0800 (PST)
X-Received: by 2002:a05:622a:30a:b0:55d:36a7:81bb with SMTP id d75a77b69052e-55e990b90ffmr36109611cf.31.1796980128079;
        Fri, 11 Dec 2026 01:08:48 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm28572745e9.1.2026.12.11.01.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:08:46 -0800 (PST)
Date: Fri, 11 Dec 2026 10:08:45 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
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
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        Peilin He <he.peilin@zte.com.cn>
Subject: Re: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC
 from being disabled in LPI
Message-ID: <axu9nb_3I71FUfy9@lore-desk>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
 <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
 <willemb.16ee6251f9e7@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="+P17ze7qVOOgN5MM"
Content-Disposition: inline
In-Reply-To: <willemb.16ee6251f9e7@google.com>
X-Proofpoint-GUID: nQNq1HA8RJuUunjR-HgX5fWxS-Pa0lpN
X-Proofpoint-ORIG-GUID: nQNq1HA8RJuUunjR-HgX5fWxS-Pa0lpN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX8syOX64xxJSP
 sGc4hLj8A1oQ2qRtpPtsogPs4IjpMfDONTV5VZLvmJtBZorv9ZCDHRmchABMHPhjMAcs5YJ4ImV
 V6D1C0/imb4+vLosBgLZg0DDpFFljSgJWIZY2Xd5yChy8bBn7feyhy7q+qzclUowqz25zC8tTTS
 bPZY8VGTJdz0r0nmV5RBhkOmgQau896AGYISWFZdS0fDZK/Bp8aDGMmSCpD2DGaqfQo0huIAhaE
 dSxK+gl7lF8M1DVG2gsaMRvPXb/oa5qJwNuVH/Ci1ZKFAxkdU9+6iPkjc4fLUT2aEbMWRtciC3a
 z18KobXu6ZM7xGGzBxIa7n8MweVF28w4mORLo+4wfJG3Bhar/KqSnJ+nhFzmc5VQ7IKyxWUGpPg
 XOBWTcqE0gBPQ8NelOr0RR1CP5LtkUtyiIzbHvyyE9NKJTVioET2fR8qyA3SYAbgp6hHGZx4/qp
 7LBJsGr0HL7Xemvm/aA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX1TZQLuY9mUiS
 aPFQiVUcvnwYczjMXzHBYgODIUGsrLg28v0Ejogk19Hkn36nuQT9kH3xjBbwaZRmPTAalcFcE/8
 NG7EzjZMCHpojcVPiVSDpw6yiUFfRHc=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bbda1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=P-IC7800AAAA:8
 a=1RTuLK3dAAAA:8 a=_6MXiVESmCiYnE42HbAA:9 a=CjuIK1q_8ugA:10
 a=SLhdPdqJjNbckLEiyuwA:9 a=uxP6HrT_eTzRwkO_Te1X:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_010850_544393_D24F19D7 
X-CRM114-Status: GOOD (  28.47  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--+P17ze7qVOOgN5MM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Lorenzo Bianconi wrote:
> > From: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >=20
> > RXC is critical to the RX path and some register banks in stmmac, so
> > it is blocked from being disabled in LPI when we know we're going
> > to need that clock.
> >=20
> > During selftests, we're in MAC loopback so the PHY may enter LPI and
> > stop its RXC. This will prevent the RX path from properly receiving
> > the looped-back packets, hence failing the selftests.
> >=20
> > As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
> > software VLAN stripping is removed, the phylink config attribute
> > 'eee_rx_clk_stop_enable' may no longer be unconditionally set to
> > false, hence allowing RXC to be disabled during LPI on platforms
> > that don't have any VLAN features. This is already the case for
> > CONFIG_VLAN_8021Q=3Dn builds.
> >=20
> > Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
> > Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Peilin He <he.peilin@zte.com.cn>
>=20
> This lacks your Signed-off-by.

ack, I will fix it in v15.

Regards,
Lorenzo

>=20
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/d=
rivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > index df696e2c1528..41a8493cf9dd 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > @@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
> >  		return;
> >  	}
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
> >  	for (i =3D 0; i < count; i++) {
> >  		ret =3D stmmac_selftests[i].fn(priv);
> >  		if (ret && (ret !=3D -EOPNOTSUPP))
> >  			etest->flags |=3D ETH_TEST_FL_FAILED;
> >  		buf[i] =3D ret;
> >  	}
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> >  	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
> >  }
> >=20
> > --=20
> > 2.56.1
> >=20
>=20
>=20

--+P17ze7qVOOgN5MM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu9nQAKCRA6cBh0uS2t
rD/8AP9T2axcPXmYLrE6C9WNxoaJ//rSCJgxVFIxfb1SLe69DQEAgF3sQAbuhT8R
2aPdVYGvJ/m5lEdWiGdb+8SPGeX81AU=
=4/49
-----END PGP SIGNATURE-----

--+P17ze7qVOOgN5MM--

