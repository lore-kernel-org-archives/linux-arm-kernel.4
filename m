Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F21606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NiM5soX3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ifAlS9pb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Euvyrpr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=; b=NiM5soX3G/fN8E
	ns4I/Fr1Fke29vRlNcfVfiCIy/I9jx5uFM9LOkxxjW0MI5f1h94WhnOe82rstp/vqdBCDgbR7Jxg3
	7wW5tMVKOn9UnrI5d7mjvzDFdLJs2Ja++YLvLvI6xqyip6kvd7k78bxyCinDTAy6caXYXetkwbP74
	tAATjTWUAJ/52oonzuTMVe3bs0bzfqbgr+2WgzKidJqbifjzgBMhhW+O5oHZOT1STvI2XzxRAjH2O
	aoqYkRnL8FgR4SvTOGe0gYMyQeB25uNB6+F2o/hwejjoqAwh60mtJUQfk6Sulx+8GLX428Q1w/YEK
	AXjulMcEcqU49Lp3m9Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGv-00000003pYK-3AFU;
	Tue, 29 Dec 2026 11:21:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGl-00000003pTd-08SL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:21:34 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kuZP1539334
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=; b=ifAlS9pb2nIfi24u
	AELOCGw9MRDuTXPqV0MLV9VxqGM4XKpZdgIi52Nl+psxYQ34Gb4+/NO/XxKhgFXu
	uzTQyNNp9SGgZaezVnAUY1MNbJpOnZ2u4dIqrCNho8i9DVwqEkNXt2aRTd350Phr
	C8PSNmQwNZR4PndNJxs9K40QWupL0eKihCuL0aHipzatuH1j2+xqTlYD1Jx+VW6O
	q6kqOe3/4VmHRJ4ZyUnBQScNqUZM28SqadJL504R4M1gmCwKJewGhPLKQMg0vd2C
	GLS0nsE1Gg8stt9aA/aqJN33qwyw52IzVSdlmVGIRjM89CjW1ZuKED1nYY68zj/Y
	RegybA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2qw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f586c53ab6so60763605ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543290; x=1799148090; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=;
        b=Euvyrpr0D+BgbEEgy7YnFJpQacYJTCP1voNNbwo1n78IaPmnrrAN0ah8GcsSw6oNqi
         FE0GKi1fmWHIIlU4YG7c8HsGLkIXyYqgLD/MDcvcqIb5E9V6+2u8jrN8ewMoSIfJyTuD
         FS48UWJBmjy08Oj5e9IgOf68MRyiv2LW1nhMV9AvlvmQ39CAJBH8/b6NxgrsMN63Zv5w
         6Ob6MZs/UBwA+kQ6vmkzLSilrrnf27kuXq/vGKUa5Te0qeNntuhChwvk+tRvzsF2xEvh
         NoOiaE0VYbX/h+ElKF5R6/5vuSCf1XAIw+74/7I2h6UUXDWpLE6a1ZEZ+OeQR5xWpLi6
         1B5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543290; x=1799148090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0apYsn0dtiv9ALfk1qpiRh2KSYyspTxoaPLXrRy0e6c=;
        b=Rs1QJQGGXRPWddWlHTlO4hbK+zl64r44jPThTI7KDM0X9HqbuZoYtA5lsmXnMUylmo
         tkGs0oQDSoeP+iibhf97h+Lm82zPI6+29gV9ZL7pPx9YWUg25tXiAIPHEM9Zh9GH4SoC
         ro5WxqLMFR024Xd5y4LCqw7Tlmew7FJL9mu7XxR/TEOTzuWcsCfJXPPzi0Bc1/Mq4TM6
         yuMZlqbUEOYmdkUDWJ0ei7MOpI36LOUwYzyKyWptXqx7k7vSoi7hkU3C0SyV3m2MEck7
         O1xWdYrk7KF4AVvaSlyYrgFPe/OUabVy+9fWQxqmR4JfJh04WjshmYkjLJ02ZJR8tm49
         wC1A==
X-Forwarded-Encrypted: i=1; AL+hErFUjlrPetOiDJW20Z0J/EvuVS6jz1U/nUA33Z9flSgQtGX82TqfstjsMur1GK+M6LqBpswiCyH/WKVo6XR5YVSI@lists.infradead.org
X-Gm-Message-State: AB4q+uH+eUTN7XWRiOBBh7RqC8r2vnODZa4sgzCvvxFagreTR1B4TxXf
	zM5I3F7Zc5gfBicIFin8sveoN5poYocIWcmihDtZhtLzCl5g9rTn1WdASCL06x6bkWFpLWMbXvW
	2+azaAMo23E1y0DXhnnnizu/3xqQuiiHGnByksobu+XM9SsA94bmQWCZWHtxwEJs04ozOYjbVEp
	kgWw==
X-Gm-Gg: AZFdTZdb3cxIj8EoYhnbT/e6OgyKAjGuir+565xeho9qCrE0NQVnnBEF5tPUKPPaQFR
	NiY2N4RielZC/wpsnQ1F/FOt7Hhv5jN29iuNTs/It9PWswEz3QDb3xGnkPN7R1kqlLAlzZvjyZe
	2WThrVIFDQNbjlgAYPDhQN+JN2skhW4XW0Sj179VCWNpwsOXfWZlmhG14B83SDjQ/0noN3FSqbw
	+GUEunxiVxB1qiRza4ygYpf2Ghkci1JD575Rz9gv1CcIsOuTZz5RgKlHDwpvJx8vW9oiQ6ZOVVQ
	+jlJ+kQV/VnmrEuVpTkmTiDTDhuNFtAXOpqXr8+8Dp+7DgTJlHk4yjeoODXyurw52OSFEuUOu2R
	sZKLy04s4RE54/8lzns5Z/p6q7WlfswMOw40xBEnqlh+FEUWyjpyWvKl0MN1P2E0/nAZphoNrDS
	ODJ7u+s+SsSBSv8V/C
X-Received: by 2002:a17:902:ec81:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f77226ec88mr171756935ad.69.1798543289702;
        Tue, 29 Dec 2026 03:21:29 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f77226ec88mr171756525ad.69.1798543289038;
        Tue, 29 Dec 2026 03:21:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:28 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:21:12 +0800
Subject: [PATCH net 2/2] net: stmmac: don't touch gated MTL regs from
 ndo_setup_tc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-stmmac_tc_fixup-v1-2-d3f8e69453ed@oss.qualcomm.com>
References: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
In-Reply-To: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=9412;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=YJFGDwNapvazYki+gqEdQFNUPtx8HtoyocFMpthH7uI=;
 b=CuH7NMw8uieHwgZiN0scnEaP6PQYqWohDk+Povdp0yUoaLiJoVwuNiYoAEETY8yNunzfYy1lS
 4t9kqe4TJRpAGfHYOgERLejw0SVZxorIYIeRNjPs7SIBX4ZqpuEwrNK
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: HpOT049kJZtVZX3pjLRrL8FULji4_gT5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX7D9fL4cWQW+9
 D5CMFoXtasqtSyTo+Im4VPFuxLtC2gZkK4mb5RjTFXPQISjfX78epC6snVd7/6V1mulYxdGO5Ac
 I6w5lvimVpxIwky4iM1d0ZeS2RHqSWQ=
X-Proofpoint-GUID: HpOT049kJZtVZX3pjLRrL8FULji4_gT5
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b3397ba cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=OHck3LJs7ZpJWnvbrAEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfXyssLnLPGREE9
 4rHNmo8iRCXoLh9HVYNlnRMeXIi9FvHQIEhF5mLRMDfEPftd8iOP0KsNLLRdTOy5CpgB9M/CYTH
 efPd/s3uHqQOeqstYVtceEQRnBqCgkU4rNkGqeq0rBXjh2dGRoD1L+RSC8WHv6hbi9yqRyIzKW+
 a6SNhe3NqQkkIchvOdRSAhU4emJA+8HS+8eRbAatnV6xI368gF2SptcyRxhTYofOpOEpIcllp38
 76ARn4VZ3bf3I7TCnBf1Nj8Bb1U9q/Y/gBh2VzOsgl00dBED+/4gvP5SIm6ItRMvW63T5I/cgM8
 XSa3A5/WZ4a9qWLLROJhccZtcB/75EIStMKUypeTme3NnlGniM443lkMKoh8zDWM+8o9XCalF7N
 /m20mjkJh0gg0+tF7w3ArdlxM2DgE3Mg+0clvscmz6L+g9A3cFU/cHGKeDl49Tm6c67zutc29co
 HkuROtvBeOoBKWyDLqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032131_103748_A2165655 
X-CRM114-Status: GOOD (  24.76  )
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

ndo_setup_tc() can be called while the netdev is closed or being
suspended, when the EMAC clocks/power domain are gated. The CBS offload
path then does a readl() of TXQ_OPMODE via dwxgmac2_qmode(), which
times out in the ps_eth NIU and raises a fatal NoC error:

  opcode = Incremental read, errcode = Slave error, time-out detected
  initiator = chm_apps, target = ps_eth_0

This is hit by qdisc teardown (cbs_destroy() -> cbs_disable_offload()
with enable = 0, including dev_shutdown() after dev_close()), and can
race with stmmac_suspend(), which gates the clocks outside RTNL. This
was observed on a Qualcomm SA8797 SoC during link down/up stress
testing.

Add stmmac_hw_accessible(), which checks netif_running() and
netif_device_present(). stmmac_setup_tc() now holds priv->lock around
the CBS and TAPRIO cases; stmmac_suspend() detaches the netdev under
the same lock before the clocks are gated, so the check cannot go
stale while the lock is held.

- CBS: when the hardware is not accessible, only the cached
  tx_queues_cfg[] is updated. stmmac_hw_setup() already programs the
  queue mode and CBS slopes from that cache on the next open/resume.
  The disable path also skips the register access when the queue is
  already MTL_QUEUE_DCB.
- TAPRIO: a new schedule (REPLACE) returns -ENETDOWN when the hardware
  is not accessible. DESTROY still clears the software EST state
  (est->enable, per-queue counters) so the TX path stops enforcing the
  stale max_sdu[], but skips the EST/FPE register writes; those blocks
  are reset by stmmac_hw_setup() on the next open/resume.

Fixes: 1f705bc61aee ("net: stmmac: Add support for CBS QDISC")
Fixes: b60189e0392f ("net: stmmac: Integrate EST with TAPRIO scheduler API")
Co-developed-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
Signed-off-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 29 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 67 +++++++++++++++++------
 3 files changed, 77 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index a3701a803460..95bd88626532 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -435,6 +435,7 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt);
 int stmmac_reinit_ringparam(struct net_device *dev, u32 rx_size, u32 tx_size);
 int stmmac_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 			   phy_interface_t interface, int speed);
+bool stmmac_hw_accessible(struct stmmac_priv *priv);
 
 struct plat_stmmacenet_data *stmmac_plat_dat_alloc(struct device *dev);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index afa5b9e0a495..f4b5195ec497 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6645,10 +6645,29 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
 
 static LIST_HEAD(stmmac_block_cb_list);
 
+/**
+ * stmmac_hw_accessible - check whether MAC/MTL/DMA registers may be touched
+ * @priv: driver private structure
+ * Description: the register space may be clock/power gated while the netdev
+ * is closed (stmmac_release() drops the runtime PM reference) and once
+ * stmmac_suspend() has detached it. On some SoCs a CPU access in that state
+ * results in a bus error.
+ * Must be called with priv->lock held: stmmac_suspend() detaches the netdev
+ * under that lock before the clocks/power domain are gated, so a true result
+ * stays valid until the lock is dropped.
+ */
+bool stmmac_hw_accessible(struct stmmac_priv *priv)
+{
+	lockdep_assert_held(&priv->lock);
+
+	return netif_running(priv->dev) && netif_device_present(priv->dev);
+}
+
 static int stmmac_setup_tc(struct net_device *ndev, enum tc_setup_type type,
 			   void *type_data)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
+	int ret;
 
 	switch (type) {
 	case TC_QUERY_CAPS:
@@ -6661,9 +6680,15 @@ static int stmmac_setup_tc(struct net_device *ndev, enum tc_setup_type type,
 						  stmmac_setup_tc_block_cb,
 						  priv, priv, true);
 	case TC_SETUP_QDISC_CBS:
-		return stmmac_tc_setup_cbs(priv, priv, type_data);
+		mutex_lock(&priv->lock);
+		ret = stmmac_tc_setup_cbs(priv, priv, type_data);
+		mutex_unlock(&priv->lock);
+		return ret;
 	case TC_SETUP_QDISC_TAPRIO:
-		return stmmac_tc_setup_taprio(priv, priv, type_data);
+		mutex_lock(&priv->lock);
+		ret = stmmac_tc_setup_taprio(priv, priv, type_data);
+		mutex_unlock(&priv->lock);
+		return ret;
 	case TC_SETUP_QDISC_ETF:
 		return stmmac_tc_setup_etf(priv, priv, type_data);
 	default:
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 5df6ef1dd438..3574c901c948 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -335,10 +335,17 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 	s64 port_transmit_rate_kbps;
 	u32 queue = qopt->queue;
 	u32 mode_to_use;
+	bool hw_ok;
 	u64 value;
 	u32 ptr;
 	int ret;
 
+	/* Called with priv->lock held. If the device is closed or suspended
+	 * its registers are gated, so only the cached config is updated here
+	 * and stmmac_hw_setup() applies it on the next open/resume.
+	 */
+	hw_ok = stmmac_hw_accessible(priv);
+
 	/* Queue 0 is not AVB capable */
 	if (queue <= 0 || queue >= tx_queues_count)
 		return -EINVAL;
@@ -373,16 +380,20 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 
 	mode_to_use = priv->plat->tx_queues_cfg[queue].mode_to_use;
 	if (mode_to_use == MTL_QUEUE_DCB && qopt->enable) {
-		ret = stmmac_dma_qmode(priv, priv->ioaddr, queue, MTL_QUEUE_AVB);
-		if (ret)
-			return ret;
+		if (hw_ok) {
+			ret = stmmac_dma_qmode(priv, priv->ioaddr, queue, MTL_QUEUE_AVB);
+			if (ret)
+				return ret;
+		}
 
 		priv->plat->tx_queues_cfg[queue].mode_to_use = MTL_QUEUE_AVB;
 	} else if (!qopt->enable) {
-		ret = stmmac_dma_qmode(priv, priv->ioaddr, queue,
-				       MTL_QUEUE_DCB);
-		if (ret)
-			return ret;
+		if (hw_ok && mode_to_use != MTL_QUEUE_DCB) {
+			ret = stmmac_dma_qmode(priv, priv->ioaddr, queue,
+					       MTL_QUEUE_DCB);
+			if (ret)
+				return ret;
+		}
 
 		priv->plat->tx_queues_cfg[queue].mode_to_use = MTL_QUEUE_DCB;
 		return 0;
@@ -401,14 +412,16 @@ static int tc_setup_cbs(struct stmmac_priv *priv,
 	value = qopt->locredit * 1024ll * 8;
 	priv->plat->tx_queues_cfg[queue].low_credit = value & GENMASK(31, 0);
 
-	ret = stmmac_config_cbs(priv, priv->hw,
-				priv->plat->tx_queues_cfg[queue].send_slope,
-				priv->plat->tx_queues_cfg[queue].idle_slope,
-				priv->plat->tx_queues_cfg[queue].high_credit,
-				priv->plat->tx_queues_cfg[queue].low_credit,
-				queue);
-	if (ret)
-		return ret;
+	if (hw_ok) {
+		ret = stmmac_config_cbs(priv, priv->hw,
+					priv->plat->tx_queues_cfg[queue].send_slope,
+					priv->plat->tx_queues_cfg[queue].idle_slope,
+					priv->plat->tx_queues_cfg[queue].high_credit,
+					priv->plat->tx_queues_cfg[queue].low_credit,
+					queue);
+		if (ret)
+			return ret;
+	}
 
 	dev_info(priv->device, "CBS queue %d: send %d, idle %d, hi %d, lo %d\n",
 			queue, qopt->sendslope, qopt->idleslope,
@@ -1018,6 +1031,7 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 	ktime_t current_time_ns;
 	int err, i, ret = 0;
 	u32 *gcl = NULL;
+	bool hw_ok;
 	u64 ctr;
 
 	if (qopt->base_time < 0)
@@ -1062,9 +1076,22 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 
 	mutex_lock(&priv->est_lock);
 
+	/* Called with priv->lock held. If the device is closed or suspended
+	 * its registers are gated: a new schedule cannot be programmed, but
+	 * a DESTROY must still drop the software state, otherwise the TX path
+	 * keeps enforcing the stale max_sdu[] after the next open. The EST
+	 * and FPE registers are reset by stmmac_hw_setup() on open/resume.
+	 */
+	hw_ok = stmmac_hw_accessible(priv);
+
 	if (qopt->cmd == TAPRIO_CMD_DESTROY)
 		goto disable;
 
+	if (!hw_ok) {
+		ret = -ENETDOWN;
+		goto error_unlock;
+	}
+
 	if (qopt->num_entries > dep) {
 		ret = -EINVAL;
 		goto error_unlock;
@@ -1175,8 +1202,9 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 disable:
 	if (priv->est) {
 		priv->est->enable = false;
-		stmmac_est_configure(priv, priv, priv->est,
-				     priv->plat->clk_ptp_rate, false);
+		if (hw_ok)
+			stmmac_est_configure(priv, priv, priv->est,
+					     priv->plat->clk_ptp_rate, false);
 		/* Reset taprio status */
 		for (i = 0; i < priv->plat->tx_queues_to_use; i++) {
 			priv->xstats.max_sdu_txq_drop[i] = 0;
@@ -1185,7 +1213,10 @@ static int tc_taprio_configure(struct stmmac_priv *priv,
 		}
 	}
 
-	err = stmmac_fpe_map_preemption_class(priv, priv->dev, extack, 0);
+	if (hw_ok)
+		err = stmmac_fpe_map_preemption_class(priv, priv->dev, extack, 0);
+	else
+		err = 0;
 error_unlock:
 	mutex_unlock(&priv->est_lock);
 	kfree(gcl);

-- 
2.34.1


