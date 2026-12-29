Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2BB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eWpzvc11;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pdtvrpaS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZP/R/kx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2dwjQwcgyuPma7HbW/57Fl7HFQyZWKht66/atMuZXtw=; b=eWpzvc11VI9eHC
	D0gptUWNNoBuVbqqPgGEQbpxxy/O905v30A+0NziY5Xk2/+NqXIjo396HdrBd+7UDxxLWfuYJiowd
	yl/KPoBm+nT2urVj6OAbw66hXScGc7A5JKMCHCY0Y6Voea3Zxx9jlRs3Ruo0jjwcEzlr2HyLcwy4J
	M2hG+uN4vryR6gMWd0plHvee1FaPU/z9pfxyknTu75DvrPWa9AS7Yx62DMuSJQPpXp2DSX9GpuKHU
	28DOSCvOZIgjubckF5Kr8O1+Zg4j59eu6dEaFiHHCBgA6yiTuZMicjrttOF44dWr5gRToFnXpBtR+
	205f3FVwOgwMUC+oKhFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqh-00000003YYN-1udH;
	Tue, 29 Dec 2026 07:42:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRqa-00000003YW2-3gqh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:42:18 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mGVx4124546
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2dwjQwcgyuPma7HbW/57Fl7HFQyZWKht66/atMuZXtw=; b=pdtvrpaSeEYklwzQ
	o53sOy2efHcJiylPWmjnEiw6+sp3jcerY6qkhVPLH1YTDLCU9Bt+h31NWYXwxBGM
	NR9PyC9BmUPxoWKi1pVDEdFREPql5GlB0HSjF8W2+M3iibjjc586G4LBEP7MnzsM
	4fbtipPvnSHLdFh8dr8oZfqzog6wJHVI6jEt0f6uRcWu4W3yfUCUHFIQBreu3wAb
	ONPhQ1MBZ43hwfNhq5U+ay297x3k5BJv5SZ8Ld4bx0csF7KFAUxvrQe3Bj4rWQyD
	ZI2R8DPoBh1wBxvGi6M/MQAYVwZukneSIs42+ytJtrklACSfvi+jjfkxoJAu8pDT
	hau6MQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58hwfn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:42:16 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f238eedbceso5076159b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798530136; x=1799134936; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dwjQwcgyuPma7HbW/57Fl7HFQyZWKht66/atMuZXtw=;
        b=fZP/R/kx1ZnaDa+7QkfyteX1UljQxmie7Alo1tH24VSzMNGmjhSsEPx4IJWq0VsayJ
         Q6Mo3JTFuMCQcFhqoLfBD4kaza/Ucc3f7WZm33HMXIQoLXJ0zp+NQ3p+nPRuVpQf16Yt
         FJ2YJ36iSNOhOf7W2U0Yt51+9urrG2a1QMdyVjSid1G9Abgujuua39EULyfmyvRTb91S
         Ay5LyQwDoArEBo6+m0LXfZ+dYXocBrI3IbaCZWjbPKoA4DKYqyJEr7+PfO0C2jqhBzaP
         E//RfFfQtGfTKMwzxwOZEfhGLPaebm7Ji0O3DwVQ8jvcIutxM2gvXZbUExc5wNG2QEL8
         r2Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530136; x=1799134936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dwjQwcgyuPma7HbW/57Fl7HFQyZWKht66/atMuZXtw=;
        b=kSxgmkOH1YnvpeIxHdsHFU4H3t11GiWd+IeMlDe+5EdIY+peAU8mbUVPAJ0ZM8jhID
         EKTRrzNiA2eoaKAFvtF1Cn91fv/yoRw9ttCje+8LM7r8o136h3842i/T5FYzV60texC7
         +bfLY5zZTJi0sBx6TkIZ/SgqJdARfrATESNG8Dp6hotsIoE4bRLFKt2TqChwnY5o1MIB
         NAPe2SPSgEE5rnHPGorK527J/ILjp+6h/YZb/yf/pTaz4ia/tiQ0UrDtAWVDewvkOYoa
         Ir9hL25K2QzHLM+2MmbU80SIh2g3VcaNq8FdA++S/rPtjiaYZHcOFYjI0QaLKo2YlTbj
         X3OQ==
X-Forwarded-Encrypted: i=1; AL+hErHfTZTcC/bIQOudNP7F/gGSA9rehlpvApN1gd58XCg4kXP3fwgTk/a6lPZeiWnH9EjNoxL8rwQShShMHgZGtwKH@lists.infradead.org
X-Gm-Message-State: AB4q+uEdvuOD4wf+HbB3F7IwFTxphExoE3SOaQ4D7Yll4HPZ4YN3n1ml
	QO8iayB30dtpCGH3hHpjOfuUQnuDQwqUbvnsAQUX9KamfDjZaVN2cmcwiwlitBWyOdAbzUYkqh5
	QHzB4OZQzYSNcaA0aVDEdijAFR1UWwe3T1jmeVT8W/ZJH3GTs7UBF4Cs0keQ2sEiDGzq8eUBMso
	WhngyIK1ggpvijVRM=
X-Gm-Gg: AZFdTZfFs2iMAGinRBYGRsqF7B0VF3GBZEAqbf+CFeK8v3ZKOs1WU8V8Lph8C6fvo7r
	s7Y/IzyLaw1/QWnUZ7s6ve8NsE7r3cekd0ZJGtKcQ075/FNT7XDaFbbCZqjwlBp5hvZlxVtCfuB
	lALd2/8FwyQ6bSqY5aHiNxZ2mlBrToMX0KuRUvwA5br79nqVecXC9DWby6hjzYf+BTNIpQopzaR
	LNd6VW/RLJaHyuEnJ4GyBZYCPUX26MSjW8CqY62Zsp7tpxR7wLXpe7U2NeH30ZiqcBbw7SKvxgU
	VTVAdqcdqiRXmBwtJSWCb5Xm67tz3DtX0WAfnor5MrQe+U/7AFstLi1B1+/S6L5va1gyIp1+7J8
	iF5n02+kyIJHHSNAH32DvF3AKNDDvl7EYjzV4z+h7BWwz2l/l/ZWSO5dMIY7+Ru+LFquWQEfmBP
	VLG/OHopl7mB/ikvFj
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr18883654b3a.54.1798530135463;
        Mon, 28 Dec 2026 23:42:15 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr18883637b3a.54.1798530134955;
        Mon, 28 Dec 2026 23:42:14 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm22274831b3a.44.2026.12.28.23.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:42:14 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:41:48 +0800
Subject: [PATCH net v10 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-stmmac-safety-fixes-v10-2-c83c5d9a2db0@oss.qualcomm.com>
References: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac-safety-fixes-v10-0-c83c5d9a2db0@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Wong Vee Khee <vee.khee.wong@linux.intel.com>,
        Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530110; l=13485;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=5kxBXQ7iXWbu7VnWAC/N4K2Sti36QtBxIiVCd5LllOw=;
 b=dkDaIo1U4t1lB+jqUoNyMxrKZqPs/5Yg4yspzufd17mWkWuncw52tvPjhEG+8iH2k2MUly1B4
 9g1Ml4mT/h4A1Fw9rEPFlYFKSz28axqBBXFf+6lr3zgqV4wBEDKMkAA
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: t-PNt0-3k4w7ZRUID3Wlr0Y8BNjAIV3f
X-Proofpoint-ORIG-GUID: t-PNt0-3k4w7ZRUID3Wlr0Y8BNjAIV3f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX3oCrh6KmNikw
 OakOuphXku4IBhupsiW/RigN2n+H6RVu8/geuStqGe/gr6SzW5mS9ojNhaaiCFSB5qttv80qvOy
 5YVEzLx+mmDJ4nlwbBdZHqJ/ydrWzS6polv+Ke0Q40VdOQJx/b2qh55+NaTJKM0R6XJ21RbW0F6
 DGE7iWqpYHvtnSUB5fDktnW/gbPtz0rX9DSv+amdHeZREjLDUSy0htAvdi+nS6on0kBKwuge6LZ
 6Elzq4Xq07vfYNTbYgo5y9m49YvRccmsCLBQAhx6agIIPSqtuu1wCcyAofqkVomyWtxUeM8AD2N
 3T8DAeHbK5Y+kZ9Ic1vGHb8QLdt8Mo0Cq4KwsQ94ITZ5Y06DZJ7kF8PCFOT/pVtCmo7qNTV2j+W
 mhV3F6Szp+htdCkYzS1RktscCGr5Li+DhX/KFPahCC5qpkxImhA9f0n4tgCADQhfS+uyvrfH6uO
 JpEs6rRtBS1PSZL7O0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfXw4o+duZaN7Sm
 oW4+rnL4aGt220WIh5NLP9ENdnDSXFrEiba1R/3/Ks+fMIA3v5B/LS1ruQm0aPTrJIqeCgxlyX3
 fHa44PN0xlb2jIfDcyQD+RgaVnOHCSk=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b336458 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=DVND4PpwgnGW2wd5sOsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_234216_936437_93D7514D 
X-CRM114-Status: GOOD (  25.27  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FuSa checkers and their interrupts are enabled by default at
power-on, and stale status accumulated during boot asserts the safety
IRQ line before the handler is registered. When stmmac_open() requests
the safety IRQ, it fires immediately. Draining the status once is not
enough: until the link is up, the checkers keep reporting new errors.
Each uncorrectable error goes through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open(), which brings the link
down again, so the IRQ keeps firing while stmmac_open() is still
running. On PREEMPT_RT systems, ifconfig is preempted continuously,
leading to RCU stalls and a watchdog crash.

Keep the checkers and their interrupts disabled until the link is up:

 - Rework stmmac_safety_feat_configuration() to take a bool. Call it
   with false in stmmac_hw_setup(), before the safety IRQ is requested,
   with true in stmmac_mac_link_up(), and with false again in
   stmmac_mac_link_down().
 - In dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config(),
   when called with a non-NULL cfg, first disable the checkers
   (MTL_ECC_CONTROL, FSM parity/timeout, DPP, and CSR parity on XGMAC)
   and the ECC interrupt enables, then drain the status registers. The
   interrupt enables only gate correctable ECC errors; uncorrectable
   ECC, DPP and FSM errors can only be silenced by disabling the
   checkers. An all-zero cfg returns after this step. Otherwise the
   enable path runs as before.
 - In __stmmac_open(), call phylink_start() and stmmac_vlan_restore()
   after stmmac_request_irq(), so the link cannot come up and re-enable
   the checkers before the safety IRQ handler is registered. Drop the
   now unbalanced phylink_stop() on the irq_error path.
 - Lower the enable/disable messages to netdev_dbg(), as they are now
   printed on every link change.

On dwmac5, a safety_feat_cfg field of 0 now means "disabled" rather
than "leave the reset value untouched", which matches the intent of
commit 5ac712dcdfef ("net: stmmac: enable platform specific safety
features").

stmmac_xdp_set_prog() can also hit the same storm. When an XDP
program is attached or detached on a running interface,
stmmac_xdp_release() frees the safety IRQ with the safety sources still
enabled, and stmmac_xdp_open() requests it again without masking or
draining them first. This path predates this series and is not covered
by this patch.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 +++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  7 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 ++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 63 +++++++++++++---------
 4 files changed, 128 insertions(+), 32 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index 1d1a36930ddf..ae2f4ffb0654 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -204,8 +204,41 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!memchr_inv(safety_feat_cfg, 0, sizeof(*safety_feat_cfg)))
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 0107c15e1d39..331f5eb92ed4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -279,6 +279,13 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 7f94b92125c3..e1243bb0556b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -856,10 +856,53 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		value = readl(ioaddr + XGMAC_MTL_ECC_CONTROL);
+		value |= XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+			 XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+			 XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+			 XGMAC_MTL_ECC_CONTROL_RXFED;
+		writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP and CSR Parity */
+		if (asp != 0x4) {
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
+			value &= ~XGMAC_CPEN;
+			writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!memchr_inv(safety_cfg, 0, sizeof(*safety_cfg)))
+			return 0;
+	}
+
+	/* 3. Enable Safety Features */
 	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
 	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
@@ -867,7 +910,7 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
 	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
@@ -879,7 +922,7 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
 	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
 	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
@@ -899,12 +942,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable CSR Parity Protection */
+	/* 7. Enable CSR Parity Protection */
 	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
 	value |= XGMAC_CPEN; /* CSR Parity Feature */
 	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
 
-	/* 6. Enable Data Path Parity Protection */
+	/* 8. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
 	/* already enabled by default, explicit enable it again */
 	value &= ~XGMAC_DPP_DISABLE;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 725479c0fdc6..77468002d6e0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1085,12 +1085,40 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	unsigned int csr_clk_mhz = 0;
+
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			if (priv->plat->stmmac_clk)
+				csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
+						  1000000;
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg,
+						  csr_clk_mhz);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg, csr_clk_mhz);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
 	stmmac_mac_set(priv, priv->ioaddr, false);
+
+	stmmac_safety_feat_configuration(priv, false);
+
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
 
@@ -1190,6 +1218,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 				   phy_modes(interface), speed, ERR_PTR(ret));
 	}
 
+	stmmac_safety_feat_configuration(priv, true);
+
 	stmmac_mac_set(priv, priv->ioaddr, true);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, true);
@@ -3712,23 +3742,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	unsigned int csr_clk_mhz = 0;
-
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		if (priv->plat->stmmac_clk)
-			csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
-				      1000000;
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg,
-					  csr_clk_mhz);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3798,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			goto clk_unblock;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (priv->hw->rx_csum && !ret) {
@@ -4301,14 +4316,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4316,8 +4331,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)

-- 
2.34.1


