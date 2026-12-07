Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5A9606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSGY0IzU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fIvCeGdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hiszwvtu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=; b=tSGY0IzU4DQIjqJa1Ne/MoR7zF
	uNXn5yE+UnqW/Z9ajcf7vS5GsvAPmOxuGDepauS5hZMUODG5pkK72NLBYT1HwwhYge2yl2LiTYTQ7
	7+I6CdUtjtnnxQ0x04xvukGIJN99oQt23TGjcchvUTojvikJik/tGbNXoavXQ0KhLI66yI7iGtFMs
	sM131dmXzp5pICpAdymQjV/H0qfX+1F8BQITqS5zybWV772Bd7Rf85TGidl0Ms6eF1PQJzUvnk3zE
	qCi2SnQEmGADB9mJIiHZXgs6p1Fe42TlV93xWacNC3V8E6fSV/KFaHmaFJrFM6mROgYmbMBHWz16B
	TFvHshTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXaa-00000005Ycv-2hq8;
	Mon, 07 Dec 2026 12:13:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXaX-00000005Ybq-3Sdo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:13:03 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9lN4162287
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:13:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ab3jc8vLZ3YA/KDW7x1hVb
	yNs4DT3po2vxVU+VNIWuE=; b=fIvCeGdZtzFRvomusXxkqQIa2lGnS9UaVd497A
	SnF3x9UxZxE2/J10hi7i8I9anGV1A/ocjs/cJyjosxnUabchKVEJWgwjSBFCFjeq
	OZuBIG8fPhQkVZj9e8+pD2DxNe9IUf7HEovvgTSwhC1gcFLwFpf6KTpenNqzN52Q
	gaVURDas3pIyKa0UTbiN5+BDKarA9F5fyqQmiXUSWMzGZHwWQra7zbyGToCDsaaq
	S/YBwZGcOVU27OapagVHVRmniFScqWpxzpD/lU5kRbur+ClbfHLXJXTBdZLv58s4
	sGOB5lVvsqHBQyVhBbyQy3q7FpW2r4LbM43wX+AEl9od+LZA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0fg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:00 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2281562a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645579; x=1797250379; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=HiszwvtuBzXdqidfrMuESeOGBSpnsJzxKfI5qKlYbPRkaya6vGjk/SpiDnV5WveRK2
         /7kXdpOkvXMbAIeDQ/OQSLQCPea93OVqT3893FBLFjM714jv+lf3IQS2e+2GgV+QRnps
         XNKHHvuBhnsjTo7rbp2VbPzgyMOsbsJXOlehAGkpJLJ1AL9f2aEm2k5IMgMpoDn3m2of
         LW9cWVB0G+guKocgbbK1pySN0yeEWnwUXD04H8z/SfC1A9+l4w/e4vmOnmN0FyxQ7jCQ
         XvucZWIp/IaYmEE53uFLhRK7ZJeswTImpsFgH81A/orahaRT2m8InbuFEIrtmuAcgY5q
         gUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645579; x=1797250379;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ab3jc8vLZ3YA/KDW7x1hVbyNs4DT3po2vxVU+VNIWuE=;
        b=ngN/ZG8QgneV906U3Yt5qSoi/jc6jxY1027iPY/g98KwFkZazVfQ/jnI1YumePuEgq
         fIhsUkwc7gpvCNinV/fDvnkBVm9eeRbupYsmIKgUUDzlMemPqxkXEkLNenOTgd5jmuR8
         sCwJo+8+kneCWHzUXoG3BG1G8hup3gZHmA8ZVs+nbRHI9VePfwtWKC7DGXf3bmJ7EoXt
         f45zEDLRiqkVDYiJ9V+NrII1URdk0LuzdPzNbN/5F/qleZwQd5pQXmXuwsj2P/zEcm4H
         x/AeuDbmals5oEGQHzhoMvWgIodX3lT7cny/JiYlzgPa55wbu24hDtCKqjeUuflPqyAD
         blgA==
X-Forwarded-Encrypted: i=1; AL+hErHx/WsHb8o3s55EDuPWZd9rlIw44YnuUftVI58IPyDnALgCHuClamGCnFg1NvdDm6a71YqhybclU9gFGGR5u6cu@lists.infradead.org
X-Gm-Message-State: AB4q+uF+kizS26gXS532kxNVEnc/HrPawi2Jd8UfCbM9eo5pa/BR2NEw
	TGUXvkJ9zQAgE+9wwi8Xd8Dibo3wXGwNHftoAIu1+bYHP+M2r3lF0vfwJ86a2B6WP18h0hhxcyS
	JhLnEedExsAKm4ldB+sShT72iasv1gMImkqlFRHUsDZbE2vmpUSB5z1P8AxFPPD7wgC2mFYeoCb
	UQAr1rBbwVdg==
X-Gm-Gg: AZFdTZeBLx0WXSKlzASFtpM508U7fyqCfHASq4VHiiYj1nqAcZHwpCIZ6sry4gmD5An
	Ot5ONns26W97wZxUHQD132FUHSHEMDO4YppCQ8AIwKxZ2wWNt16YVM/plLY8peSrM2E3g2Llw8d
	netc2wLWFjPn4KEa5m2BfxZJFD6oEmcUJczN+hVokFXxdWtE7D8E7bYtqffDv0qUJbVRf5oOJP/
	cbA04uUyF/bTNilzxDYgKwukdA0O+9UnkofRiRF7t2C08WDrw5VqQbRQ8YsWKGJGX7UweznARkQ
	L5GZ9CjIS6Ehgp5d7vg2HnAIyuBJ+Ci/97qZYZmCTEFaNQgLMxTJxApwt9gZuxXKN82LsxXz3jI
	fdjoUObSOt4uBKLu818+2iXSIP+S/wU6ehe9Qq6RaUHCTJEPcAZfMJyQ0rifcSDPGlWtFKRhQNu
	CcHw30fybf3NuNvpWS+8JPthqIjLeJAiDm
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234671a91.19.1796645579283;
        Mon, 07 Dec 2026 04:12:59 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b5e0603ab7mr8234637a91.19.1796645578727;
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:58 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated safety
 IRQ support
Date: Mon, 07 Dec 2026 20:12:45 +0800
Message-Id: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAL2iFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbnJiWWlIZn5ZZoWuclmRgbJhkkGZqYakE1FBQlAoUBhsWrZSXWqI
 UCxEsLk3KSk0uARmjVFsLAPwmTvtzAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2324;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=2YxtjM7oe0az8mLeFDqn1cYxP3H66ZsMd0rYGZZkyUA=;
 b=3HplnLgKLXPA2mFBATInRMHRf8i3bHBtktbh8AjObsOHVzI4MiZkzZFCOhzPfVkGxOJXtoZx+
 /WhT1ajzi02CwHgH8X3iLUAk75Z9hCByi80bxConONzo69LDaf2eGi1
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX5d6yh20FXNtv
 7AybVprjdpwje2PB3ycTXbo3e5QnGU5M0A/dvv1fU8fn86hXRksXRyvO4UGU/gSaBYSBDFJpXqk
 Wt4C4F9ZZPSPxlYqjqdp/BKVeEtJbiQ=
X-Proofpoint-GUID: rZ7bDmba3J2yawi075zZTsjCrcFbzE_G
X-Proofpoint-ORIG-GUID: rZ7bDmba3J2yawi075zZTsjCrcFbzE_G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX96/YGJj3LdSX
 z7HjsrgIdhQqD5wfw6MXnz4UvLf8ZjFjZy6yOyn7SZvZuiigwpGeC1J+Qi8fKw40s2gMybqtHSX
 UzE/L0iaZ+YgE3Td5Z2P8Ento3uan53haatLsZ6C2BCZ6lWeUhAR4Tre/ab1piYRNeHB/UoWNXH
 l+9BgSwFKYQp8UXlqiIZxclh4+WPBKZcE2rr3tpr/3hS4S31VftXB3qE7tU5XFH1AamwtiXm9tA
 FR9DbXrnQQFltrjTE7A7SphCKh79EYEsnmZJAlShL6ZQNlsOjyUXbS+nd3mIUveGEfKE/0OTP3x
 04kM2x2XTY4a2E+kPpO04RFb0sxFzBX6QhO9c6DnlmQTZI04B09FlF5/9/gjdSbaVZjEMbZDhVa
 Kk6ufnOjsV8MgOqEurvjIClStUmwtkPysgJNCyeOoXOnO9+H3BwvnFZ9fzhX8xlm8euTTuCEF8C
 y+GKDiMxfSRxW6Ae5fg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16a2cc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IYjJZdVcGDzRIidVkBsA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1011
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041301_986212_67C95D89 
X-CRM114-Status: GOOD (  13.60  )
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
safety error (TXUES), stmmac_reset_subtask() performs dev_close()/dev_open().
During dev_close(), serdes_powerdown() shuts down the SerDes. When dev_open()
calls stmmac_reset() shortly after serdes_powerup(), the external PHY has not
yet recovered its CDR lock, so the GMAC4 RX clock domain has no clock and the
DMA soft reset hangs. The fix registers a fix_soc_reset hook that enables SGMII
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
IRQ registration, then keeps the safety IRQ disabled via disable_irq() until
link up.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
      net: stmmac: fix MAC safety IRQ storm before handler registration

 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 21 ++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 4 files changed, 136 insertions(+), 28 deletions(-)
---
base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
change-id: 20261202-safety_fix-3fb031b0f589

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


