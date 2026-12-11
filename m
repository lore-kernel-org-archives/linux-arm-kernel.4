Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CE5606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y38ah5te;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oqm/WYM8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NVXg+ovT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=; b=y38ah5tebTfr03fhwhF28OmGU2
	NuHlzBsZ0Pd7Op1kEbPNiCP0XT9G4K+V7lgfBojde4H4aOKlW+/uVOzJ69y0322t1GRtOaPrI4G0E
	f1QY3BBzaCP6MBHIyKJunP9AMdGhGsaYdA6u+NMJuso8abXJX4FpmQTDh3rU37AL434GA0U+Z8SmV
	DlMUpmtsBZbRWCc2a4LbfnDe61MRZqWPvAg3v2AcDfv9h9Pmbfrhg6fT/tAHOQe9ceJVCvlIQ7FpO
	YcJtoWmQYlT5uvbpiOAacaMRHz0JgCawXQsZuCUQboST/ivoCUnQxlE6fr5G8jVpa4EXXdp8Pqr/H
	YOnU8ZmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvsh-000000002jE-1G8U;
	Fri, 11 Dec 2026 08:21:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvse-000000002ib-1F6Z
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:21:30 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6KCXp1135197
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:21:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/tI3LiVS57xaRV44wAI/km
	3yKJ7s7dQtDkCaWUUF7UQ=; b=Oqm/WYM8I/dDVadSFQSGAK3o7o3gmxtKiDCQaB
	yDggR7CfHd7vSVsbwTOPcgAfej9ZjIOaGIcaPhfsNQlwSG71Co+AuIqRjCnEaYGe
	vHTm+ByHGnjW+yWbRWZe41E0VZ07Ja+YyMZvwQUZSwd66bssknV594u/F8slZytw
	CA2rTTEYoTdDDGBTqMUUdf/7/lQZ4YbpFmhPtQ4K7SI4BsmP8rm4KgxO0YnF7wAg
	g/tpOBIQx6r18sg8oeFkwmhG2QyZJy4GdMh8x385+IsnEqLoP9NmVB9saPL2sR8y
	tdREzogpm91Ce+tR21RGoVInabUZI1yETnzSZVwcymEjLh+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0ddk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:21:27 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso434903b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977287; x=1797582087; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=;
        b=NVXg+ovTPFMpPhG9fAE91IIH4KEd27cGjO70xEbiR/7fGoGBBsfuIH+945g0cLjyY+
         RBevQTKD1KtOHdboXNLcYjxmCkPJaBACKXEleeCv0x0ZjDhu6txRxqN+oCfUP65DXVZf
         eFvml0WOpWRHc+qDEs4ta91v+ELzjXLtxPRxCmpq9/eX6hmZKOIEb9Kw3U34BL6rD7tW
         q+OHnF8sDv+4Ki7/yABoWWYBMzpXgPcauzQvgnwFwT3DoBm6PyJ43dLJz+2EXBn1Lwan
         B5ykQzyM76xwzcU/R5lfb2x2CdbIr1xWj43YkpuPUSEvdXnOixLgl948AcfS6UnpoIo4
         5sxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977287; x=1797582087;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/tI3LiVS57xaRV44wAI/km3yKJ7s7dQtDkCaWUUF7UQ=;
        b=K/JBRSRs7QaR3+I/6Y4KP5tyUIrdr6hQsPsYQYrQ1kY+plh6IEbPE5GGbnT5eoYrg6
         eeaenQ2mupQOuZAHF97OMyXNTRUticvf35PM8emIPvopMSW/RciuCyCWyUq14UTRQKy+
         v0XmvwThelkSQqzzKpMuU2AcLxIWmnWyiZEgNoDy/pm07f6wjJUbxP8RIOwQ08/vmrJA
         KyxnLExsy2lcnF2Sns3MKpWRkW097hAcB0cbMXX/sgH+uUt1gyb0QDMVrkZwl8czzB8Z
         CVvcVV1wEOFpH/t/zu9GHmUMZNBGXKIfG613rNeHmrbsey/wlR73fljw7QqC2Ve4FKp4
         nthA==
X-Forwarded-Encrypted: i=1; AL+hErFhLrAzvzItqlEUAF2UoToYodU2ZNht1Yy9CEtX2IVcSzcXRIrGwR/3LKMFzhznnJ2C1JKfwIV3Wjh78rKTy+PB@lists.infradead.org
X-Gm-Message-State: AB4q+uGTz/cHf7MuaZSMbG3rKtXCMrGIw21DhqCtTVRtdp1ab8Hs0pUx
	MkVp4MBJVV1dDHr5wtqT3GPHZ1Xp/ANH3ucx45dRgL9YjrE9dFsQEBs5zCm3Zxd6nOa/dF8e+9B
	3MVFBZOPhQLV/Yal1k7RuiC7otCAXo8YbmUwYUVe7/VOoYtlCj/pjRPI03rnv/FARU7SGytGFnY
	++Lg==
X-Gm-Gg: AZFdTZey7ODHAHMLrz3kntz+SJceS7N1GZz0aJEG7kROgNlsEjxOhgz0Dle3yZ4zHON
	0XQeIc9eSRtN1yYWLbaxLq4zuYyVtgO6UmqbKHhxjB00z/hLPNKe/zsQlN9G9eYdg6VVM3kLXKm
	8zkGElA5udLwPWED8vTjkVksODMn3OxTAz8jDY/HhmfagsyFnP771e1OpFFVGDqNfIMJSj+LrIl
	cHKSvDxFRG2Q3O9F4ljgvjIl+bkVmxCFndkiOt/LPn1cEvE0GA+XaOOFToNU0kaPEMC15IEnei2
	hSbHiBAVuIHtfx/fiQmblS10MaaCvTvZZqnhg1bd1KVNa79Xm1j3B7ndatL0WoAYAVCAdDGUbFf
	1PRZoHJoj8E9hFC7WaJAp79ftdThph58g5YFLLXLQaPw3NtGkDzK2ICLRGWV5M1UUV6lNdlujMw
	iwP99CaA==
X-Received: by 2002:a17:90b:380f:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b8c2f2709fmr622896a91.10.1796977286427;
        Fri, 11 Dec 2026 00:21:26 -0800 (PST)
X-Received: by 2002:a17:90b:380f:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b8c2f2709fmr622859a91.10.1796977285728;
        Fri, 11 Dec 2026 00:21:25 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v3 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Fri, 11 Dec 2026 16:21:11 +0800
Message-Id: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHeyG2sC/23NTQ6CMBAF4KuYri3pnwiuvIcxBspUaoRqWxoJ4
 e6W6gITNy+Zl5lvJuTAanDosJmQhaCdNn0c+HaDZFv1V8C6iTNihOU0BnaVAj9elH5hrmrCaU3
 UrihRPHhYiHXCTqgHj86f0g31DaRfmGWt1c4bO6aXgablr75f64FigpUqoJGMKyHk0TiXPYfqL
 k3XZTGSH9haKH8EFgUhKCtoCU0O6o8wz/MbChb2FwQBAAA=
X-Change-ID: 20261202-safety_fix-3fb031b0f589
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=5169;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=wblUHdic0Fh1GoNJWBppkLTyHLHLxe8v9bHKxzvHGtE=;
 b=0b332E7OFqGbe9Eav2+idiw4HH5Ks00GuZVg60b11dh5jD2C2jilu1pvtHtY30XmkPiBdCbWt
 ut6czNlwA12AAH/qsh2k5Zvqp+uwY8nv2+0yYTzxFgorA9utp69aGqp
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX8o6YA+6Gt/15
 VVDVl4gg5tQlgVo+Cyl/xoA3LfxzeV0OqvJUakgWnTL6ls/MCUvfntBVgnGaq819tc376wk2PQq
 gVxSG9pcLHnlwFgrLYBIfQf6ea0MVQE=
X-Proofpoint-ORIG-GUID: vwdZVVMKZyTwLIdPbS3NDXAD2lSs-99L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX3MyZ6SLPKuCV
 2CEAhikcmL9RFXfHJMe+CS9GrwNbfbKuwutkczNID0xoQwimGd17uHu/57thiuTqZN+02Y8lSDV
 YoobOW6HLz1fpYFZ1C9XiUVYMB3kDBavMmNtmk3SIp6Kk65tpdUvh/RiT1JZM+nnt0/TjJHNMoP
 1yJUJVvyUkeL6zxEplMZQ5tN09JZGkuPIxsD7fsBHIoh7RkDNmqkmhCN+H2WYz/oDJeYCYRy1Vy
 GElbxiXuiAsx4JKsld8s+LBhyruBpQNelkr9On2ssVtxqNUGPMAs+t5OKTFtqANPuqaXpD2xGvL
 6DvqS8f8L7Ml0pQUbgVpHzl2U3377TwsS5ciAJw4BM5qch78YDPIbH432hQiFv0ZIfVRf0WpvqD
 VUrW6VLqaObUYSobbEWg7IvdsQAg9wJE6tals9Aq3Zx32OB3+lTHIq6vEXNqLPjc+d+W95lttxD
 D80v5OMnEADjgL53+ZQ==
X-Proofpoint-GUID: vwdZVVMKZyTwLIdPbS3NDXAD2lSs-99L
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bb287 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=J1Y8HTJGAAAA:8
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=meVymXHHAAAA:8 a=PHq6YzTAAAAA:8 a=COk6AnOGAAAA:8 a=phlkwaE_AAAA:8
 a=JfrnYn6hAAAA:8 a=98GRDTgOW1eaCSEXrjUA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=2JgSa4NbpEOStq-L5dxp:22
 a=ZKzU8r6zoKMcqsNulkmm:22 a=TjNXssC_j7lpFel5tvFf:22 a=uKTQOUHymn4LaG7oTSIC:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_002128_346880_8383FE87 
X-CRM114-Status: GOOD (  19.51  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains 2 patches, both fixing regressions introduced by commit
5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ"), which
added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a functional
safety error, stmmac_reset_subtask() performs dev_close()/dev_open(). During
dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open() calls
stmmac_reset() shortly after serdes_powerup(), the external PHY has not yet
recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the DMA
soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
TX-to-RX loopback before each DMA reset, providing an internal clock reference
independent of the external PHY. The loopback is cleared on subsequent link
start via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, and re-enables them after link is established.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v3:
- Update commit message for both patches with detail changes
- Add disable and drain logic for dwmac5_safety_feat_config()
- Add XGMAC_DCEIE back
- Add a IRQ-safe spinlock to serializing safety status registers
  accessing to avoid race between draining and hwirq safety reading
- Move safety config call before phylink_start() to avoid safety being
  re-enabled before IRQ registration.
- Link to v2: https://patch.msgid.link/20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com

Changes in v2:
- Rebase onto net incorporating commit ed3135d0881a ("net: stmmac: program
  the FSM timeout timer") and 9c9863f9b9f1 ("net: stmmac: re-enable on-chip
  parity checkers for XGMAC ASP 0x2")
- Change in patch 1:
  1. Call stmmac_do_callback() directly in qcom_ethqos_dma_reset() instead of
     dereferencing priv->hw->dma->reset
  2. Remove plat_dat->core_type check before assigning the fix_soc_reset
     callback
- Change in patch 2:
  1. Change error status clear to be based on RCWE
  2. Add mrxfee field to struct stmmac_safety_feature_cfg and guard
     XGMAC_RXFCEIE enable on mrxfee
  3. Disable MTL_ECC_CONTROL in the XGMAC safety disable path
  4. Enable MTL_ECC_CONTROL based on safety_cfg settings in the XGMAC safety
     enable path
  5. Add early return in dwmac4 safety config when safety_feat_cfg is non-NULL
     but all-zero
  6. Remove stmmac_safety_irq_configuration(); HW-level FuSa interrupt masking
     ensures no spurious IRQ fires before requesting irq
  7. Check asp in xgmac safety disable path, skip DPP/FSM settings if
     asp = 0x4 to align with enable path
- Link to v1: https://patch.msgid.link/20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com

To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Clark Williams <clrkwllms@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
To: Russell King <linux@armlinux.org.uk>
To: Serge Semin <fancer.lancer@gmail.com>
To: Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rt-devel@lists.linux.dev

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  17 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  36 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 119 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  68 ++++++++----
 include/linux/stmmac.h                             |   1 +
 7 files changed, 212 insertions(+), 41 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


