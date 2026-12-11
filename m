Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78BB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FQzRTFCU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyTvZEc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IYJb807r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=; b=FQzRTFCUcTglhEPcWEIWYrsm4e
	JWrwiQ3GUBSfsE7QiSeGXbRNu67kvlQ4AfWahbdTQtU2dq/Bcp7gYuorJONoR4oBVWjEfYGeh0a9u
	GN4vxcPvZ00u1mZ8JdUOBC0MTBLwR1/F0p830CqWo7KMGhoTiwxnDH9LvPnN0NoV8YNR3WsaZPMDn
	9qtq0XsvaE+Ly19/uCVfmy7uiDZCSFyo40MDsRfcK51qGqZLqcx/3BtKe7ON/P3M6GNp7tJ/XbJ0w
	/xYfeJUN3WEt4GgYKFrB0ajrKQkvfe3f7MmVqrKKsoUEafGM0gmcpogrTp+AzO3uDi8TY6lbr1ERW
	WqALQLsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxYT-00000000NXT-2Pki;
	Fri, 11 Dec 2026 10:08:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxYR-00000000NX6-3OhV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:08:45 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUPj2956602
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:08:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pe6sRjDI/epISChA70HzII3C
	YihPqBwK8KmNOoSg4rU=; b=HyTvZEc79fSlPMrkFkq1UUgEVppWbKzY2EhtuXH3
	fmtgob6eWvfWrQHWctJHn+izIQZdEiT0fnPvS/U6IkXmrvrEkbYEtYKa5m3enXqG
	haoCW9+Qf7473tCOGLP8czljnkEJe5ZsS28LGDcbP09vc2lSLrPHtfaPXYzRV5zD
	H/OVi6ziinKTk3H0N0sLFcuHrTNG8kcoBwzpvucwtihnRIaVc1xka+gRSShFlYYH
	lg80Z02oRIQkMBZ4SzuXsiZTzmRTK36W9kl78NEVFQbDBIMPA7WdoL/J8Zl3u7Ll
	1YKvpX3FiUOBRlfezxoDSegSADaop/8WGcPGGKSw94AJbQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2gx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:08:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso19134681cf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983722; x=1797588522; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=IYJb807rtrCKKHDVl+jEua+ZWH5JBhg57yKeAcXt2wKOPrVpWIBVwP0hmEabPN694X
         5SxeZHihCxXpzlJsslCXlbzevWrqbTAg6qqiCFM3kJwrQFucH3+hP3zcZSZijw7gpwAP
         U4Pvyp5iSk1UgedLNpZgUR7iW6PIO9LbW9RttEU5BvCkupPAZK3U98HM8S5mjYX5tTXI
         A4euOBqsDycbIJ5KG6Wwntbhh+VEYMJN52H/G4b9/M+i24T3MIlqlQ/kYnLOJbkGO7HX
         3n8SCPgyg4NXk6I+nwYz19UrPuDSoVmH/TPH4ErM6knjS/9A7T/x0kJu59GM1T6BwLme
         COnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983722; x=1797588522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=RJVuLfRHHn+lqMCY7V6cqj3IZps4PX+0t4gmFXEy6v1djmx7nMY09JpfHmYwh0aAPN
         nAteRvKHcGGg//idLl1lwoTCZcc1WE92JA3NH9A3sPw29P75FKU0WMA6cRtSUbvRWYqa
         /mSRsuLJ8r01egjDp3uqnoRRhUumawpfRebBQIVHTphgEAqc9/xMM5FR/uLeXR4TEhEF
         Ox8730K3wkkmPpmMEhSIocXXYtnwMqAaVusfpwwEXx4YQODE6T8esj3PnFGZjhiCyhcv
         fNRXaC8tesjm8aJSoLfRyrQWKkV269GMd1eqlRAfE5U2rEr36zo2+wcLnLS/1Gyx9mJ8
         IoAQ==
X-Forwarded-Encrypted: i=1; AL+hErG/yYHXs6y3vZxs30B60jw+sHAmwUcXEP2RoDQlJ0xfUSnCj8qOvpgTumKXeMq4vnCXugP+90tlNy3lCjfKnbhR@lists.infradead.org
X-Gm-Message-State: APuU4Z8KmSS1zroqH8dkCw9a/LkHw0SSwu5RoaRJ2M7y5V4SLiz6aBNN
	g5Ia2OpdYCzUHMGlONPLwfjovAeST2bsqCE88e4BxFfTg4RIjWKZJ/X3ZZ5gjxu4OIsk1pU5GiF
	njPXYI7CZzEKwOY2ESFfhgruOjqCkJDieNC93bSpJedXnPlRTCp8t8IEXzh7kXXfOzQAmDksVeO
	aw4A==
X-Gm-Gg: AZFdTZeazlRKQbi/fNny0qdmmTL2gBY73K40xkaf5z4zUA95a8aVkPgimIvur3oOMR6
	iyE2QSkJSrzjnHNXTcHDkDAl6NL28u8a8KbMpkfAfxBqLJoQQC98XijGkim+Uo3ZmuC08wFaaeO
	TNnsjJuYvaBAgGWBYWLGRdNQNQzn3OPMDVJ4c7Aadrb9k10WqaPFKosriqTvcwUC7+VGA2KVYyx
	iffVilsdelG4jSmXtMMaYlGsd1U1RxlXPFk4NNtwifyof5cKPdX1hUZY/vTKSyeTegGrT6nTOBP
	KEQq9CBC60mIU/6k2csP1crmDHPcCc19TXIPOsVv9B5lW+ojMmr4kqXJ8hdNwVQANkmifKNqRb7
	jJ8ih4+emN8hkKkabYSnEB3olxdEeBpsPLn3EnQeuAJqBFC06BfLqxWbH0bW+d90=
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40227641cf.31.1796983721520;
        Fri, 11 Dec 2026 02:08:41 -0800 (PST)
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40226831cf.31.1796983720691;
        Fri, 11 Dec 2026 02:08:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm4279135f8f.59.2026.12.11.02.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:08:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:08:39 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, horms@kernel.org,
        andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
        martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
        jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
Message-ID: <axvLp_R1ei3NOT54@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
 <axP6DyBA-92gZtO9@lore-desk>
 <axRK7-_y0UmjBOHL@lore-desk>
 <willemb.2a2b2b6b252@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="UooJ++c47gKPGY+I"
Content-Disposition: inline
In-Reply-To: <willemb.2a2b2b6b252@google.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX+13/2L8DnB8F
 wkCaqbmCRx/dlt+CO/AdBHB+FZCsynWbhuo+0hpxx4UC7qWuzYVnFR6Xxw5NeUHBkrkGEnYKjDx
 I9VsWR7pbVgNpIqBYFy0WXFAzCzvfo8EucxHWEaSJEXUI9z4p3075OMSG1f3YUOUaaQw2xBPxrZ
 DTKDEtVVVz6YcF5UfXdMYoUscFNNg3EI8XIj4D+Uche1kISocG5B6W9u/+RP2jgEFO1R2wBRljn
 NblmlyJjFyLX7s59WaJUAClZoQr+twJUEs6Nk2B6FXIE5qbn06Np94+cwkQB2rP6iq0rJW+5g/M
 f5l2GDPLJ1f1I0xCb/wexilU05CG20I+CqKfiFfqkxEDV+dYrzqLktdSjkZEiAdlq7nhxUuA9JC
 qk6Ti+JK6SOV3esxTyOvgVoo4iXo853TTD/RfPGfE3h63p5TAwIl4mGaCDxp6jBuE+Ct2ejgt0h
 1Ii3kZrdrZxgRsp0Avw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bcbaa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jxcYfy2Nw86jvy2mg54A:9 a=wPNLvfGTeEIA:10
 a=5IwsC2xBuVf3wg2685cA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: pKBNGq19qk_5-JNsL3ualEohu_jRIdLm
X-Proofpoint-GUID: pKBNGq19qk_5-JNsL3ualEohu_jRIdLm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX6amofTAh4KXE
 DzUoPD6urcIeEWofbqPrCIR/VXTcY0WeueoZhNLKCVTJqnS7WZnZyzj5Gh0pELOUQC5+euKV/0N
 ab+jQQgS8rIJywwzdaXJ42M4MRMr1v0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020843_967044_DD96C9A8 
X-CRM114-Status: GOOD (  52.06  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--UooJ++c47gKPGY+I
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > On Dec 05, Lorenzo Bianconi wrote:
> > > On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > issue(s) to consider.
> > > >=20
> > > > Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
> > > >=20
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >=20
> > > > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> > > >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vli=
ns.
> > > >=20
> > > > --
> > > >=20
> > > > net: stmmac: remove software VLAN tag stripping
> > > >=20
> > > > This removes the software VLAN stripping fallback in stmmac_rx_vlan=
().
> > > > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/I=
Pv6
> > > > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > > > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actua=
lly
> > > > provide hardware RX VLAN offload.
> > > >=20
> > > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/=
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > index b3524d46863da..c429cb9e1ccbe 100644
> > > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > >=20
> > > > [ ... ]
> > > >=20
> > > > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct devi=
ce *device,
> > > > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > > > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > > > >  #ifdef STMMAC_VLAN_TAG_USED
> > > > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > -
> > > > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		priv->hw->hw_vlan_en =3D true;
> > > > >  	}
> > > > > +
> > > > > +	if (stmmac_rx_8021ad_offload(priv))
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > +
> > > >=20
> > > > [Severity: Medium]
> > > > Can this change let the PHY stop RXC in LPI on cores where it never=
 could
> > > > before, with CONFIG_VLAN_8021Q=3Dy?
> > > >=20
> > > > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. N=
ow
> > > > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > > > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEAT=
URES
> > > > is therefore empty by the time stmmac_phylink_setup() runs:
> > > >=20
> > > > stmmac_phylink_setup() {
> > > >     ...
> > > > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > > > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > > > 		config->eee_rx_clk_stop_enable =3D true;
> > > >     ...
> > > > }
> > > >=20
> > > > Because of that, RX clock stop is now on by default for dwmac1000 w=
ith EEE
> > > > and for DWXLGMAC without vlhash/vlins.
> > > >=20
> > > > stmmac_set_rx_mode() still writes the MAC address, hash and frame f=
ilter
> > > > registers through stmmac_set_filter() with BH disabled. It does not=
 call
> > > > phylink_rx_clk_stop_block():
> > > >=20
> > > >  *  FIXME: This may need RXC to be running, but it may be called wi=
th BH
> > > >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> > > >  */
> > > > static void stmmac_set_rx_mode(struct net_device *dev)
> > > >=20
> > > > If a multicast join, unicast address change or promisc toggle arriv=
es
> > > > while the link is idle in LPI and RXC is stopped, can the hardware =
filter
> > > > end up out of sync with the software lists? One example is a missed=
 IPv6
> > > > solicited-node multicast address, which would break ND until the ne=
xt
> > > > set_rx_mode call.
> > > >=20
> > > > The commit message acknowledges this window and says a dedicated
> > > > follow-up will fix it. That follow-up does not seem to be part of t=
his
> > > > series. At the last commit of the series ("net: stmmac: rework stmm=
ac_rx
> > > > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses t=
he
> > > > same NETIF_F_VLAN_FEATURES gate.
> > > >=20
> > > > The patch also carries "Fixes: 534df0c1724b", so stable could pick =
it up
> > > > without the decoupling change. Could eee_rx_clk_stop_enable be deco=
upled
> > > > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
> > >=20
> > > As previously pointed out this issue is not introduced by this patch
> > > (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicate=
d patch.
> >=20
> > I posted a dedicated fix for this issue here:
> > https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35=
f8cb71cb98@oss.qualcomm.com/T/#u
>=20
> On standard kernels where CONFIG_VLAN_8021Q=3Dy or =3Dm (STMMAC_VLAN_TAG_=
USED
> defined in common.h:20-21), __stmmac_dvr_probe() previously set
> NETIF_F_HW_VLAN_CTAG_RX unconditionally on every core. Because
> NETIF_F_VLAN_FEATURES includes NETIF_F_HW_VLAN_CTAG_RX, stmmac_phylink_se=
tup()
> (stmmac_main.c:1424-1426) kept config->eee_rx_clk_stop_enable =3D=3D fals=
e on all
> cores.
>=20
> With this patch, DWMAC_CORE_GMAC (dwmac1000: hwif.c has .vlan =3D NULL,
> dwmac1000_dma.c supports dma_cap->eee at line 237, and neither vlhash nor
> vlins is ever set on dwmac1000) and DWXLGMAC without vlhash/vlins
> (dwxlgmac2_vlan_ops has no .rx_hw_vlan) now have an empty
> NETIF_F_VLAN_FEATURES mask even under CONFIG_VLAN_8021Q=3Dy/m. This patch
> therefore actively flips eee_rx_clk_stop_enable from false to true by def=
ault
> on those platforms.
>=20
> Patch 1/5 in this very series exists because Patch 2/5 newly exposes RXC
> clock-stop failures on default configs, yet stmmac_set_rx_mode() (running=
 in
> BH-disabled context without phylink_rx_clk_stop_block()) is left broken u=
ntil
> a separate, unmerged follow-up. The linked 2026-12-05 patch was supersede=
d by
> PW #1234181 ("net: stmmac: preliminary RXC gating fixes", still new/unmer=
ged
> on net-next), which converts to ndo_set_rx_mode_async() and wraps VLAN op=
s but
> still leaves EST/PTP unaddressed and does not decouple eee_rx_clk_stop_en=
able
> from NETIF_F_VLAN_FEATURES.
>=20
> Additionally, carrying "Fixes: 534df0c1724b" invites stable backports of =
this
> commit without PW #1234181, which would regress default CONFIG_VLAN_8021Q=
=3Dy/m
> kernels on stable branches as well. Either land/order the RXC gating fix
> (PW #1234181 or decoupling eee_rx_clk_stop_enable) before this patch and =
keep
> the Fixes: backport safe, or avoid enabling eee_rx_clk_stop_enable until =
the
> atomic register accesses are fixed.
>=20
> (^ bot analysis, obv.)

ack, I will fix it in v15.

Regards,
Lorenzo

--UooJ++c47gKPGY+I
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvLpwAKCRA6cBh0uS2t
rJGJAQCWfV6/oyS+M6D+ROghxGpc7oOlidSQIHnV4xx1oxDi4QD+Lvw+4ZM8bO7R
AlRVK6Xv4LRKJPfmznB8ZFgYTEAiOwo=
=lSB9
-----END PGP SIGNATURE-----

--UooJ++c47gKPGY+I--

