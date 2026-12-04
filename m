Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0CE606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0tZKEyIs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E7VoEBhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck+tPcjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=; b=0tZKEyIsOLGpVtSbv/+YqVkgBd
	GTN6B/mC9BfGi7Kz8aw+W5Qs+RWhDcWUzpQdceBT84P/mQNFGmiUWUi1B8HUEdzfeU8IQjQn6b+SQ
	hH+glu2LYvf7OjOGOZbeoBcTKrHkpoMMQ8bXmzJ2dYDTJdAhbaK743MAoHg6ojSI9gTY8RercIVCz
	4j9gpTmdNTxPFN2UI2WxpwOTwVIIyKG3BrFdh/9jNN6fC8MZwTFNw/0PFXHewafnoFE57fbmeEF9h
	FtLXzVVGkTa5M00T67ezRu2OkchJB+n+7cNg6xY/6zWZvt6+dhvinaySzrmM39PUNCIFAmwxqE4wg
	VZaMu4EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRI9-000000007m5-0uJr;
	Fri, 04 Dec 2026 11:17:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRI5-000000007lN-3WLe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:17:27 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GQrh1440663
	for <linux-arm-kernel@lists.infradead.org>; Fri, 4 Dec 2026 11:17:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=H6BqXhb/NLhfhmLsJ2ULMIzn
	7+WxfOTagEte2N64etU=; b=E7VoEBhpsh41o6ZthwfPniU5vJbKmCpYbb37a/4b
	NQDw8jwwq31vp+gdHTJOEC4jWJC2ZYy0SbEJPgEH+R9ivNI01tfbhw1TwtD4ivHP
	0oTpzPQOq4st909ZigyaZ0D2g4KCnwprblE2c6HDk8OsMKTU18uWytL6N5oHEoH+
	QkIdboqpOe/kKEshNq+u7vlWV+fv7YDh+8CrpAQbE35Z9c+rGm1aoSdPTNfv+B3H
	cLYg+x4rYMiz1hiFonxajdkMywnc9E6MdUIpdpLiV2xMlhTCbNbTomzIobOmmOAR
	EAc46A/R2qlPxe85HU/iZiYMmwRJnUeQpoowul7XcZs/Vw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh1t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:17:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e109028b4so555574241.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 03:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383044; x=1796987844; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=;
        b=Ck+tPcjHiWxxo/sOwBkO8u01RkGaMAHQ8h1/9SfItUgajbJ8rk70SVvmX++NgtgQ/F
         H/r936RjU2JVRU7OftVskxFsIHtICr+PKktaplRl6qrIrwKbvVlKkXrDz4lvJ/CdXxlA
         vLb1PNltWiucMoVQm+K2EJ2sqRsuM5zK4moik3FHwS+vxIsWTiLBpdadO3d37Deb5H/5
         +hcnE77bVYFIfAkjAcjLzDXREMYPf63Hnl7AXU+XTeNSvCnTpq74sV7GysiziljlOBuk
         USuQeX8ZLoMSV9wxrz0o9/uAu368+hiuTHYt+0bL0Y0iEIqOdaQc6FLSTI2YIgCcrWjb
         jz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383044; x=1796987844;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6BqXhb/NLhfhmLsJ2ULMIzn7+WxfOTagEte2N64etU=;
        b=dcVCHQ7WljzF6Mq9MTYmaOF6ypfPGz0V7SR5SbEbTwzE50qV/r0Q96mmZZVfK8jlZd
         19G7ADRZfpFMdDiW1t4PwrryPz8VaXSqp08GVlzerhT58UGYrjBD5/LeCuZgiahyDnv+
         +LdBERMf04AqNgXT/BbrbryXeGtu76NlfYLF0UuwQqZx228tgWQTTGiu2Ej1BFaBkyqt
         XRGwaymFlp6n1W+1hcHEZqKmx327sC4L2XB1NCS2wIg4obRx8gqwrbGq5+wyRW8i1W+U
         O3zjl6aA3scc87foXTK/7NQ2yyef9cNsnlXVp2ZnT5mAqWOL1fDiaTBYotlYbVxJVn/X
         cURA==
X-Forwarded-Encrypted: i=1; AL+hErHqjS1E+cDJyxtJ18iYy85xGydn7kvliChfjf8qYE3yJXDQsBFXw5nf61kmS8Q9EpxbKrQGTwO5ZcMNKetziJFN@lists.infradead.org
X-Gm-Message-State: APuU4Z+NH4ZpdEgO4sLXnClVNXKZawN1EFFx3BTqQ4bVGr/Mm9h2XXdT
	D358/j7V1xFGJfuC+XvR6G+/FkCrVNZ5xlRI7qXxFByk6b5dmzz2mYW/2zTI9RrTKg9wVpm8Dzq
	uT7+IkpcjIjtiSWCJ++Vb7lv9/QLm8yHMBGn1gwuuLscunz8r6NsXOXHbCJsTTItaLN+TUM+FGA
	aLP0r0r0i2ZQ==
X-Gm-Gg: AZFdTZdLru1PoLelvO9/XlLwCQD+N0pEmrijCEKt7vEpNN7IVK1ffZzZ57NocvrzbMx
	x9sYnDvADb+iEfwnSobCEB+FFUqj+LIQDLSJZlHR34KWDqoh/Z44D+54ZKxs0PQJDnJM501BDz8
	z6PEcen2GPjJsaRUmz8HB/wxyNT+8i3Zjl+knuth+Sku/2Mmp+jmmx7zTfV6APeMw0qemRMv7K/
	gJ708dJwk55iErG0/T52oFyyNq0SVm75DoBdwi/G5C65fY7zL/Dx/gN/YCJHAuhHlThTCFczwu8
	dutl9k2jnolxQyOnM1VZSWyUJJZwv0fTNmWokrc9tKwESrUggcCuhOkAbr0vWWBIGzQ6PWWqa94
	4VZY3K4JidWX2y+31YGIJro1jST9RPrCoJoCUhcyc2h4bUfFbowf9FyOughdmFw==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr1171017137.25.1796383040821;
        Fri, 04 Dec 2026 03:17:20 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr1170999137.25.1796383040306;
        Fri, 04 Dec 2026 03:17:20 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm5041118f8f.38.2026.12.04.03.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:19 -0800 (PST)
Date: Fri, 4 Dec 2026 12:17:18 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, saet@hms.se,
        Andre Pribil <andpr@hms.se>, Bela Scholtes <besc@hms.se>,
        Michail Georgios Etairidis <miet@hms.se>
Subject: Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC
 soft reset
Message-ID: <axKhPumSOfAyUbRE@lore-desk>
References: <20261202170439.2911343-1-setairidis@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="CVnWj2UkPBoziEBP"
Content-Disposition: inline
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
X-Proofpoint-ORIG-GUID: zxE5eiGWXlp2r0aLfavy7h0yZ-R5XWTF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX05QQp5NLMGIm
 D9B3B0Dd2YEKQWkc6BXuhY6mwsksxW19TCaXxc6gMZn2sJwrWKWvP0bzFxQJg7iK3bcaYsZUgUX
 YvT7fSlXnW3VBWVRAEi2GxfVGZ+m8cQ=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12a145 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=42HPU-xKUVu5XyP6:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=s86zGsG6OUEQ0xMHEuEA:9 a=CjuIK1q_8ugA:10
 a=Ni2vtogw3-V3_oy5AYYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: zxE5eiGWXlp2r0aLfavy7h0yZ-R5XWTF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3RnUAokOseZI
 Sk/DXDVFe5br77snen+ibTnDnFFwBRdhVeTf3Ur1UfKDkfrpp0CWptOTfDA/TkCoOvlNY06LIOU
 UtFXnXGih9aA+EswKBHGGCWDMbyKLkhZ7pu5ECcVeJXlRWV3OQCG6SitRGGzTpBKK+TbJ7N0AvV
 eGfH5kUAta095QIeC//H8VWMuTq+zA09w0HghHz6ar9aSMENvJYSByKRh50Weuqq3n4G3gFP3AG
 PMAfgkHBbC0YbSbtpyAHU3yKmLE214CjNZPw299BFWleqALAmF6ydZ9QIAFgHJ3tcCvxY66etXQ
 hPlgLgn9MpPvhyjQLV9MayE5H8ia+vjaC0TYWEFc6SkdvtT1X8cxdFpHLmPsKJTNODsfYoHOzv5
 nFLLNfSxc2w/2uAdCJVA0t0dmdgFH1Q9vrFNlisnfuFPJtfadN8tC8OXKidf+mfQels6Vf7E6Fv
 EUww4/9/R54IWhZ+dbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031726_332162_FB34F340 
X-CRM114-Status: GOOD (  26.67  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--CVnWj2UkPBoziEBP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Savvas Etairidis <saet@hms.se>
>=20
> The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
> If an MDIO transaction is in flight at that moment, it is cut off in
> the middle of a frame. On a Realtek switch managed over MDIO (SMI),
> this was seen to store a value in the wrong register (0x00bb written to
> 0x08a2) or leave the switch not answering.
>=20
> Take the MDIO bus lock around the reset with stmmac_mdio_lock(), as
> dwmac-dwc-qos-eth already does for its pad calibration, so that no
> transaction can be running while the reset happens. Every MDIO
> transaction holds this lock for the whole frame.
>=20
> On two boards, forced MAC resets triggered the corruption within 250
> resets without the lock. With the lock, 36000 forced resets caused
> none.
>=20
> stmmac_init_dma_engine() is only called from __stmmac_open() and
> stmmac_resume(), neither of which holds the bus lock.
>=20
> This patch was developed with the help of an AI coding assistant
> (Claude Code). It wrote the change and the changelog. I reviewed
> both and tested the fix on 6.6.162 hardware (36000 forced MAC resets
> with the lock, none failing).
>=20
> Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet co=
ntrollers.")
> Signed-off-by: Savvas Etairidis <saet@hms.se>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index a685ce4638f6..1011e08f20c8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -3331,7 +3331,10 @@ static int stmmac_init_dma_engine(struct stmmac_pr=
iv *priv)
>  	if (ret)
>  		return ret;
> =20
> +	/* The soft reset stops the MDIO master, so keep the bus idle. */
> +	stmmac_mdio_lock(priv);
>  	ret =3D stmmac_reset(priv);
> +	stmmac_mdio_unlock(priv);
>  	if (ret) {
>  		netdev_err(priv->dev, "Failed to reset the dma\n");
>  		return ret;
> --=20
> 2.56.1
>=20
>=20

--CVnWj2UkPBoziEBP
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKhPgAKCRA6cBh0uS2t
rDbXAQDWL2rWuXb3FTdiE4mgobceibRE4ILGX/I3+ZcHqqgcQwEAsqlWe7v/KfAP
/Z2o1DkaQK2S9WDyekeoSRJLAHZePg0=
=ftPd
-----END PGP SIGNATURE-----

--CVnWj2UkPBoziEBP--

