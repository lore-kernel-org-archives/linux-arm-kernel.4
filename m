Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10577606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwM+yS09;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nx9kMAyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ijvDuzIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=; b=cwM+yS09flE6HIziX72JCICxGp
	XhqyiE3SB1MbS1cTczOfcBzabwiTFf6/N0ciuA48OG64kjUyvteMjC1Kz71SbSGQYs9hltFR5MLpI
	npikjcAP7waroPM2RnvkJGh+WMG+ZkgKFw79LCTPQXm3qfs6J+sKONFnZzIUhLd2SC6QULVTkQa9Q
	WjII1U4fdqzE8YnwSGZQIU+ifr6SfycwusjGVJc9meX2xJBmv6alG0b4vx3u0dLStx8LLElcgAa0s
	0IjOPhu2H6ksW7Zn8DWQxxQtWxYNMEekRCO6szCgNYz+lYMfvV2eKkIt25A7/mhoBDrDFDtEQdQmh
	+f5H9nQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtdn-00000002jAm-3jFA;
	Sat, 05 Dec 2026 17:33:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtdk-00000002jAL-0IaT
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:33:42 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmXge1375798
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 17:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3AooT7mZeE6kND4TBy3ryyK1
	JmCJVj99P2qydDLjtak=; b=Nx9kMAycXrIVfSknc+U8l1/O04s2XkKmWB3q457u
	upvlJFGtZ+IJWmJzPR4NQRjvMfcGbNsVb4Snd1DEP5Iq2o9zSmBK9126s6HLbYl4
	MmAxJkxsXNOmlPeFmr2MkBfWRVDZYnotgeZx0Dsf87Kl1VqjEOmpSorW3Rf+9wMo
	sDbzFKaj1wc8Ey13QUqllaWOeg4z6ZjnKmFh/5moo5aLfdibfOAli532Bl1jLAT8
	DBoyYf9nc8a1KxzYxSkFwx5FeddW0d+/YdEzbyQTfeaAVhv8gztFG5H8vHBK0osp
	7STG0VHWJ/eQuMkc6/tCLRoXa3L9K9+GuAfn+pHSeAwmaA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw89gsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 17:33:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so295033485a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492018; x=1797096818; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=;
        b=ijvDuzIgUS9/IK0YJcwHJpAvb9BxhcWktDTpZP2IHoqK7dHf7c/JTWkiPE90uSGMyU
         DY4k/wZY05TUCFkAUcQTf7RwwU0G7EBDXBvj1coczGbNZxqGDJy3gdSWm9WTB0UYtMDC
         KzBp/q4f7lqsPScLcChrA5zflqq4hXy32jYe7l5qKD6GB/p0cQc8S2bxAzv2PJjId4E1
         TX4zSK2ZsEyTp0HztgStOLOZunuzTaFNb8CwcW2Uf/efLIb9vxXw13hAVgUmxfUV8Ebn
         /wPve0nrE+/3yrZfMkGDbyAlGRy43W2Q1fEYr50mpF9M10iGZIvLUMkENWe838XvkoEM
         Enyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492018; x=1797096818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=;
        b=zaREJdhuD+/cdee85ZYiM0Bnoo4APKzHAh3yK4Ee+dy+wZR18xs/4zjdJZh367fZTR
         xtfRmZZHe4q7fY4F1m3YmfuZJIWYO4Hk3XOAUCMxSrlRzGBA8XZ/boH+uS9VQSuiRLK5
         F25GdHJVVm5YgXzBvGt7mntLFhy+2qI/MGPjS4/dxc9eB5oNbVDSaHgZCvEMW/04Zxp1
         9forb0dcugQ0a79DoyxMcXCuSKBgDawfp1ozCRoQVo+sUeX6mrJNBbFSCAmcgjn0YT8M
         FzQABY/QHrwMg9NVytlOSTbnr1uFxdLpSCibmNSOH0ZC1iDXr+zvWo4e5PSnHv8rlbLc
         1lxg==
X-Forwarded-Encrypted: i=1; AL+hErEzIC/0uCrkTWTi8wEhkyNCQp4qOCwZsVs7nMqlTzLq6x20hSJdp/DLrqw/o95BtLnputYqCXjARUoFvtnkmTWH@lists.infradead.org
X-Gm-Message-State: APuU4Z99HmKTuPLiDZ5dG5X9ZEhLxX7zarp+uXGmit+j6bLLWxYY9v0I
	dfO6L8PgHMYMrimf1N2inEXCXEhCMdPMXdGBotITiRYbpltIcibPrbHJX/UUneKVTPMExZTnFeA
	APKVFjZ47xN4Jkzk9fnkReJa02Bna1n4B5IzMQtcGqp7vjKoFfvTKDU7smyD+j4D5Cx8m485Jm8
	Cw1Q==
X-Gm-Gg: AZFdTZc23KgdV1M8iy3sD5XssVz3Xyw20QcmETZW5O4DyCIz/YPvxfxNEyj+EJnEUVb
	tYbWD+QCiicgZvMo7PbpJsEzdJIz4jxI5JwSOrTGkaLfA8B/gAl0mXivgnTNQgt/GzLpV/Jcmmx
	D262PUhDNTJtd561t4A+FIVdYnNVxoU882N93GYPbz810LzJJAtUM7v4O2Mn1rIwAYgOgdbbO2W
	0p92CjOqBngp8mECMimy4RCwhOKi49/5MAiFbxJVZtZcZt6B2HClfPnnJ9EK4MXMHzmDUAtMxAf
	/ozxQKiQAvMbd4FdbVKldLDRCzdXAqlxeBQAJNNhiFxRDPoZlTzsvKhKRouG7uYG+4V11i3klRu
	rIgTxopV+vkXMGBo5OdeKf1zUgyGaRADuAwXLys2Y8PB4eogxhKC/G2hg08xQ3Q==
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr856324685a.19.1796492017570;
        Sat, 05 Dec 2026 09:33:37 -0800 (PST)
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr856315285a.19.1796492016638;
        Sat, 05 Dec 2026 09:33:36 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm141863295e9.5.2026.12.05.09.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:33:35 -0800 (PST)
Date: Sat, 5 Dec 2026 18:33:35 +0100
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
Message-ID: <axRK7-_y0UmjBOHL@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
 <axP6DyBA-92gZtO9@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="tEWd5N3u6r7noC3W"
Content-Disposition: inline
In-Reply-To: <axP6DyBA-92gZtO9@lore-desk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX4dl6rrtkkp+t
 p2egOeWsX+f4VtF9/jd8+kvMDFh+NhGamP8f+lgx+aZqiel4kQfHPcCv3CHzvkcAUJB62BPQYNU
 ggyApna5+KyFLYKdYqC+l4CACkoAtRw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX1Tq2+oKTov+x
 0MyZNywdEM7b2AYPn+B9fkYc7lZZ5yLzd1bJBs4cjZ9wtRn9Dh+m5BGB40H/rTA0dDsxtr6ITDx
 iQ45p9fEbH9Bk5tyEfFYHY3/rMfIb60vqyYwkmj5ZxwKN9VPT59rb3LZ3lP1Wx/0STNNAxHwCsI
 pe9DbTCu0UJmkCx6AiQ4HsDs+yHlKx5e2jTGXD/pOK6boq7K1t8hfhTjJmpWtM/IHqlaEf2qXRk
 jlTL+pJdrVxN29iR9jxYmi0k4TELglCWvI2r507rY0c3+hR11JS48N+CJl89Kx2Gx9ACIf0bnPw
 5XTPE7pNmEaGGl0HtDgfJaCdEDnCPfmSdXlZMrp8vqqBWsNA4iHSFtuD5XIWqJJesCqUpgfr1Ev
 BLqV5BYuetPkrtiTPmbhnHNItJpemF1ilBIasLGWRF+YajZROSb/Zk3KT22OprPAUw4LDHUkQI+
 UkQ1pY932jNE/O+L8ZA==
X-Proofpoint-GUID: gY49NvPAu72WUExhAp75XGWgXIN8-NYL
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b144af3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9R54UkLUAAAA:8 a=pTaj4p7zGUc7cznuJIgA:9 a=wPNLvfGTeEIA:10
 a=-462kB91QjH2YZg2cuYA:9 a=PEH46H7Ffwr30OY-TuGO:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: gY49NvPAu72WUExhAp75XGWgXIN8-NYL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_093340_910573_20ED618D 
X-CRM114-Status: GOOD (  43.68  )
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

--tEWd5N3u6r7noC3W
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 05, Lorenzo Bianconi wrote:
> On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins.
> >=20
> > --
> >=20
> > net: stmmac: remove software VLAN tag stripping
> >=20
> > This removes the software VLAN stripping fallback in stmmac_rx_vlan().
> > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv6
> > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actually
> > provide hardware RX VLAN offload.
> >=20
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index b3524d46863da..c429cb9e1ccbe 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >=20
> > [ ... ]
> >=20
> > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *=
device,
> > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > >  #ifdef STMMAC_VLAN_TAG_USED
> > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > -
> > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > >  		priv->hw->hw_vlan_en =3D true;
> > >  	}
> > > +
> > > +	if (stmmac_rx_8021ad_offload(priv))
> > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > +
> >=20
> > [Severity: Medium]
> > Can this change let the PHY stop RXC in LPI on cores where it never cou=
ld
> > before, with CONFIG_VLAN_8021Q=3Dy?
> >=20
> > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATURES
> > is therefore empty by the time stmmac_phylink_setup() runs:
> >=20
> > stmmac_phylink_setup() {
> >     ...
> > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > 		config->eee_rx_clk_stop_enable =3D true;
> >     ...
> > }
> >=20
> > Because of that, RX clock stop is now on by default for dwmac1000 with =
EEE
> > and for DWXLGMAC without vlhash/vlins.
> >=20
> > stmmac_set_rx_mode() still writes the MAC address, hash and frame filter
> > registers through stmmac_set_filter() with BH disabled. It does not call
> > phylink_rx_clk_stop_block():
> >=20
> >  *  FIXME: This may need RXC to be running, but it may be called with BH
> >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> >  */
> > static void stmmac_set_rx_mode(struct net_device *dev)
> >=20
> > If a multicast join, unicast address change or promisc toggle arrives
> > while the link is idle in LPI and RXC is stopped, can the hardware filt=
er
> > end up out of sync with the software lists? One example is a missed IPv6
> > solicited-node multicast address, which would break ND until the next
> > set_rx_mode call.
> >=20
> > The commit message acknowledges this window and says a dedicated
> > follow-up will fix it. That follow-up does not seem to be part of this
> > series. At the last commit of the series ("net: stmmac: rework stmmac_rx
> > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> > same NETIF_F_VLAN_FEATURES gate.
> >=20
> > The patch also carries "Fixes: 534df0c1724b", so stable could pick it up
> > without the decoupling change. Could eee_rx_clk_stop_enable be decoupled
> > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
>=20
> As previously pointed out this issue is not introduced by this patch
> (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated pa=
tch.

I posted a dedicated fix for this issue here:
https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35f8cb=
71cb98@oss.qualcomm.com/T/#u

Regards,
Lorenzo

>=20
> Regards,
> Lorenzo
>=20
> >=20
> > --=20
> > Sashiko AI review =B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchs=
et/20261204-stmmac-rx-mb-v14-0-5506796fd39e%40oss.qualcomm.com



--tEWd5N3u6r7noC3W
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRK7wAKCRA6cBh0uS2t
rDXsAP4l/kNSRuF0iYSbNZBRSnxkqvW7D+5VLnDklstojVBvfwEAk6tRT+I5UEUT
dgtoxgkYj8BsrRD+aNxTZJYVBJ8cqAQ=
=aPs5
-----END PGP SIGNATURE-----

--tEWd5N3u6r7noC3W--

