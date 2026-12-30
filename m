Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25686606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3O6KVmD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXT/c7uD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRlAPFt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u1Ynw1+msYqO6D1ztxhmmcsJgJbZhpYsztlhlfQt7qs=; b=O3O6KVmD3MvVH1
	tOQbR/t+fYYR6CDEUqJlQRO+9QyULihAbLOOTR5EFzkLPIUYIeAcDXVUcWG1OT+UGY+ZocQOUGtAI
	c/+9yvtjQw2Xcn2LSwr17RJph7tja5M9X+XEzZn/V6s7ULzm0J0EoOLDoKpVbbkCya1b0Ku/BXOhA
	TGBfy9rTG1eJnCY+M+6YH7M/ytPGHar7347UJZU/LCW4/TToICype91KkjsYR0bk5Wd8B56DupAqd
	DhRo7Sp4froM3fg3MXeouZOoOBz3spCY0ez7Nmx7u9PFXvQI4U9DpHaH80Ot1iqK+93T/AbHmm1/f
	aUAH7D1dhjSYiX/xEKIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9o-00000005ERE-3lmf;
	Wed, 30 Dec 2026 08:35:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip9X-00000005EFX-2pcE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:35:25 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aD1K2475548
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u1Ynw1+msYqO6D1ztxhmmcsJgJbZhpYsztlhlfQt7qs=; b=pXT/c7uDBnfa9jxq
	Qxb4zAegzwBnirU9egNEzITz8uk68+ii9/OK20U7nExNvgL+L+MSQM6xrokKAajw
	nf2Jl+ZgSDAJk+TLmuX8rEBSt/55KA3NofqJ4LLrI0hIK8fdXRcqfLwJJwi2pro8
	mbQAmGYyFGJSgYr5nMkAGBMUC9xnpDZrp+rmfjCLOnykgy9wxvdYsgAe+jTfodaI
	UrHj2Zs7xsKrIIosJPtMOBjR3W7DzXVfCAL66R/mHt2d6ppoUBd3GtPIlGKY9fjf
	6GCW7WovPOhG0wXGWWS4K9bnJuGcBGrsnhOkcZv0BzxqEFrzY+BIjJ593p7+Dxw/
	ZquljQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne22es-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:35:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so2839647a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619722; x=1799224522; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u1Ynw1+msYqO6D1ztxhmmcsJgJbZhpYsztlhlfQt7qs=;
        b=KRlAPFt2qJ50nnqsv8WRwRVIWGDze9yakgr2h8esepxO/l/hjixQbd7XeTRVdfax7z
         NHGOs+8y1Tkwk5uDBn9V8Ff9R1cPAT2vXucLy6p8W1/9KwU5ox555W/AjsiGu5dg4bR1
         Bci6/EIQ3mz+7xzU9exSXX9Hl+HkPB9oz4KtnB0itX2t0IwHYhmF6z/LU6rt94DnBtJd
         TWJfNIGglyy+EU4HiO2ZmTgd+SoLzRauXib9rObfR0oduVsKt5jjelzhO0mrg3JGp3HP
         2g/MVX9OfdKF5O3aStJGYWykq7PRLf3PjQaLusKPYLWPagYUjV47uZo14r3Stl/nrXDu
         VgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619722; x=1799224522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1Ynw1+msYqO6D1ztxhmmcsJgJbZhpYsztlhlfQt7qs=;
        b=FZi8wmGrklHSK0aNA5f7JSlcD1gqXA/qnKTDe5n9xasf6xR3RIQb9sOk44PkIfoJQo
         WwJnij6Xy+7NWLki+4KOTWI2ejscgaQrqee5/0sTbZIKcoUy5G9HG5YxPRZyY+qtrVrj
         nN9o6PonOPhyVw7jYql+tLR1FLmrXK1gG8o5M2E0bpGES1/JlQm0GnYe3QCqp3LRIw2p
         dOsCtzbhlAdppbmtPwywKeDh8QDYi5RX+5fJf21wUfbj/L0Y5czf3o2VoGjLTm0GXUcq
         TTiM9wB7H4OCEOetF1bCioB3a2eDGdbfmUc1WZt//Q7lQcljxCAxRQFbso2h+MlnL4WV
         4l1Q==
X-Forwarded-Encrypted: i=1; AL+hErGDlau8WsVriIx+QP23l872jGfLAOCSLzUuSXqjTgbtveIiBvYjrEBnTYNCj4bQhXIvcv26SYIxo4FgunuPTudv@lists.infradead.org
X-Gm-Message-State: AB4q+uG5v6GfuleijBI04cd9PO985RPFgIxokD2ObG/4bopjcZPrkcBC
	bnUC5u3NOKgvkfeII6GV0lNaAdwuxHOv0FpJI4k1GDecFe1kJ7jL1oKlgtLgELi5krK1+BQ1z2A
	czx0RWE2FGrSPshKVToO5Yqb6UIcsnie63DdRbkbHXdMwW2LAdbaLD09u86tA13tUtlafhEzA2o
	BZBg==
X-Gm-Gg: AZFdTZfQt6J5R7N+9EpdYP+yDmadIacp6OqZWrxU5z6+XDXRJ8KGxwhuCIrUH9dnbuw
	Tkcz3WXqxfU3iTD4psLlVaKksLqTXtbpZdeEOohW2avR7GLVp5tCgSaUU0s/0m0bT+X0v4aDCpS
	HWSHUeaHR9amCB0mLtayb8WH07sQwnErcRvfT+YpcrxnldAhjSKIZbTQDokr6YIW83ymvaFhfba
	ncxL4OduRxeSLE0cypZJy9h05c4LMtm4onnlhdASXGRWnJ4CHP2raos7iID6dVf4OnN4eB9CRXc
	O3Nsqe1lGVMQTH1VF6m5uXiUejssMxEPCdE5eNna9HPmS0Z0OjksZ1a3xcgInzPPWqCFnFui/xT
	2spXxiuWun17TBzzoEnOuHPT90X3XAWN2OHJmwfluS4szGb3pk5zDYPDKn1ifI12tVCN6N8isfV
	LKuZVpbeM02WkwPkAD
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr21549164a91.41.1798619721937;
        Wed, 30 Dec 2026 00:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr21549138a91.41.1798619721353;
        Wed, 30 Dec 2026 00:35:21 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm24186756b3a.49.2026.12.30.00.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:35:21 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 16:34:56 +0800
Subject: [PATCH net v11 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-stmmac-safety-fixes-v11-2-d6d144db9c69@oss.qualcomm.com>
References: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
In-Reply-To: <20261230-stmmac-safety-fixes-v11-0-d6d144db9c69@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619699; l=13454;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=tKtfxnKvyjFiIBBY9s2t/gCWdfmcZflr9XfYVwoudGI=;
 b=9Z630NXb2dRBcJDZTchVk+nhq10C3+GY1SHCf4lj/HcadUl87VCA/RN0Nii0xlNRru+UG/cCA
 v2eBb6gcXOYDcrfVA+B4a95IPxpzpKg6CQcGxobCSxqxHOI74Snl66N
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-GUID: Ux-oX2luAKXc6dRxfXoo980gvkiThW-b
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34c24a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DVND4PpwgnGW2wd5sOsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX28/W6KEs1t3d
 bHRLHsM6k+3lZsy+q+BPFuTrkZafVe7gQjIcgbDUzo1bNLZCc+d6JxKDiBn44US7I7486SVz/uI
 iMHxNnk3QyZXwwtqYvLJZ2AcsHSvg7k=
X-Proofpoint-ORIG-GUID: Ux-oX2luAKXc6dRxfXoo980gvkiThW-b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX6vd9W22hd90U
 g0jK8bF5AiFIA5RlTUfL2/l60KHczzPJpYLaPKY4W0c+kJab0MOwN9AKHb1HhUtWYzAr4iA5z7r
 m0nX/ceQR/HB/3jP8GqIMi2Z6eAgHuJj/okMQtp2UX3X7D4RW0GIMiG76fjWHr6Jg8v4TP2Kb/q
 11c2DY2jGkP74OzsazvKGwiqytWvUGeyX2K6nkxRIBUNzG2SDH7tHn4JTqwdZRqAJawlWJV/IGH
 YP3JKzeXAzjiYemnKlwLmnH8D0CIRPscV7uvzW9y+pQJg+q/difEFtjEqW+qDOxxLnXrTy/LUpS
 7IIvUrsBkPb7V8ZCwCFMlX2ROz4NcvO0DWKojsT4kBk5NZR/6OsFd3/ONpftq/K2epxTCPYd0z1
 3qkTPazKKYraGFpxaIjphthFhGXlxN7m5rJ7EHnS92SMEgT4p8uWlvkYPPjEtlAB7M54ax5sHm3
 T5p5CVgEb6EH0H2mw+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_003523_789366_C2C02F90 
X-CRM114-Status: GOOD (  25.31  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 - In __stmmac_open(), call phylink_start() last, after
   stmmac_request_irq() and stmmac_enable_all_dma_irq() as
   stmmac_resume() does, so the link cannot come up and re-enable the
   checkers before the safety IRQ handler is registered. Drop the now
   unbalanced phylink_stop() on the irq_error path.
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
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 35 ++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 +++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 55 +++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 59 +++++++++++++---------
 4 files changed, 127 insertions(+), 30 deletions(-)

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
index 0107c15e1d39..c1db3f34b862 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -279,6 +279,14 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+/* BIT(5) is reserved */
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
index 725479c0fdc6..02d9616b544d 100644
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
@@ -4301,8 +4316,6 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
 	stmmac_vlan_restore(priv);
 
 	ret = stmmac_request_irq(dev);
@@ -4313,11 +4326,11 @@ static int __stmmac_open(struct net_device *dev,
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
 
+	phylink_start(priv->phylink);
+
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)

-- 
2.34.1


