Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C32D606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AnSVQXvc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEfgopRs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckjWwe7c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=; b=AnSVQXvc573ZRXgUNx8tc1WNwA
	SGmqJIJd5h9AXzTfjgUdPaP0Iyb4o6UUFGpXPwqNK/VUjYfwEZhnNpNAAWmkOkmxuD9cuPcFmBVGQ
	Hmbf+fjZO633zbzaMZ/VSZLDpcTaCavWCY3RgrrcCaQHpN3LEWsXbOtfukkkVcEXaHh07bY86inx7
	E1OeYBY8nG5c4qk3EdK9IiFIKvSAM30qQJuP3L+XyYWPXGIX68O0OCe/J5CExxanEL4Fs0aOTrTug
	0nDw72j35Vx4acurNzWaauQl3CzxK/pXIlF14m2cGU2I3mH5jv+U1MK699AlNafC+3GRkWrQGT1cj
	kPgciVXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY9C-00000007Nju-1u0C;
	Mon, 21 Dec 2026 07:49:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfY99-00000007Nio-2sK7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:49:28 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL628IX3319094
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=80p85NRv4zWCutk/9nyNLZ
	RhoONsU3FxUONFFYZ6uyI=; b=LEfgopRsAUle8bA4fElqgUtctY+tZo0h0OVQNl
	KaZOfOfakue+j7MZfDge69/C4OUsA9c+bF8hYfp2UhqC1PcjBa0TwDNWQG/YGue8
	ZvM/vMy2bvhCrZGrEZduD2SgDxMH4bVorY86DrHY97aOp19rmfCIVexporlJQfXw
	6PMTIMk5BxklzteAX79k/nM7ioSCxMHjnor3H/JEeRqyiMAjoDR3kn68XVUGAF9e
	hHz+OYV6SxeC4V0uxiv829bUDTeFNU+Y5+nAyVv2/zzz9rAKnF7jx8OScKgPfSDZ
	1gSS9957yRdlFTXcC2KH1ELCIoaSM/2RCZmTWuz8FtpzAxwg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rauu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:49:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f596583959so13878245ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 23:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839362; x=1798444162; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=ckjWwe7cUa0FKC6yN59SuT2T8uTmbRlV0wTGndJpdPeRQhCFOlzgRNzMip/pH1RIQO
         9WkWfp1iyiH/GQpJeBDeCIY06YvGVB58tAH3e/nnN905XlG3OCGLe9ILXNwdW+4fxihA
         g72bEDlnb/n7aPsi34XATTM5ZRKuyx6TT5Yc+Dt7hL3VVO4LqQKwEt70UllfBc1cDTkZ
         A7zw+Hah6aF3Mk6XUImgNtK+kCMVrWpTUG5lOnpXkRS0TRw6PeOIVtnVVPiI/IF0REJ9
         UCfRWSjgdMyStM0YGfVZ8qma5YCVFgG134nsJrfkMfdJiGZKFFOAxJ0n+ettvGaKtXYx
         s3Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839362; x=1798444162;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=80p85NRv4zWCutk/9nyNLZRhoONsU3FxUONFFYZ6uyI=;
        b=KSgybMqa0XayTpiTHywdKrXasO8pfgAiDx7j+E+qntKUT4KlTWqMrerzZy+k75SaEy
         2txAk5IRU9PU6F0tc1B9mAlHI6+1RoyJ2ytz+dxXmgzOOfMnp7LLd0azmvQh8vekvMLZ
         PsVOau8hKAT/98fVk2Uizgk1/7eM/GGBUCZROm/xayIR63F7OXga7l+ZzZIPyk5xf9Vg
         Y9y93zKRDYJK1/l9oQuSU7PQq/fRzpKRELdTxZUoAMbLwrVA9i7/oiPei0eAfRaGzdlf
         NLxa6v3l4seiyLC7f2Jcf0AMKeM0og0oUfiB+irpSMOA/Ge9/uVc6aMs/McLTc/Q6Kua
         lJeg==
X-Forwarded-Encrypted: i=1; AL+hErGdrNDOzBa03GGqyVIOzXP2d8XTeguTaa7axqfM8BpX/Io5/NC/a1Dy/EnvVdEQPgJGzQFFm/j2e8cINtERYpPy@lists.infradead.org
X-Gm-Message-State: AB4q+uGkMgyaoVfrsrHXFrSKY3DxE0tUzUxbZntBR5Fmm25FlP3TNAhr
	ake1ws4is8a3z5St9YGogou1RDkOnu1Noz5iDoxcQVb0iLrpDaN6xZiltsX6Id0oYdUmznguu3a
	3UfjZuzZVUPZLc2eF+cdJVuhqgFLgWU3jQRzGCdGMvfNhXwohUbSCRWiKAqK+9WOCOPoO2gdfIq
	KlUw==
X-Gm-Gg: AZFdTZdnns6glII3txknhr7byEhwuLo35jrBZdFYpjACb/iIkz2nO1WOTeZoxW2lBr2
	Mple0pJUd62Mwhr7PGPZiJ8lZrrlyAc6ttwi//ER7VbJ68iUxamEZ4kRyQkNI+XeM5V47aT/pZF
	zGNxcEGO1/uO2ieDoN6ECUPCQ9VAQQ2AkCL8gAAxzPagr1SbXqEUBZ/g8A8zQynLDycjgia9BN5
	2UigKbZ302QoBP2+y1DDujaFRKyo3iMLal2Nofp2h8H+cjhak+F0UEsZ+TwtLCELhoDv7srDdGM
	BrjsEXCNBinm05tDEsb7vg7AvhqvBNhpjYHS/kXafDrU0kMujWT9V0aL+Ixfb/mfImyvIc0/j0G
	sTmFNHwHYoNyMQl6UphxQoQZ4vQGxIf1IgiRkrNEKwvePhtlHZH+OdaQTuxHmrxzclzHBl3hFoR
	xt8PiWNnndw+phCnoo
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981495ad.29.1797839361572;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
X-Received: by 2002:a17:902:ec84:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f741d6263amr11981305ad.29.1797839361091;
        Sun, 20 Dec 2026 23:49:21 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:20 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH 0/2] net: stmmac: add FuSa error reporting infrastructure
Date: Mon, 21 Dec 2026 15:49:06 +0800
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPLZKGsC/yXNUQoCIRSF4a0M9zkhpQLbSoSYHRujGQfvVYJh9
 p7V48eB86/EKAlM52GlgpY45blD7wYKo58fUOneTWZvTtpoq1imyQdXsOQiLlb2riXvKhpmcZB
 Rcn71mSHKRmvhD/FodKD+uBTE9P7VLte/ud6eCPJN0LZ9ANWHSLiPAAAA
X-Change-ID: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=2781;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=XMHunPjRtW0Uo0vXiHQ3iVjCZW5lZs2L/mYw8FVIiY0=;
 b=imab+MbcEMQ+oaoTIuD1LjohVpB6DD1TYknRkXW6OGv7GLKMiXPA3NFnQbt9smX9yVj9CrGkn
 jQTxlbJaKpMDa4AD3CXOtJ0ufrVfwWS3jBytcPTb5FEITYoKfUQ07bB
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfX3LIKMHQg6SkX
 l7fUpeCzk7a6Zc5jJU3ziiFp7oM2CWMvFwrzTccajPRNgEzuTYTShmqLzGpgfKbhhB7lZw9jaLh
 SUMQCiTq+pDHVChPbVj1RGytusx0B7E=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28da03 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Rz6NB3Hfx3r6ZN0rDR0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: VQxpAl8o9zh_USNltMAPszEbrHvGIsm_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMSBTYWx0ZWRfXyMBM3lyGrckP
 iEg63zp3thBjrfPSd0fonO9fkkaqpS0J5yuvFioeck8vsk/hknqOC/fsWKo+FUevfW3ArZqPuEN
 n7v3ogS1p3tdnTLTNYU68ujDk4sgfKmknAudh0tB6zlg7l/wfvcF41bR5sjFUtuY0gHg4VbBkWo
 yus2xAevO+4NwgLfA8nVduGrIvNHISzjtF+UOv535lGDmZzrQylR1btK6reScwEVcFPRdShqt2C
 qKXxlIhIK1rFInzp7Gf0ohwL/GBWEdi641c53QWyrXqE9cp5/whoxj6wwxHpHw08sCu2QOatpYZ
 B3lzj53BlDEnQ9DdioeqSE1g7t7TfSZAjWt6tLi2EcvbKQHkmSWMIRl73OCKwRljwAPLcV4V20h
 sX5iEaoo4i5XGdjcrBUBTSh+l63TeECYAgPV2vtw6sGVya9pvVLiUh/XT1LwebgMT+vJt+mfUDH
 qv61myHhYCSWWjinlzQ==
X-Proofpoint-GUID: VQxpAl8o9zh_USNltMAPszEbrHvGIsm_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_234927_853766_356334E7 
X-CRM114-Status: GOOD (  14.84  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Functional Safety (FuSa) applications running alongside a stmmac-based
Ethernet controller need two capabilities the driver currently lacks:

  1. Asynchronous notification when the hardware detects an error, so a
     safety monitor can react without polling.

  2. A controlled path to request a synchronous full-device reset after
     an uncorrectable error is handled.

This series adds both.

Patch 1 reworks the safety_feat_irq_status() return convention from a
single boolean to two independent bits (STMMAC_SAFETY_UNCORR / CORR),
introduces STMMAC_FLAG_HAS_ERROR_UEVENT as the platform opt-in, and
wires up the error reporting path and an ethtool .reset callback
(stmmac_fusa_reset()) for synchronous reset.

Patch 2 enables the feature for Qualcomm ETHQOS platforms that expose a
safety IRQ.

Design notes:

- stmmac_fusa_reset() calls stmmac_release() / stmmac_open() directly,
  consistent with stmmac_reinit_queues() and stmmac_reinit_ringparam(),
  rather than dev_close() / dev_open(), which would trigger IFF_UP
  state changes and would deadlock if netdev ops locking is enabled.

- RX error promotion to FuSa events uses a threshold counter
  (XGMAC_RX_ERR_THRESHOLD = 16) rather than triggering on every
  discarded frame, to avoid flooding the safety monitor with transient
  CRC or checksum errors.

Hongmei Xu (2):
  net: stmmac: add FuSa error detection and uevent reporting infrastructure
  net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: add FuSa error detection and uevent reporting infrastructure
      net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

 drivers/net/ethernet/stmicro/stmmac/common.h       |  5 ++
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    |  2 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       | 12 +++--
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  8 ++++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 12 +++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_descs.c   | 34 ++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 37 ++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  2 +
 .../net/ethernet/stmicro/stmmac/stmmac_ethtool.c   |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 54 +++++++++++++++++++++-
 include/linux/stmmac.h                             |  1 +
 12 files changed, 165 insertions(+), 8 deletions(-)
---
base-commit: 30c32ed49bb6dd9c786612372ae651273ebf1919
change-id: 20261219-stmmac_report_fusa_via_uevent_ethtool_reset-9f99ea4f521c

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


