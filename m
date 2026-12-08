Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D825A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 04:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1c6rzWXE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzW8YqOE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWr/N06H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=; b=1c6rzWXE3U5vet
	Ds7tZygT5ak9WbVhqKQD4iSY90yVt5P/stDcwAMYEdfjIhvubV0mUdYbJxAsT4W4opzL02OSer37l
	eKahgwf6FOJAa9rOiQohrtMxm3n9wfzaZ38XdI8VhDXXjoogwCcpat6Te0pKvGS4mFbR6Hxy2aX/D
	VftgCtfcurH5rFmAQKPgL/km0lJIQqq4wVKX+zyt6F9bEmjiBsV0H0XUIhD4ZJXocBT46thotwN7t
	1Cbh/5I7BzhWqjYvPNGh3/Ssaz2rTK9lqSDjMAbaJ+v/AzALKRNluuz1mMm/vAIVNj8fsbYab8DvY
	DzuWA35xFx4sF+Ew7h6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamXl-00000008939-0Vjz;
	Tue, 08 Dec 2026 04:11:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamXh-0000000892o-3Ndo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 04:11:07 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDY89421720
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 04:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=; b=LzW8YqOEEHYASRbK
	uX3hG0hbOBXL3fPtDHw3vqVVGTRiSVEQoKWGF47b9tPK7CUmS5Kd9oSwD1hNIdl3
	FXJJlku/2FeA4Dl3h7xY7yvFcfQQw6hsxhm9WYUdfGkgVdI647cmEKXSP4Tk1leZ
	bl1/j6MSoFuFfT9faU2l6xfOypQsrvWdkFdupEjVJt0jPW2A02o4GgivzkOCw7Kf
	nsAY8WufTTg1IwUgJAju7Z+0tD6017FAI2l7GMJJgLqSRqBY1X+tvYR8c2LAXXBu
	U03hYzF0onXjclztYpf0IcADahdhnrrf/+erans6ScbZg2GreDFmz44SoTqHeG1G
	pKBbaA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauc7nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 04:11:04 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b51464f007so54076157b3.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 20:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703064; cv=none;
        d=google.com; s=arc-20260327;
        b=aSh5iJcMNruhD0fwdCM7Y0crIkc1gcWgr3gQPFJPeoBBnu3I8+MqMGkOhA/1pzv+pY
         mXLx0ZtwoloDvW+0RGGX2VcCJCFDdVvOCKAL/RdNtl9592FCjNp0J4icOwO94yeI7nr+
         TY7BUGQBIQ2OeMpgyEU1XZrU35Cmx/TkVCNg2fl4jrt9BohvcANeiC9LnQ3F5U8wCCpb
         mpkW1huCS6xS6vrgkGb7xxvDZmy0AB4O527oAJ48goRX2n6AvmDC7mEmsi/iifSa1HgS
         eV3AkRTG0/JtRW2TeB/ZRZTtI7e168UQcA2HF+80e+Zr1RHPbd0JLu+la9CMSkqLVupk
         OC7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        fh=iDr0420NUjcfYhY88L4t6uYrj/BNCmiJPJYcJhh+2Dc=;
        b=tCq1p0KKGQl6tjANgsT051yB2OEEnZsfwHHo7RZ8+uO6kay22VbEsC78OQJ3i/gu6Z
         mbj1gyXZe3Bf/eNEHzYSabXTBhTrc6FX1i9mUFHY/m0oxt0BB8KraVMYnNsoxd9yKNvA
         fhShtX2puo9rCAETDbdU7PCEgzf+m+2JBd3BaUUlDw3cjLGwfJf5bIirylQ+5K0qpA8c
         r1oI6ltIweKEqLmJlOI+gILH87u1x4y0DjmzpAG64lznb3irknQsZl3RtboSpIe0I4r0
         MLBs7wwAGJ7sYfjN6j0cuYuNNwvhMetMC9CwcMgj20Q12xGSv160J7oktc/Wo5H1ftw+
         dbyA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796703064; x=1797307864; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=DWr/N06HONtXS2BfPOpAZ6Csxu/3CYM3t2D8fbdfJp9MKuTC7ks5Kl9Oz1BxAXTlwr
         teoTWyP26cPTvtw1Ptc8TXFsMAPolu3rOt/Mk61xBBo1KVsnP/TiC8QqggGuX25c7j98
         y8QbB0Zl+rluE7p4afhs2EJjwffHix3E1jW4ey9FR+UNLGa0Obd9d2Mg3In//d5j1b8u
         uprC5ciFt7SAAP0MxDvnX995ImnsIR4M4m8Q2xTOUVQiCcEQ2Wpq1KnRYybX1yt/GH2E
         3hVJs6LQs5NK29HAWgpca4Kxyilk3T1DAPqIoWPcjfJC982YV/lq+yWYAelDcK6Zgg24
         Kxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703064; x=1797307864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+MByiPTfsJ74Mw4wFgsAzB7yTJIL20B/MD2cXcQX0M=;
        b=Nic7ekBW4les8o6dovufTtHPJz3v2J5hejf7xjFuHW9UcLdnRCAqNcBQrBjAB0mKXe
         zoF/tXPBo4azuUqQHVGsz5Pa9RFTf3qRJ+ZwC2qxNtcFW7F3hYc8F75i9m4blQNqHpTy
         B97Mm3O2c6YngtgfkuLXB/goigmPP6w8chEY9krTWNKRu616Z3re76Q8s119ZFpXh9NQ
         pFEpKyCoCMOB+P0q6nRV6HCpBuLn+I/oZsUOaiKhCTzUKd1ldgUCtl/Z8a7uZJTXsjHe
         gJBJg8GZPQoprVg4dPU4/Ktp91ggUh+M6PIqsjoBjMW5+tKQpE/ju0JPz4LS+Ha9Xd4P
         3jaw==
X-Forwarded-Encrypted: i=1; AL+hErH+NpglbhqZWZnI3eMJJ7WIlTXGMTyhSaz0I6QBiHFiEByfeLskIoCKlF0aB9wheGN4IGDjbKwqcy56alRwdNmb@lists.infradead.org
X-Gm-Message-State: AB4q+uHHb45rDUc/91xPkivTMOTObFUo48/lW1XBPJ0JdlUUDI8fuuoz
	5C2NM/SECd/wyIRvMiIK5ZCiAfa3OukYs/ZAeXSp1P8+JFSxoVDeEKxhk3Jw4aMqra42Ai6B7n+
	hYnjMf3TqLVlRgbBIxdudhyAiS0vjkbM6DebLeaXmr0jygRlc/QzHZXWfB+phtgLhdHuQpSnY64
	LJXCFBXdIyWTogcrJPCGGgw0sxos4T4GHwuKpCF9zOpTRJ/TtdENEs
X-Gm-Gg: AZFdTZfuCDGGg4AakEsmOdcy4hFbgNgPvqt5zuyGidvk+TZmYqxBWfSrE2CGLK1Uqi0
	fPfjIVOlmg6FmZkJyIoTYRUY5mdPfntTsYDT2xQmUFZHZ7ShKyq8UU6ovUSFZUuKdiDFgrU2yAF
	qs9Hanp1uej1+aJXvxQaBztC0Ls6Lgi5bLEop/ocjcxZkM5kM11qL4jHTv5w==
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67f7949c843mr5140037d50.150.1796703063794;
        Mon, 07 Dec 2026 20:11:03 -0800 (PST)
X-Received: by 2002:a05:690e:130e:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-67f7949c843mr5140023d50.150.1796703063313; Mon, 07 Dec 2026
 20:11:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <axbD9gec_j6knHb_@lore-desk>
In-Reply-To: <axbD9gec_j6knHb_@lore-desk>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:10:51 +0800
X-Gm-Features: Aa3M54oyOQJDyHXbshPF9Wdmc_ud-3ipAzXqR019CAb6g7YEXxNT5xN06gA5R6w
Message-ID: <CAPTcHHTfjiNx=x-Hn5hXbXFW=zuxSO7MFWvL43EtKfds-F5Jgg@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfX7rrtNi7ZIMEt
 z33kCDus+7Rka7ZWO8YpYwOWwRnGUEUFdeowV21Mr9QHPspZ1lhIL9TDj2bMWTspgaMmFYvOTPQ
 /6qo28nBm+X2aGZvuMANPaVRIoTvnSA=
X-Proofpoint-ORIG-GUID: d78mnmfoJjy574a90uX_g3CYv3SgrZ-A
X-Proofpoint-GUID: d78mnmfoJjy574a90uX_g3CYv3SgrZ-A
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b178358 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=YAqFtbywuRMMUFZUByIA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNiBTYWx0ZWRfXzRAK5kmTWUt6
 KPmN9N3zbdjRF+8ppUGP/iTn9V+Rl2+YhedZoymqDAKl8uUq/ADqMi89moTUrUYOf+Tkmb5NVPF
 U0vVxmZjN8jESGTrE+IcRNlW1DpBAC3znU/TOUAI8SbU4l0mKDor+dy5J1GX6TSDIvXYi/SVxON
 9e6oOGp8SI+/L6X9jYw6SiDiYoi7kDFusIIm3HZhqaFzTZSZBLiSgP9Hld04G/IwJthFVzIyAm/
 5ktuJ9LIKtp56ksRQA9CasY5P6NH/K6vqUxy5dGM/5viEwoMIJ+Eg6UWteJTACweAoIA8mTt4NU
 nc4tOrw/6ULiEP39hBzA9/qGeLgLMODV+QuZZtkMnmLMzEV7bL6xy124IvleSKD+QjZROKjFjKC
 bkKR4OlzGr5U8bZvEfraUEJj6LOx5LMm4qMVG/haN1iTTCoMl9zFBdzNw8Wsww/hzwtrwDSUsmR
 H+7IIDkh2CW268SWXIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201105_993734_66B5444E 
X-CRM114-Status: GOOD (  34.59  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:34=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> > MAC fault HW interrupt is enabled by default at power-on. Stale status
> > accumulated during boot asserts the HW interrupt line before the handle=
r
> > is registered. When the safety IRQ is registered in stmmac_open() on
> > ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfi=
g
> > is preempted continuously, leading to RCU stalls and a watchdog crash.
> >
> > Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
> > enables and drain stale status registers when called with a zeroed
> > safety_cfg. Add such a call at the end of stmmac_hw_setup() before
> > request_irq(). When called with NULL (existing call in
> > stmmac_safety_feat_configuration() after request_irq), skip
> > disable/drain and re-enable all features directly.
> >
> > Rework stmmac_safety_feat_configuration() to support both HW fault
> > interrupt enable and disable. Disable the fault HW interrupt before
> > registering the safety IRQ and enable it back after link UP.
> >
> > Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety=
 IRQ")
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
> >  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++=
++++----
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
> >  3 files changed, 115 insertions(+), 28 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b..b9c185c3bbbf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -278,6 +278,7 @@
> >  #define XGMAC_MEUIS                  BIT(1)
> >  #define XGMAC_MECIS                  BIT(0)
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322..38de6ff94439 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> > +     /* all_safety_feats is used when safety_cfg is NULL (enable every=
thing) */
> > +     struct stmmac_safety_feature_cfg all_safety_feats =3D {
> > +             .tsoee =3D 1,
> > +             .mrxpee =3D 1,
> > +             .mestee =3D 1,
> > +             .mrxee =3D 1,
> > +             .mtxee =3D 1,
> > +             .epsi =3D 1,
> > +             .edpp =3D 1,
> > +             .prtyen =3D 1,
> > +             .tmouten =3D 1,
> > +     };
> >       u32 value;
> >
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     /* 1. Enable Safety Features */
> > +     if (safety_cfg) {
> > +             /* 1. Mask all safety interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +             value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +             writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +             value |=3D XGMAC_DPP_DISABLE;
> > +             writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +
> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> in dwxgmac3_handle_mac_err(), in order to clear XGMAC_MAC_DPP_FSM_INT_STA=
TUS,
> we do read() and then write the reg. Is it necessary even here?
>
For Nord, no need to write, MAC_DPP_FSM_INT_STATUS is Clear on Read.
But actually this is determined by MAC_CSR_SW_CTRL:RCWE(Register Clear
on Write 1 Enable)
RCWE is 0 for Nord. I think the more proper way is to check the RCWE
and do the clear accordingly rather than blindly choose one regardless
of the RCWE, how do you think?

> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
>
> should we add this kind of check even for GMAC4/DWMAC5?
I think it is fine to add, but not mandotary, because in
GMAC4/DWMAC5(dwmac5_safety_feat_config), in case of the  input
parameter safety_feat_cfg is not NULL, it will check each config and
set the enabled ones only to the safety control related registers:
MTL_ECC_CONTROL
MAC_FSM_CONTROL
MTL_DPP_CONTROL

The benefit of adding this kind of check is you can return early if
you pass non-empty safety_feat_cfg but without set any error check
config intentially.
As this fix is just for XGMAC, I prefer not to touch GMAC4/DWMAC5 logic.

>
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> > +
> > +     /* 3. Enable ECC control */
> >       writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable E=
rror */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >
> >       /* 0x4: Only ECC Protection for External Memory feature is
> > @@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> >
> > -     /* 5. Enable Data Path Parity Protection */
> > +     /* 7. Enable Data Path Parity Protection */
> >       value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > -     /* already enabled by default, explicit enable it again */
> > -     value &=3D ~XGMAC_DPP_DISABLE;
> > +     if (safety_cfg->edpp)
> > +             value &=3D ~XGMAC_DPP_DISABLE;
> >       writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
> >
> >       return 0;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73..86e022cdf6ec 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, =
bool en)
> > +{
> > +     if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> > +             if (en)
> > +                     enable_irq(priv->sfty_irq);
> > +             else
> > +                     disable_irq(priv->sfty_irq);
> > +     }
> > +}
> > +
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_info(priv->dev, "Enabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     netdev_info(priv->dev, "Disabling Safety Features=
\n");
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > +     }
> > +}
> > +
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +     stmmac_safety_irq_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
>
> I guess this can run concurrently (without RTNL) with __stmmac_open() and=
 we can call
> enable_irq() before running request_irq(). Agree?
>
> Regards,
> Lorenzo
Actually this race also reported by patchwise, just from code point of
view, if mac_link_up is been called before stmmac_open firstly called,
enable before request will happen, but from actually ethernet boot
sequence, this is not possible, the mac_link_up can only be fired
after phylink_start, the first phylink_start is called in stmmac_open
after request_irq. So enable_irq() in mac_link_up() can't race with
request_irq().

Best Regards,
Hongmei Xu

>
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
> >
> >  static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
> > @@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmm=
ac_priv *priv)
> >               stmmac_mac_config_rss(priv);
> >  }
> >
> > -static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
> > -{
> > -     if (priv->dma_cap.asp) {
> > -             netdev_info(priv->dev, "Enabling Safety Features\n");
> > -             stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_c=
ap.asp,
> > -                                       priv->plat->safety_feat_cfg);
> > -     } else {
> > -             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > -     }
> > -}
> > -
> >  /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based schedulin=
g for
> >   * channels on which the TSO feature is enabled." If we have a skb for=
 a
> >   * channel which has TBS enabled, fall back to software GSO.
> > @@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       /* Request the Safety Feature Correctible Error line in
> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
> >
> >       return 0;
> >
> > --
> > 2.34.1
> >
> >

