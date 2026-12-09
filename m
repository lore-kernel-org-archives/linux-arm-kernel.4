Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D381606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSn/vdbQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEFrUVLW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4ilQSZJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=; b=kSn/vdbQ0Eyan0qg0SHUHHJx45
	Clxy/GqWZ3DVtjacMXuCETUReHOWBDpO7kDjPES0zxpFOQ1iEu6yM+26INu9yCKyouHAYNj9/WVSF
	ZZ/1pko2XqDKyttRvwhkNGYAFNiCamliQS20HLXY3C51VV3BH2zXXAxIhGiWwr0Ilg7cVePEhJrVf
	pFw1ic/nW/IVBsJbg8FCwQRHR9hBW3J1DuGQM8HoEAql9IEQ2uE7ZOhB5Sr2vEh37GW8KDWwUnULY
	Woh2BZbLvJVX+WLbhi9GL0Tya9w2zIHP6Bro0G1vd50Qg2rf3gpAvsT//qMJre86ymimNt4Q73HCY
	AB1J3CnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH3G-0000000C2BE-0QSJ;
	Wed, 09 Dec 2026 12:45:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH3C-0000000C28x-25fG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:45:40 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpWJ1063623
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 12:45:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZQUDlDAUyF3z0TKTJh6YrZ
	BmHqUaETGpPV1QEdfpp7c=; b=XEFrUVLWjHgeeDoAjaIpY6YwnoosLHPA2b9+yE
	Kex0wNWSlhRqWsklOO6YYYkShBKaa1/N9gRzgySX85/zfQ5y71sqpVk9UeSUvGA4
	42NOOJMI6UC5t4x+xkjsAjgiHtIynLp9vGtY/w+FryU+LzIHWa6+ma9k9t0huHHv
	7IEy5pn6M9c79gmPOA6tU/3g+wE9B1tED5PlZDdxYaySGGXcZ0va1RGfs41rQH3E
	hrpouNyIRnSQrcIL5bxcuL1rc1UXjdEexHAAfF8bHIqHjIaQGAkKT07bqp94Wll5
	+Ylc47GriXpGGu/zqYQ5WJK6oe9Cbebgsg7CKFiiI0rTM86Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqra3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:45:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso9490445ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820336; x=1797425136; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=h4ilQSZJS42zW9S9g/aR//9BdCEeXl0NuTHFSKVOF3uYbz+Y9ZwBw5G0DIBkQGWy32
         UFFCPIJsXABX69GO8i+3Q1PYJlh4wJP2Eu6bKrs65DcnYg5kSg2rTeQwqzD2pX7WVz8m
         6KaU6PbR96Hp8LJvMTvV/t5jrdlUhr6CiUf366RXz/0tSFMoJRK552sJkL7ju5Ads7KT
         L2vlQTAI0JoHfwt8ABvq6iscIoFoxQX0mYXTAYIXbtgUspsFVGtMN7OTGMpayYpcpsO2
         /xVBJzdXlegtTyY2DBz4p78FndrKPW28sHbHaIVZUn6SkufqBwxXtDI8CbykOwUqEs9s
         ApgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820336; x=1797425136;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZQUDlDAUyF3z0TKTJh6YrZBmHqUaETGpPV1QEdfpp7c=;
        b=vGV9ss7XctjwiE/NEoX5BRAEb8xYKg2IQF1qyboSo/bD3RzEBLu8YQGuenUu8ap1FV
         1+m5djc34tLsvBqdTw5Di1/aRvHX0fZFhNAIVK7zC0j+ogx/1bdXQpFYJY5WwcGvh6Ew
         42A5DQgWe2JBeq2d+Wh06cypzqMdKKRlvVjD8dhFdblc+KCkB6TNNtiGWmKjGx5YCTXN
         6VkRB46okIVizeFJMa8O80dDFfWp/ueHyL0WWM0oYxy9KwymBtKH+JCLL1AgipMl3fGi
         n5mGvienK7eXtkFykru1d8LdWFxaLhNofSqCeSSjP2rGZskkyN3bCVxtMjNsUWOl3VMh
         sSjQ==
X-Forwarded-Encrypted: i=1; AL+hErF6WF2PZgdlTwwl7WJRvf33OEzChHNGq30qNIsQeMLWVR6FQEpakcYZwf3ok1YOX0tM6RelIk0f1NM6XSWENcpY@lists.infradead.org
X-Gm-Message-State: AB4q+uGJanZXomRNTbk1gVQuiwoAHdITpbUSnn0ivNd6m3NN3F7Kfb1v
	6Kznq7b7lbuANQEr8EHTSZagaSwQX+Ohh/GtzAm6SuosrRep6rEDlRTc2qitZOZk4nGFbsF5Nia
	JR3+7q1BzfIe9Wp2Cgm9qr9SrtTv5b1eE5JR96IgP5NBgT/Pn/BRUtZSAZYAiGUJE18tD07zm7x
	fXBg==
X-Gm-Gg: AZFdTZdASjAfkORLhboBVN1UbDQiQoMUsLyv/06L22XZbhzSs7vDgoOsF2N/OFW717F
	1CktTXOhbLeju4j1/n8FnbmiNmyuwPDaMiXZX7g5jeXtnu+s9kyDOJAjhI4CTrD3Eviw28940EQ
	9NpwFQH0HFAReMN9XD5/U1cHOqYiO5Qf7z0EKT8mX4NrGzQNDp0Bx2C2obygJ8pE+e1zgkccoZX
	2yFq4UafvDHkejQJ8sh93bDiAe3zPJToyZscNuulvW3OaHjAPQzyEmagwksSAf+dAVjKqGkLRMz
	xNEa9hegtliWEew2tX1CFWynP0eiNinEQkVGtDUbYAq8vz18IM+X2a4/beJU1II2pED1u41Q3wR
	8ASeP5AyAtTQ+9gUZYhW7qqYel4E0GiHAh/C2gw5m+qYusHgzYrBkguX3ninBNtgJ7C2jOmwAVq
	gjbQaRqKoCCKpvXvV/zdZw218IqkSO6Y/o
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994775ad.59.1796820336239;
        Wed, 09 Dec 2026 04:45:36 -0800 (PST)
X-Received: by 2002:a17:902:d2cc:b0:2f1:9359:c2b7 with SMTP id d9443c01a7336-2f42c54587dmr25994525ad.59.1796820335739;
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:35 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 09 Dec 2026 20:45:18 +0800
Message-Id: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF5NGWsC/02NwQ6CMBBEf8Xs2ZK2oKIn/8MQA2VXaoRqtxAJ4
 d8t6MHLJDOZeTMBo7fIcNpM4HGwbF0Xjd5uwDRld0Nh6+hBS71XUQSXhGG8kn2LlCqZqkrSLj9
 CHDw9xniFXaDDAMU35L66owkLZqk1loPz43o5qLX8ox/+6YMSUhDlWBudUpaZs2NOXn35MK5tk
 yhQzPP8Abse6G3CAAAA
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
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=3639;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=mnKdMxziuxmjqh3ca4SKVDr2FQ7ELhT1m+wAQ7kPtZY=;
 b=3GCSp8LfH+CVqHjvSNPNmtB3qVYSk8Eg3Bq9UKQFZatGUJmISDYcfnn3zHUggYBuLAZn7t7if
 S6fKHqxcNUaBfhBspg1QnKPYvYnZh8RnriBvUKmQ/zx7k3VLMi+PUz5
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b194d71 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=DVlsCH7TADcPKz3ODAIA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX0bdFqTFhCOTT
 g8ToaGnK3s51w/dmZKqpESojE/kCJzCy8ClUFMWrn9JWbiaquoqKQ7wZ3jitEv+FeU8iqW5H4/I
 jMJHdzAWs4fKfnL7JY9ba34iWxqWmuc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX0UXJYyJ8C+Kp
 jK2Jv0NpdZ/XQzNp5lHwe16wrrpwO5/ANzdmz9B4WPfztSLYGQH9fLrHtl97jVdbfZOly5pL0FZ
 PubSOQPqoKgiX909WgVWgwfTqhjUb8MIlVQ4jgbLm6CViBybRwieB5szd3EIJI0o+prCTPgXdq7
 MXwyMtGRE0kuCCYdqQuPXTj9gWK8GivSL0cRDGIZJ+ZlYprpM3cVIm2ENGnutQ1HJecdKgkdTMn
 RwBc+swuhjRO1sPneiG57pKkp87DcL3GY9uD8smNs1I9Vsx53SfC7l4Sz6rkoeqiLpYHrhyWfGy
 YmAuGTUyzS1uN9lD3/8z9XRJv7cPUwLKKdO3dJd7SqkOpYiNmepJZp/b2TnSX2JDhWTnfu/pGPy
 QdxvTHjFSztse+Pnyin2rdxB5L3LlQFKOR8E1giwhhIwEohsIvgOrzZgIlbaoVRvnwIamcFVMyq
 3hARsVP2zpqyMurCYsg==
X-Proofpoint-ORIG-GUID: g6u53Qc7bJrJZaNa6CXESTxfY_OjKMgU
X-Proofpoint-GUID: g6u53Qc7bJrJZaNa6CXESTxfY_OjKMgU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044538_655793_DB07D724 
X-CRM114-Status: GOOD (  15.58  )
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
independent of the external PHY. The loopback is cleared on subsequent link-up
via mac_finish().

Patch 2 fixes a watchdog crash on PREEMPT_RT kernels caused by an IRQ storm on
the dedicated safety IRQ line. The XGMAC MAC fault hardware interrupt is
enabled by default at power-on and stale status accumulates during boot. When
stmmac_open() registers the safety IRQ, the interrupt fires immediately. On
PREEMPT_RT, ifconfig is preempted repeatedly by the safety IRQ handler looping
through stmmac_global_err() -> stmmac_reset_subtask() -> dev_close()/dev_open()
again, leading to RCU stalls and a watchdog crash. The fix masks all FuSa
interrupt enables and drains stale status registers in stmmac_hw_setup() before
IRQ registration, and enable back after link is established.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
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

---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  17 +++
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  11 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 120 +++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  52 +++++----
 include/linux/stmmac.h                             |   1 +
 6 files changed, 172 insertions(+), 39 deletions(-)
---
base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


