Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1B1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rIyFJt9j;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRt3EaBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJas6HH8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=; b=rIyFJt9jGeRtO0pRgfTFoY32GY
	cDn+K6yGb0sYmdHJHUXzH6MPOicEY1fOPaXNcEKu7XqafS/R2PWDTNbGj+QGPW//LbCjltnAIQPNA
	LeK/cpbQqrR1S5LlgaoEVTejUHi4J777TfN7ZCCgifUbdVvm11qrMZMI6MfLTg1o/n3CY6GapQM0L
	mECcE6Z1CWZhtJvSqunnY0xk33ocGzPItnZ33/GdNVkRW8LXCQ8Ker5xpzilRpLtBdkv34fisH3o1
	23dY0kWOMv7IXe9ingB4mdErl9brveMekucc4JlAl22UWAZUvOAD8TbE5xHK1JujRAdbIaqxu0F00
	5N4wS3XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiek-0000000Cjcb-3wGe;
	Wed, 16 Dec 2026 06:38:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiei-0000000Cjba-0FVU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:38:29 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rDnA105670
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kCj95Nm492yEq2QsBfLWC+
	+smssXZyBfEJG5Lom7Rfw=; b=CRt3EaBBVoKYw5CF+EIa+FoomGtJx+xRuWftI9
	aPzYIpFWpQE/lL9UfuzIX7TJapbiOR6TuwfnrkFbBv9Q+r7CEFoIwPO4rWDoVQG/
	IUI9bJu1mndxj6ZReYpd893+nkWCJYDKn3+BWrUbHy5eLwnOAFGk7YZfMnJkghxU
	rU2FO5MbJzLFXkiuH4Ncv792Sb6ns+fiZvbA/gq4Bdzj8aVMumfloWM91FHggPId
	c57aRPHKQ+pbnygABiJmSWqz8eTuVnN5CjQ2L5ZpnIjMDxsSROObNIoe45CsPeTi
	kjfJJxGrw5dqyqvPxBfUHqgQMQP2yWlNWQJr4K68SuUl34pg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1r5b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:38:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f52b177bb7so2920635ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403106; x=1798007906; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=;
        b=BJas6HH8KefFJt3vQGF19bmaBLyY87BH3/kcRX9SQN07YKlobo81GRl1vFTsbP1iRy
         BGkZMyX7ydzUw/g9dBIAKs8UQNo8UrhwglTNZgW/I7c4fPTmT36eC0n5NO+L4g5qyUtT
         MtlWRa5UpxiJ6pf1Mio0BUDEunOayIYgdRQ71ynlTm3rB1zqeK+jvyz1RuaHRnrsk2rv
         Y0SL7fcbj6ab3Vu2xFpfzJPWYygVAlTc1zmqqKDPJcPiheJ7c0qoKsANZmwWErYQjLE+
         wJU+yf6vrMEePPvLPdXwFOhuQuVOPDwCaGgsmqCUCq9qKkxS9H0KS6BMunacvyQ0ay8F
         6dGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403106; x=1798007906;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kCj95Nm492yEq2QsBfLWC++smssXZyBfEJG5Lom7Rfw=;
        b=et6O1QXfptQsrRiDPcbil6U/mLXfXUPgLE1sy3SxeWhnkNK66Jdj83oFBYAW9CScOb
         UE9QPC6MaTFnsgv1eL0TqkRmOOl7CjjT7oQlnqS8ABWeGyF8kdZ32mExaPqNJBt1jR4T
         d7lyBHUQRXSHaAnYxm49PPmRlQIXv0Ns2kvqf31kyrbKDYlWFzFuUiImXprdKMt7ht9u
         TyuL62a8UpDI7Ol5+TXsyyyOrUCpD3P36iF8LZbaVeG0H8jzzt3HTpp+/6v3KHl8Ujgb
         eSaP8tYcN/O3WhinU52Q+hwbFiMyJQFqNZWaS2QoJQGDVV/UlSeXXmACP8XGRdQXuFEF
         9Fow==
X-Forwarded-Encrypted: i=1; AL+hErGvszN0Bd2Xv9RkbnlKm4o395z3JRNVaJifmzm6I1dIWZkz/xE+oNx97h5lY4sVfu1dA6abWVhmIpovdEfGF2+e@lists.infradead.org
X-Gm-Message-State: AB4q+uEP+H+6Fffy/vIHRZz/9maViLDwwhJX3lk5Gu1uT5sMeji59jAG
	wz1V54x2o006xF6umo9q1l36SYV7wnCPet3db1TLh9kMIMkNipkoKDHnD/WtJj8EDulUG1atFsi
	T0j9cTUQ/l03T6Yamj3xC/N8qe7Hgg1oOokwoGJCaZL6V9IEk9S3dH2y3SQGRRRRO2rozCqLyGD
	G2lw==
X-Gm-Gg: AZFdTZeBu69MUQIxUwtbInrnGDNDsjo9VxBCPstTRGwFSMfAh6qeJqjsj5Xa9XCmDBp
	Hsma3oXSOF08iaZGOVMe6RK27pqhCPVVEXbAMQXijzoW87dkkLXAyv08if4B26bryp9aunblNye
	LXWWcdP1Gt47q2ki9vo0Tag6ohnVHBFFDDAnLnLwoXCCSpWC/NYtmLalXaRqrM2cMfPZQ/q/aYo
	6tLgv8LwRAlavXaWz5aqzfFS3Kl9QqauuiXroZB06uFHUE4N+wm9wE4yEHv9NUgmif4hQQCN1an
	F93Zr7h1wccd/yAjrKny4doYQSdMSNU4HQv1pL7KYw5Z5bADJ3uiw4v5aL1BzhrzPYSBAfNxI6r
	lfpfbTgrhH/J3Q2PPNoSdOYjUAvNM/RORmTg/0XUBt0+xpRmwor3VlspQ8hffqhRD3Gv1+VRXHH
	LF3wwG0Yo0EXdmi5nI
X-Received: by 2002:a17:902:ec8c:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f51ffb0332mr16131045ad.51.1797403105497;
        Tue, 15 Dec 2026 22:38:25 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f51ffb0332mr16130605ad.51.1797403104924;
        Tue, 15 Dec 2026 22:38:24 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm14776425ad.76.2026.12.15.22.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:38:24 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v5 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 16 Dec 2026 14:38:11 +0800
Message-Id: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANMxImsC/3XO3c6CMAwG4FsxO3Zm3Q8yj7wPYwwb7eeMgjIkG
 sO9O9ADSD5PmrR5+7QvFrEJGNlm8WINdiGGukqNWS6YPxbVH/JQpp5JITNIhceCsH0eKDy4Iic
 UOEEmtywtXBtM4xHbsQpbtv8M492d0LcDM8SOIbZ18xxPdjCGv/p6qnfABSfKsfRSkdZ+W8e4u
 t2Ls68vl1Uqo9/JqWBngkyC1iBzsFhmSD8ENREAZoJKghO5clS6wirzQ9BTQc8EPfyQoTDGgFT
 e/iP0ff8G52pC54gBAAA=
X-Change-ID: 20261202-safety_fix-3fb031b0f589
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403098; l=6924;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=qOfX5LKXwl/a6Y5e+JNouGieE74NwD7ZsLG5fdTDBeE=;
 b=KshfOqVlOUB3IzPK/1XaIAUO9EkXvXWRXkr/ddC9RlVkDoPwfDS0GPf31zFapnL0matX+5iJR
 7dxSaB7SFdyDvqpNsMIvT+Y209e0or5LQ9x/y89FpcwN+db/yitXo95
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX3Ih1VNgImULS
 n6t0N1JYC3NUGwKL9mrq8je2yaujlgZeMam1zeAvQlGVRq2aXtthRbFaZtAKInh2LMkZw4pouY+
 ksVxo9qopmWuQQYw4ydpVjahIycLNFGpuUN3no/4FkHcwpc8MkoGm/MhTepU/h3YWWmZc6sV3iG
 hcWYfVrFHRPSOgdPWKRxLPpBzpIkBex7c9e0ViaTYvjlfHf5As3dubgWFIWZlJ+kruc4mdmBYdt
 NHkD44ejx6NvXhSDbXaFwwvUlI7AcU0X3gtE/MPo/ZQlwjAepll+yZBsN/V1BtyKP69m04vmojZ
 6oh6unmAfImMrLVuZhv4ZEsRSpceKZNuKs2sSbiy2+bVJtgpdml4+BGQpxFu4QPd9IISO0z8Vm0
 LplPsu6xdj1W28KxOSFX3HxJmqGylU5nOHzViwyrhGtH2XMTHbl14vD8qHzSL9TOifOcCSDaowz
 mAhI/1D0ckzVBgFchPQ==
X-Proofpoint-ORIG-GUID: sPUGQbnMDRVdbrTBP6yJ2ZPyzgHcIJD3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX7WsDJQWWEhE1
 CmVpC2PMlten44MRqbqTHiJzxI9AUCywW/oN5ROfyOyfofOoox8zXh7rztqk9s+i/UuMDfJT5Xd
 bzVlq2KNQ3NMeDzkViqY6g6E6e2TrnE=
X-Proofpoint-GUID: sPUGQbnMDRVdbrTBP6yJ2ZPyzgHcIJD3
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2231e2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P-IC7800AAAA:8 a=J1Y8HTJGAAAA:8
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=meVymXHHAAAA:8 a=PHq6YzTAAAAA:8 a=COk6AnOGAAAA:8 a=phlkwaE_AAAA:8
 a=JfrnYn6hAAAA:8 a=z9i1Ly-X0e_aN6ecY8wA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=y1Q9-5lHfBjTkpIzbSAN:22 a=T3LWEMljR5ZiDmsYVIUa:22 a=2JgSa4NbpEOStq-L5dxp:22
 a=ZKzU8r6zoKMcqsNulkmm:22 a=TjNXssC_j7lpFel5tvFf:22 a=uKTQOUHymn4LaG7oTSIC:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223828_219345_BBF93875 
X-CRM114-Status: GOOD (  23.23  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains 2 patches, both fixing regressions introduced by
commit 5c2215167d12 ("net: stmmac: Add driver support for common safety
IRQ"), which added a dedicated sfty_irq line to the stmmac driver.

Patch 1 fixes a DMA soft reset hang in dwmac-qcom-ethqos. After a
functional safety error, stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts
down the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
The fix registers a pre_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared on subsequent link start
via mac_finish(). This issue is reported from Qualcomm 8775 and 8255
devices when performing FuSa error injecting test.

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ
storm on the dedicated safety IRQ line. The XGMAC MAC fault hardware
interrupt is enabled by default at power-on and stale status accumulates
during boot. When stmmac_open() registers the safety IRQ, the interrupt
fires immediately. On PREEMPT_RT, ifconfig is preempted repeatedly by the
safety IRQ handle looping through stmmac_global_err() ->
stmmac_reset_subtask() -> dev_close()/dev_open() again, leading to
RCU stalls and a watchdog crash. The fix masks all FuSa interrupt enables
and drains stale status registers in stmmac_hw_setup() before IRQ
registration, and re-enables them after link is established. This issue is
reported in Qualcomm 8797 device when performing device reboot loop test.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v5:
- All changes are in patch 2, no changes in patch 1, patch 1 got
  reviewed-by tag from Bartosz Golaszewski
- Update bits 16,17,18,20,21,22 in dwxgmac3_mtl_errors[]
- Add hdmaee to stmmac_safety_feature_cfg structure and guard HDMA ECC
  error enablement
- Skip safety configuration for stmmac_xdp
- Move safety_lock to its own cacheline
- Link to v4: https://patch.msgid.link/20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com

Changes in v4:
- Change in patch 1:
  1. Replace fix_soc_reset with a new pre_reset hook in
     plat_stmmacenet_data structure. And assign callback in the Qualcomm Ethqos
     glue driver. The glue driver previously called stmmac_do_callback() via
     fix_soc_reset, which is a core-internal macro not intended for platform
     drivers. The pre_reset callback now only performs pre-reset setup, leaving
     the DMA reset to the core.
  2. Call pre_reset in stmmac_reset().
- Change in patch 2:
  1. Add drain of MAC_DPP_FSM_INT_STATUS in dwmac5_safety_feat_config() when
     asp > 0x1
  2. Add early return in stmmac_safety_feat_interrupt() when !dma_cap.asp to
     skip spinlock acquisition on non-FuSa devices.
  3. Remove unbalanced phylink_stop() from irq_error: in __stmmac_open(),
     introduced by moving phylink_start() to after stmmac_request_irq().
  4. Move safety_lock next to sfty_irq in stmmac_priv structure.
- Link to v3: https://patch.msgid.link/20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com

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

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  15 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 +++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 134 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  75 ++++++++----
 include/linux/stmmac.h                             |  21 ++--
 8 files changed, 241 insertions(+), 58 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


