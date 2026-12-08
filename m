Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE76606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzRVZB8X;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d289v3Op;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jp4rbvp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=; b=yzRVZB8XVRBAjF
	oJ1F5exx68I5GNjmxOdc5sQVZXK5zJs0x3yG0+pwSqEMrgIp2HOnCfAvvJ6jGxuQUsV/EWajw04xp
	Sev3Paq2ClPLshKMjNzoYdRIKsxg9Oa8Z8QEoZ6BBwnhThXtCyKROOBwPdkNdOhp088FflZNJMVwa
	j+tf+4wXlDLj0g/Ue3PRK5FCfwFfwKyqq9awG65EpEhv4ETnRiuvu0oXEIBhpN3pkCs5D9o/tY6P4
	oXd5/cFQR+sQBNjOMvfiLUAAZ+VgrnxDHGuw4N6b7mSQTBZAjDsbfGPfRXD7uH9kL+XNoiXmhVqnq
	UtZ1hJ/W4ulYBFMNpYIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaptz-00000008QSd-3X3I;
	Tue, 08 Dec 2026 07:46:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaptr-00000008QQb-0kS7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:46:17 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OD8S1432276
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 07:46:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=; b=d289v3OpX+7Vwesb
	TDi1oY8GE3bGGKqJWSn0iukG7yRO7K3jjeJKSh0/GeoCLkS4QiDddkLBkKRZJTsV
	wdTNW6i6TwxznhFkM5fbaiVOO5docNuseAmkD0qeoVH8Zgf28hgmrF4YOpChHOwP
	YbenXhJAWeSh5m35xG2KT6HzNQq7YMSBk6loOA3TkapLZHUrRAPkxV/yQ8FKAdII
	xw1dQYEroVzp+GjRtmLc4AEVw4DuZ2SE8S3iVNoKKWMMZwRke57k38gJs6tkgwkE
	1ylsOA91dwerG8UwfsAtNRVwTKIJbxW2oM290D33AA4WjyoqwUrg2hPKoiuflNtt
	XrAxeg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp82dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:46:10 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67ede27565fso6512963d50.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715970; cv=none;
        d=google.com; s=arc-20260327;
        b=XZgxRPHLuqGWTj5tFKuKowWtrolepgh9zZcfHwPmUIa4XODP2Sv3EAyWJ9eWxgNe3x
         U1AYgk5XY2kvY5PIE5wO4196SOxgYBw40ExgW099QqW0DYLhBO1CYk1hVca09c6xd7m3
         84B/pvOmVhUb8YrxQGdb7Myf7cWutmaodthXNHUcc/VdhrRZnugTRtpYgHzn6W+2LmH0
         /OE7jhRUOZBEKVTI+WNR7Pn4FllZIVTNPdKOgcmmWg54QtoJ9eaXcH2+bkdeA1/kdDkV
         26xqIiAuZQtpB9vqWFLqqQVUCxvrxxbnUruWV6tynBwiJedtAIEKg/rFYdQmbD152in1
         33pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        fh=BseUETaBp+NXTXqIGj0r7Kt2ZlLpQyKiAAGqXbTnwxA=;
        b=EirFyakRBiFXbFgbfkAkOmNhGwB+v0QvspXcASKTF8kQPdyoqIpGQPsGZrjNYlt3M3
         KJ7+PCw/jjSiW/ko+PFgh4ceofBFW0dd+28Vdega14zrqZyqxkwdxSeBd7eGix+TU186
         qcFJROO4PNETnUn9+JsDt4xYb7kzE1/WcD7AtKlbMEAHfCnxAC80bFYdDCuWdHYW/bn5
         hFo2d3aBq0h4VTOyzouRS4o6tqYuqXyK/AiTPtLvYkO23+BFKewTbLhc6opkWohn0jpJ
         R2Qg6YIE3295lWtpHv9gzxMA3LLKdSGO1zTYla50b1vFVtvDK2QEmlhIbJEGki+1Z+9R
         aaCg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796715970; x=1797320770; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=Jp4rbvp89kXu+IA1RGOfJaISuU+Z3hA2LkKQPIQ/fFRXTjeeG4rlJazyo36+j+Q/6T
         7dK78IWN1R7HbDRJXAfo6InuI8FLJ9gC5FOJqjj77P3N2JW+Xwi84ToEp5dB0+zO/GUh
         /ZCBsvUyVEoo5RYqGbrFBZsiEmQgrRLg9TccMsmniLCe0D8xRiaTCtMZT3qcIf4iQWLw
         R9Th34ytebPxR9m7HLZJODyM4osJjsuBzyaHMWIo9mM5MS5e+wFrLu5CWX62d+l+NESy
         qkZOnjkM9liab+wtUAiPYfzWDH68dEC5MCFS76BgNyuah1WnjqZxDjHyUhv1HFHLj9Ym
         Pxgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715970; x=1797320770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUlDkQ9WaJtAFZnhwmsJE1JA8XLAwxlKs7uICjSOXoc=;
        b=MpXctAIYhb7D4zVUTeQksm4+zJ6/EVnqTqPF0mAuaNuvQWCEf5pP6NPNS/TMo7kGRb
         cIbVfDgIQU+J7ZPw0aJoKeDnc4rh/sw4ik+2gMnQWsYEk6nCAyP3IdOmDDet3j+g+SmH
         RtAERMdZdjqRyxDK8hc/xaiFd6ASbwnZGKKjChLIR5n5mtBdQcqN3skn7SsBrLEQ1aC9
         3852auTB8LN6/Bvgp1x6Qv+96SmTbl6b1WdFxkKLsFh4u+0uqaOWcRFqUEQajYkabz7f
         adCzqB9JOhEPYO0iV22Q5C/EoYUMAG/VneLAipM6jTLjNEiC7FUjxzFIkqjA8DwIpE54
         NvgQ==
X-Forwarded-Encrypted: i=1; AL+hErHrhi/3UpRjRkP1jL5u2PIP18iW20BvPbkMQ3AMFTXP2fHXrmxnMVJnd/uCF9vBJBuE5QXTXa4AanrmYwesJCv2@lists.infradead.org
X-Gm-Message-State: AB4q+uGt5Jq+W4DQ8f39DR+h+kXQy9JmRkqTilzAL7pQY7j14jV2pW8N
	h+sWX8R2zb1xZRm5g2Y7rASBu1DzVUUUN5zWQhDmEu1plUF2s3B+upM9cEiMAqvCtSGm9XyNbtA
	esPVvhVLzcmMDv7se8GbEDdfmGRlpRYVeAodpHXIeuh7LtQKt8WEVa37hFXrQIVUq6CqbRfQ4SP
	+L40YgE/rOWIAaafmFyt//Cq3SWCnfujSVvTZDa3GKs4SObKKlE2BE
X-Gm-Gg: AZFdTZdu8zAxNFvFXvLWQzdWfvnM7j5pXR4k9OI3RKpEqeiTxNmGGPPBpd281j/D5Y2
	QuW+joZg4J+IrpLY+FXriA9un1kpehm+StX3xUXWu8g7lDoiSpK8EjUgKX1bS+SuHzwsHr2uKqk
	CvaIVldE5/WHUTswAbUi4Mt4o0p6w8sANxVcgSCKhzyIC+zFLwf3f6NzBGsA==
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-67f6a3bd171mr4530478d50.5.1796715969595;
        Mon, 07 Dec 2026 23:46:09 -0800 (PST)
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id
 956f58d0204a3-67f6a3bd171mr4530469d50.5.1796715969034; Mon, 07 Dec 2026
 23:46:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com> <axcb+QdZaybgs5BP@oss.qualcomm.com>
In-Reply-To: <axcb+QdZaybgs5BP@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:45:57 +0800
X-Gm-Features: Aa3M54qsvUCmF8zCTUkPkqiTvfOIg5dn6z76rnZs8D16QVeExQaQ5koCCfUjAeg
Message-ID: <CAPTcHHStXDjXAWhd=ONMewLVN=0NAhuBKGfGD7FEwedkdXAUSQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfXwohRm79diuBm
 S2ytEgOuYLOh4tjqCukciTg7uWWm2LpWBGrUDDOhQp4K/NKttQCLwv2u7R0lNnG5SUcOOWhm6P2
 GnaoOsOQjiIz0dYHOjub0ofPDlVD308=
X-Proofpoint-GUID: 7W_x7vg5AJjJZ7vxh9ZENvt29VDQIjpE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX+88OcPR7Y7fz
 ONYskY/ZP/9oL2u0S/JaJzENSJJIErZ4znq+zN/rvvExg5oQzW1nQH1/AiMTOCqbuaGaJaJYBFz
 jbRPP65UXS3Iq+7ok4NmBTsd7f+q13aaVQFPh+FzObv3V+m1WB6guZsQKgmKPxY6pc0TpYkVslW
 KP6ZgbBE8LfY5T7TzIJhk0YvuiFmhKqX4Kbo4jcvwuBhFNtSPSyoyhrzAo50qM9S2muNzx3YiCU
 0RiqM2y398/RrBaBiFjwyFdi7vT/IwE0R4KvzUGg28B5gWiEgzWU+cACv5eg8z8s8d5EaFp8zd1
 ei86X+0eibdGVjFdCCAzHaDUCCKjWxX/a/v1wQ30vHfTtMjAqRFSZ6XPyhYOH/WmiyH753V5OJ4
 JFGN+t6nTTPTltMGmsbhSYvL9lVgpjA08bcYB0Z5SqYnjfFCtL1scbh/revOLYxJcIKa1yKC774
 lC001JL7eHCXrJTmdEw==
X-Proofpoint-ORIG-GUID: 7W_x7vg5AJjJZ7vxh9ZENvt29VDQIjpE
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17b5c2 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=ROV0GIbgJGAQjm663cEA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_234611_281861_56339D28 
X-CRM114-Status: GOOD (  31.35  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 4:50=E2=80=AFAM Mohd Ayaan Anwar
<mohd.anwar@oss.qualcomm.com> wrote:
>
> On Mon, Dec 07, 2026 at 08:12:46PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Can this also be reproduced by a rapid administrative down/up of the
> interface, or is something specific to the safety error required?
>
Yes, extremely rapid ifconfig down/up also can trigger this issue theoretci=
ally.

> >
> > Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
> > before each DMA reset, providing an internal clock reference independen=
t
> > of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
> > on subsequent link-up.
>
> ethqos_fix_mac_speed() used to disable loopback, it's now done by
> ethqos_mac_finish_serdes() which is called by phylink before
> stmmac_mac_link_up/fix_mac_speed.
>
> Was this seen on the current net or net-next tree?
>
> The netdev bot already asked, but please share the tested kernel tree,
> device and steps to reproduce.
>
It is seen on current net tree. net-next tree should also have such issue.
device: Lemans 8255, Monaco 7255.
Reproduce step:
  Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
  Almost 100% reproduciable.

> > <...>
> > +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGM=
II
> > + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g.=
 after
> > + * a safety error brings the link down). Without this loopback, the DM=
A
> > + * reset bit never auto-clears and the reset times out.
> > + */
> > +static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
> > +     ethqos_set_func_clk_en(ethqos);
> > +
> > +     if (priv->hw->dma->reset)
> > +             return priv->hw->dma->reset(priv->ioaddr);
> > +
> > +     return -EINVAL;
> > +}
> > +
> >  static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *p=
riv)
> >  {
> >       struct qcom_ethqos *ethqos =3D priv;
> > @@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> >               plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
> >               plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerd=
own;
> >       }
> > +     if (plat_dat->core_type =3D=3D DWMAC_CORE_GMAC4)
> > +             plat_dat->fix_soc_reset =3D qcom_ethqos_dma_reset;
> >
>
> Doing a DMA reset from the glue driver feels a bit hacky. I would like
> to get inputs from Maxime and other STMMAC reviewers. From what I
> understand, the fix_soc_reset hook is used by dwmac-loongson and
> dwmac-imx as they have specific delay/reprogramming requirements, which
> is not necessarily the case here.
>
> If the missing RX clock is specifically caused by a power cycle of the
> SerDes, could we just re-enable the loopback in
> qcom_ethqos_serdes_powerup()? That should remove the need to override
> DMA reset.
>
>         Ayaan
>
I think loopback enablement can not be put in
qcom_ethqos_serdes_powerup, because it is not the pre-requisite of
serdes powerup, instead, it is DMA reset pre-requisite,
so put it in DMA reset should be more proper.

Best Regards,
Hongmei Xu

