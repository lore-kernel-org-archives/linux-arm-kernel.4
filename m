Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59940606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 11:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=22P1uOP+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVFqDWl7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e/1xioQQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=; b=22P1uOP++rzlNyqpIznQwtKTjB
	pYa83UqJ3Xx+z+yu9n/TieNgfp4Tz3Gva45FWwuUIgyI0ZtToXwfBzE3nQJ9qch8KYS5eN7i4U8so
	tO3lAzfYpdDvsbSTaI4DB5VU64u2N5q+An2PwoT7uFlAZZst8VpZmQ9XpL67yaBeZtpt/oAFTdeW8
	yKrUF/L1p93yO6mD67t6CyGXSzv4wV25rWhaFVdMz6haMj38II8s7yucbhfr1BL2XCbDBUxcgVlxA
	0IfVFmx6b8XCO7kXPugxanUHhYxHgV8tvz1PrpfIF/hdg4cU9p1mCHPrjTWUJdGcvMvvp6QlF7WEQ
	+4MDLFxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoFt-00000002N2L-27Zm;
	Sat, 05 Dec 2026 11:48:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoFp-00000002N1K-1y3r
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 11:48:39 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5965HN2256188
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 11:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XiEEZBU43t62vcE91luiVW3i
	uG0oBaEFkPZ6ESIuXjU=; b=ZVFqDWl7cLJTVonNs9qpDWDwAtqzkxLK/iVl0YzQ
	FtHryKxAaM8ovj4PccyjHcMO+ayAkcMG8uFNoMWANJYtuBUCh/1GQaWpflRpZBmq
	1A3q5d8ZlpBELpnB46zLVwadk48CH54oz1w6I9mXtTphnGnCRMTKRSatiqo6ytFT
	l5uFxoM4YHRwAV7T4KGmyXSyrY5zzTfya6rgLx55IB/voWZhQrlSzIiAVFdmFRZE
	QW6OEsOiQDUahjLORwsXm6ltz/AfBNjWx7/ZriWCeHrkNE+C7Yydj/ax0h6VwS3l
	F1AZWEWGP6Uzg2gu05cF08ZyRunb74EwnRV69Y6B832PHg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh0tmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 11:48:36 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0221e7bbaso288462e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 03:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796471315; x=1797076115; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=;
        b=e/1xioQQ6R8jOg1KAGAOpyKMcj79vVAMoO/XXEsR3U+KqWlxTrtpOOmUQuIrk6YxA6
         pFt3nAnjNvBMPt9jC4Kh3yvWLHazX6o6QIWsvTu6fb++1/b2LyYr/zqdlLGA+PKrKnNr
         nQjpL54OAQprNmuDBjJf0m+b+kxk28pk/d2aiTug0GuMA+BW7zSgtqTM3wv1f5qzGsj2
         aPelxQjp85QFc0a+4/zYLTbKoEJRx53JTsrsdp2ceS4XU6KXrpB/bY7ls7PCmGNSNIH9
         x9UkBTEWdNyw0cIo65dVteb7FStJuFsjONedzRcY1TqODdMJvIw3u1bYaZrzXJCXeUDk
         VrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471315; x=1797076115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=;
        b=dRh1mvuzbQSSdvWHqp8KBHAntavMrZBMt/Ygcz7mIFIIkOFVc9K734eu48TqgmdpQx
         33RIeA17BA2e24sf/gDOaceaYUNUUFhS2NOFECkr5dhINYB/JLQmRbiIDuN03v7WPCsl
         1u4H+99PwBgfk6SE10e9nZgcdV0bFsOjzAkqStl/PD95dFfuo0sx2EcrVItkm2SiW49V
         EFhRTxBJeag8G7hCrW1ciWImTM9Z0FhNypkdzZR1WtYPTe2uG3LS4g498YUWOrrXwMr5
         gdTIcov5IIHxkmqD3crhH/WMBzQbRXrEbFzYw5pgd2Yc+vY7pr+1GlAWO15ywQ7EJ2kD
         Xl+Q==
X-Forwarded-Encrypted: i=1; AL+hErEt+iRL4FGKyXM6yLW0+VTzanrRmiTEZAjLqsLiZpLdl174MZ+OdJQMk74aPZZAhPJrjPCGFam3L5RounvSGCnE@lists.infradead.org
X-Gm-Message-State: AB4q+uGMk9Eb/G8X9MPmmzqSWfIFniP+aELF8qDqyB6+vyho6vUQbyGt
	bPlAWbudeuCX+5O33p/8ovmh2qwlphnkDesjIe18RYTC5x+WroIiDCKJRFNPnzO6a5atm7IlOjb
	7vVGZU0wDiYFDVAjIOCyJft+9PMRgLr5iu8kULcHK5b5sX317nc83gGmlhbXSVyLVyvwsdMVzJx
	PEHQ==
X-Gm-Gg: AZFdTZcQlrinZCnHt2m39dxkzw5ajNDcxarJSLE4JdJI/vM4vuPvjSvjd7wlTyk9CnC
	bx2bVNkLn/1ti8BEQoGjVO84tSbskN0J7pTMC6XPgcdRGPvz/KTgGNj74jg3HkKzKIrce8Qzh8X
	8CQNhUB1euZiqGuo0TQleQnUaMpqVA3pqO2vtpLAx7U4s1NRurGvHblzoDI+2p+PyHN1x2GzwxX
	cQc2i4Hho+jSb7al3RIXEmz8LE/bi1TMc59FAaGlGLo/Er+Z7QvC00CGCCakMDJqVJsbBpaHb9M
	3VqwWvGyVmgl3SKpOqAK3VBjg5hH7ToPzZiMlJeWwrHtCEZNw6rM3iI20A9SU2YnJhzSEB/92BL
	YSToYDVvVEY5Nsv3UnJ2ElrFbsZxoiAe2ekDz4QGCHBqO59Z8fMNK3efITmiNqQ==
X-Received: by 2002:a05:6102:3ec9:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7daec867f55mr4151916137.24.1796471314641;
        Sat, 05 Dec 2026 03:48:34 -0800 (PST)
X-Received: by 2002:a05:6102:3ec9:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7daec867f55mr4151882137.24.1796471313953;
        Sat, 05 Dec 2026 03:48:33 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm11474884f8f.35.2026.12.05.03.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:48:32 -0800 (PST)
Date: Sat, 5 Dec 2026 12:48:31 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, Jose.Abreu@synopsys.com,
        boon.leong.ong@intel.com, horms@kernel.org, andrii@kernel.org,
        eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
        song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
        emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, willemb@google.com, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
Message-ID: <axP6DyBA-92gZtO9@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="77XUscDjRDU+qUOK"
Content-Disposition: inline
In-Reply-To: <179646788129.3146.10432733850677593398@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NiBTYWx0ZWRfXzVFGQ1BJGMyY
 xt+aDWUqmksw/lxJnd00MkpW/6TOc5cL2GKVPBGhjvo73ftQWcNbOUM3rj8+tZ0be/MnFT10HRG
 IIiNBsRYwdadO9cuMLvGMc7rOxivCJv0s18OtuO4BwyfAqrCe8NS34jZUEie7Lzf+Q1p4zCh2y/
 QuhmENqkmZrw98zXA9SbO8rIlEPMH+OURX5redotwqY+8vFSq/VjUP786OntpxZJm+52C26on3y
 RazO8e9v3hLvjWaX0/dkM72yQ0zybvqTsHOs//BG0P2OPV0BHe49QYIaq1ZNIg5HkCh45QWC3JD
 /JiuiuHLF4Yu2v3uWdWq5PckBSMSSiOwvFFhyWy13t5NZXQskaPyLj57QLWyn4J4l7wwKlqxCy2
 MGuH0MkVwp0sjVnTjVjdHs5KX8SOYnwcQ5DUT7aH+QJQN5+nBzJpNqoKGPxtwxnsg7iNRHhmJ0U
 sn/XtPt2RrCWobmVQyQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b13fa14 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=9R54UkLUAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=yYRB35bOVUg2bXbUDdYA:9 a=wPNLvfGTeEIA:10
 a=JzKZBT1h1_UQ6mc5CisA:9 a=hhpmQAJR8DioWGSBphRh:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: xmjmmcBntWJya8ku0c48KJfGIF_2CRU7
X-Proofpoint-GUID: xmjmmcBntWJya8ku0c48KJfGIF_2CRU7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NiBTYWx0ZWRfXyk9TQnqbmP1s
 EICOZvF6DNM2iCVCyHT3r5pVNKcRh5v8qETP2qNtE50WW/XY3LDKab+1hmuHMOF9eUV5EHty/Rl
 QyCh7IRsjvrJizjeaj4kuH2V7NsfV/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_034837_686793_40246761 
X-CRM114-Status: GOOD (  38.65  )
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--77XUscDjRDU+qUOK
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
>   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins.
>=20
> --
>=20
> net: stmmac: remove software VLAN tag stripping
>=20
> This removes the software VLAN stripping fallback in stmmac_rx_vlan().
> stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv6
> behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actually
> provide hardware RX VLAN offload.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index b3524d46863da..c429cb9e1ccbe 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *de=
vice,
> >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> >  #ifdef STMMAC_VLAN_TAG_USED
> > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > -
> > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > +	if (stmmac_rx_8021q_offload(priv)) {
> > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> >  		priv->hw->hw_vlan_en =3D true;
> >  	}
> > +
> > +	if (stmmac_rx_8021ad_offload(priv))
> > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > +
>=20
> [Severity: Medium]
> Can this change let the PHY stop RXC in LPI on cores where it never could
> before, with CONFIG_VLAN_8021Q=3Dy?
>=20
> Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATURES
> is therefore empty by the time stmmac_phylink_setup() runs:
>=20
> stmmac_phylink_setup() {
>     ...
> 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> 		config->eee_rx_clk_stop_enable =3D true;
>     ...
> }
>=20
> Because of that, RX clock stop is now on by default for dwmac1000 with EEE
> and for DWXLGMAC without vlhash/vlins.
>=20
> stmmac_set_rx_mode() still writes the MAC address, hash and frame filter
> registers through stmmac_set_filter() with BH disabled. It does not call
> phylink_rx_clk_stop_block():
>=20
>  *  FIXME: This may need RXC to be running, but it may be called with BH
>  *  disabled, which means we can't call phylink_rx_clk_stop*().
>  */
> static void stmmac_set_rx_mode(struct net_device *dev)
>=20
> If a multicast join, unicast address change or promisc toggle arrives
> while the link is idle in LPI and RXC is stopped, can the hardware filter
> end up out of sync with the software lists? One example is a missed IPv6
> solicited-node multicast address, which would break ND until the next
> set_rx_mode call.
>=20
> The commit message acknowledges this window and says a dedicated
> follow-up will fix it. That follow-up does not seem to be part of this
> series. At the last commit of the series ("net: stmmac: rework stmmac_rx
> to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> same NETIF_F_VLAN_FEATURES gate.
>=20
> The patch also carries "Fixes: 534df0c1724b", so stable could pick it up
> without the decoupling change. Could eee_rx_clk_stop_enable be decoupled
> from NETIF_F_VLAN_FEATURES before this patch, or in the same series?

As previously pointed out this issue is not introduced by this patch
(CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated patc=
h.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset=
/20261204-stmmac-rx-mb-v14-0-5506796fd39e%40oss.qualcomm.com

--77XUscDjRDU+qUOK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxP6DwAKCRA6cBh0uS2t
rA0lAQC3jtqrB74JSCSdl5H4Yyf/cV2apCHmY9VfJ7JHt4BsGQD/bd969MIZF3BM
+p6DXr+2a23eeHjeLjFKzxFc95IEaAU=
=SJCx
-----END PGP SIGNATURE-----

--77XUscDjRDU+qUOK--

