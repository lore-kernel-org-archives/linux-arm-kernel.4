Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ABA606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNB/HgKX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7O3EqrK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJCirM66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=; b=QNB/HgKXkgB756vWTfH6Z5HV0K
	C2W+aKw0c2fg7dHA15BPOfZ5wYLK5/3O5GfJ+j+Nhu9a4XOGfDs+z43+KjkSd2u3A3L/y9B3GIUT3
	ApPWE4z/ArEKnvp5ASnia3Kh008VS6PPn3KbxhLIR1Fwb097o7dB1mNewh9ga1ynNMisA477kMt8n
	ohLZM3gcDeYOlogvhEhvaZY+Uo2gB5Am6MzLn47Hwr99vlcXMRe+TWazdMTd8GZ52cg507DsEgnEd
	9XhYlNS9SgyjgtzOwRsbi2vlBNrx/DP6+zjV/LlqbvIzSsfr53KDieWZojAWuYLdoa7MrcY3rfWvd
	QOaSRwFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyfV-00000000Xi4-15Bt;
	Fri, 11 Dec 2026 11:20:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyfS-00000000Xhf-2wsG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:20:04 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSHX2956579
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9NBAxkMcOLoRcOq+s7IPUIl6
	JDpIBhPFrjjLAXN08pw=; b=X7O3EqrKoWiqVyicBWNV0dWHUKCoKB5KNWFtkc8s
	nV/rfsydvCXAQ+6adNV8mRNzZExmzGwS1SefyRP3JHlrycUoQDxyG/6k1PYkPVBn
	XImNHmgkSoib2++sfTWy/8o+T38NKjwRzNwgvyW9uVar/qNzTV/rpt9dFBk3mAcq
	cgx0B0XV+8v56RVnMvT2+z7buSQ0nvnuCnDGKIn0PTQRtSV/7Z9hSI6WQQyccjKf
	0slIrsA3uRj87XfjDJ9lcwGxsEs4ac8owUl493o/T4pYX/3v0wxhxn0SUasHRt1x
	eyalCDQLznIXtZ3wI03iT4+Ujj2aAwk5ttuAxHi7fSjxGw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2rpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:20:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so13095271cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988000; x=1797592800; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=;
        b=aJCirM66OBErnsIxfENnAilJWWngj/VMEvV2fwX2OSFd3+lAo2sbM2OR8YEjHVOHfo
         DleV/FqQ+tzZKFaMTZLgwre4RtYMVTbEjmE1y+VxwGFmQ3IBxaa8wb+ZH8Zc4xWkMqNs
         oE2TeVYAVF+xIqKE5/tI3pg9MJ8bEJLd3WGPGdqP8VsbRZFLzk9fQplZNL4An5pNgLAP
         aPTuF1UyR0CDiV7Rf7hpcF4qMPLoiYFhbmLSbdUedvWyzSz493sqeakfTzsxRbYMeL1p
         R63XOhHkxapQIAebTWRG4V0tkMytS8U2yAvaEo+/W5sGLahHACkV/VUrYP597hTFPkrI
         8bDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988000; x=1797592800;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=;
        b=OtZ+XzRaxcWB3+lB6DsHAB0e2QaNFUACfYRuuNAH4tagud1azYQt2ICFQa8B1hg3/9
         JEteBowBzv5k8uqE2s8SKN0oOV8zjKP4g7xtXYoPKk3U5XOo+N/nATyYAE1E8L4QvCWr
         7XqGefdyJqxCbjlgPGBgDhXdPo4A9RND3Deif/iC8zo4qG7DCbfxLiJ9O3zpLFKOXwSJ
         Q1ZBXVSZ9PpDfD84DFUSpxoAT35565j9PZVUMyT5YTH1HuvBQNtYTCVDagLrf15ggUl3
         s7DWId6Jg7fqnV7LKb34bvNdGs6wYNnxkEhKsi5rGuP4t+Vyjo6rqvbfZTyCOlh404rF
         g3aQ==
X-Forwarded-Encrypted: i=1; AL+hErHAoxLDG31WtqEym/zazVFZTSI82bLNungJw3ZDFZU8wFzRCsDfN5PZuZbPIfYi7lHdIHqcIQF0BAD+d3Ha0jBw@lists.infradead.org
X-Gm-Message-State: APuU4Z/Tm4YVV5QEGm220QA2VfbHOlvEEn5dTeE+bLx0H0Ogs0Ls7Pe4
	nte9EXf8FF4VGW6d+RIJBMAt5NPeJyQfMb27TRef/diFgrjD8T0rQMRcG/DuUzPDrhjgTWp1Bju
	E1qqPsCcUHOFEfVN0f+plPEBcRBRquaXWcBlsP1cPoqqwg8tBiMD7p5BdaIH49g1XZLCn0n4NJO
	dHFg==
X-Gm-Gg: AZFdTZdc90I0U13EjZajpZSwCLxrpIjdfrmxoPBP3DJ1M2FgAj3ubzhA65WOoh8I/fB
	s9TN/f4hfesdG02KGUNQzFUh++T2lKw8UFQQkHT6BdqKWjN34aQlmIGjfSE8gkzeWNS9QwdNJyN
	kGp8VYflTZA0bjSPWfNZETMw3x155RyhrAb7qmcaIZ3Q0oahrRMxCYbq4wHCk3duXQ0eZn2YWSO
	hPv/gWxkjq2d/2YIQ2HIcYMsvWJCT53mjiGp7gZjfKrOcqz80XJbqOdKbtNSAUtdceZqAFAE/Wc
	YTjFFAgp4cUNiAA3QDq5tYvOY5DPXyGhuyiKz+lOm/OgIKjjco8k+ODoiQx+UxIUfBnxpX2yuO7
	nyd2Bl0v7Jgbpkk8THWBBNx+s0VFshaArHKF7aTnsyud39kWaVCXdGMQWrCb+nRY=
X-Received: by 2002:a05:622a:1923:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55e991c10c6mr41473141cf.21.1796988000058;
        Fri, 11 Dec 2026 03:20:00 -0800 (PST)
X-Received: by 2002:a05:622a:1923:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55e991c10c6mr41472881cf.21.1796987999430;
        Fri, 11 Dec 2026 03:19:59 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm4701203f8f.59.2026.12.11.03.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:19:58 -0800 (PST)
Date: Fri, 11 Dec 2026 12:19:57 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
Message-ID: <axvcXbljcgA4zy4u@lore-desk>
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
 <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xkPv41D+ShzLYTe5"
Content-Disposition: inline
In-Reply-To: <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfXwEI/0Wlwl3E2
 qQAtTe82hQ0BAAqGWRGSsBHugNqF+NUzBznGph8FqFSHIEDNcvFQ6dodXuVZb1Cg8b0LztshEVD
 pbsvGdiXgYa5K7Rv03v2rsx5ojNauT4W2piDb/os3TrfZKTb7U5Wq8NXlswd9XDEPmTm4M3d9nf
 TT3YdVZZsF+XiEgoNyyHNgPxe26Q13rihV/gWJwFWPNu32VbqMm+SFVyBq/XPUYBKFo13EOM1+R
 3qgfYP/U2/JRahcdUansLnPLzTEcx6qMTvrC5CR6hpWYyCrMD9Hc7O+EVOMGn2XG/35Bs/3ZG09
 Gkb167kIICuoNenrr1v5RdRi8xADvDWcz5xPNyaASsw1DnLpp7B+A8oYnULMjXcHz1Onpt12lnb
 0NmLc/pRkyDe6K0m7QD7XQ08+k/X2DLd/pY4QUSD1nE+xTvrE4smJUQefsTWuLz7vkqLpCRQGfL
 kN86FwmdXe8wMNGnTQA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bdc61 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fDYQC1jktOvuSN2pcpMA:9 a=CjuIK1q_8ugA:10
 a=rX6V7aOQd_lc2Vc3n4AA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Ayl7HqVKD-6r0GLta6Aglu0Ke1LnmLuD
X-Proofpoint-GUID: Ayl7HqVKD-6r0GLta6Aglu0Ke1LnmLuD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX9aidkaXNII+O
 CmtgDyttyajTl3/SNgjBRPhLpkQYQfK4Zggzsn48MtpKqK8iG/j55X7Iho07UCW2cPYnPPm+pCI
 vXgjkFEwPnbtsl13ALEZw7KBPHsU6Ac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_032002_885155_6664961E 
X-CRM114-Status: GOOD (  43.25  )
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

--xkPv41D+ShzLYTe5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 11, Maxime Chevallier wrote:
> Hi Lorenzo,
>=20
> On 12/10/26 17:48, Lorenzo Bianconi wrote:
> > The XDP TX paths program each buffer into a single TX descriptor and
> > store its length in the buffer1 length field. The width of that field,
> > and whether a second buffer is usable, depends on the descriptor type a=
nd
> > DMA mode:
> >=20
> >  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
> >  - Legacy enhanced descriptors use 13 bits in chain mode, capped at
> >    BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is sp=
lit
> >    into buffer1/buffer2, but the XDP paths never program des3 (the buff=
er2
> >    DMA address), so the DMA would read buffer2 from a stale or zero
> >    address.
> >  - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1), and
> >    ring mode has the same buffer2 problem.
> >=20
> > Neither TX path enforces these limits. Lengths that are too large are
> > silently truncated (chain mode, GMAC4/XGMAC) or misprogrammed (ring mod=
e):
> >=20
> >  - stmmac_xdp_xmit_xdpf(): an XDP_TX program can grow a frame with
> >    bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
> >    normal-descriptor limit with 4K pages and every limit with 64K pages.
> >    A devmap egress program can grow the head of a redirected frame the
> >    same way, up to the source device's frame size, after the MTU check
> >    in xdp_ok_fwd_dev() has already run.
> >  - stmmac_xdp_xmit_zc(): the length comes from the userspace XSK
> >    descriptor, which the XSK core only bounds by the UMEM chunk size
> >    (up to PAGE_SIZE).
> >=20
> > In stmmac_xdp_xmit_xdpf(), check the head and every fragment against the
> > maximum buffer length for the current descriptor setup. If one does not
> > fit, drop the frame and roll back the descriptors already programmed. On
> > GMAC4/XGMAC, also reject frames whose total length does not fit in the
> > 15-bit TDES3 packet-size field, as a defensive check.
> >=20
> > For AF_XDP zero-copy, dropping single descriptors in the TX loop would
> > desynchronize the in-order XSK completion accounting. Instead, refuse in
> > stmmac_xdp_enable_pool() any pool whose chunk size is larger than the
> > maximum buffer length. Binding then fails with -EOPNOTSUPP, for example
> > with 4K chunks on normal descriptors.
> >=20
> > Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
> > Fixes: 132c32ee5bc0 ("net: stmmac: Add TX via XDP zero-copy socket")
> > Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX si=
de")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > ---
> > Changes in v2:
> > - Add missing TX max buffer length check in AF_XDP path.
> > - Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fi=
x-v1-1-061724dd4624@oss.qualcomm.com
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 33 +++++++++++++++=
+++++---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c  | 10 +++++++
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h  |  1 +
> >  4 files changed, 44 insertions(+), 3 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index a972bee66504..d7eea0629806 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -525,6 +525,9 @@ struct dma_features {
> >  #define BUF_SIZE_4KiB 4096
> >  #define BUF_SIZE_2KiB 2048
> > =20
> > +/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/=
XGMAC) */
> > +#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
> > +
> >  /* Power Down and WOL */
> >  #define PMT_NOT_SUPPORTED 0
> >  #define PMT_SUPPORTED 1
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab..e446a289480c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct s=
tmmac_priv *priv,
> >  	return plen > len ? plen - len : 0;
> >  }
> > =20
> > +int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> > +{
> > +	if (dwmac_is_xmac(priv->plat->core_type))
> > +		return BUF_SIZE_16KiB;
> > +
> > +	if (!priv->plat->enh_desc)
> > +		return BUF_SIZE_2KiB - 1;
> > +
> > +	return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4KiB
> > +							 : BUF_SIZE_8KiB;
> > +}
>=20
> This conflicts with Chen-Yu's work, we shouldn't need to do the "- 1" thi=
ng
> anymore :
>=20
> https://lore.kernel.org/netdev/20261208145335.2357050-1-wens@kernel.org/

ack, right.

>=20
> Can you look at his work see if this works well with this current patch, =
and
> maybe rebase onto that ?

I think the two patches are not in contrast. I will repost a new version as
soon as Chen-Yu's patch is merged.

Regards,
Lorenzo

>=20
> Maxime

--xkPv41D+ShzLYTe5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvcXQAKCRA6cBh0uS2t
rPfnAP9zN1qG5Qf+7dcwlQjVsgTnp/1JBDM2DRo9darWWu67egD/Saz5QtnsjiyV
9msO7CQVhc/0Hac022YZtxU5NMLtuAM=
=M+4u
-----END PGP SIGNATURE-----

--xkPv41D+ShzLYTe5--

