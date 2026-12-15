Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B7B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xPGWWzfl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjwu4Z9v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KI6P3mTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=; b=xPGWWzflZeDJEUTNYqdKDGEHd8
	U0tZAEctE/NyMjt6Lej5H6Q7QZhJlkdgljB8rw/ft4UMbnv6cst0xoWnbDGmKdBSy1dJh2z5U9EAD
	P94DOVA16eM523fB/tLDTo8D/oXeO6XWceRzu8jDdf2tkM6Q61HOlzkWBWYIY6f1XpRZ6EAJtVSIo
	pz73D6mmUeagj3L5YudkOVob0wkbZcMUqvsIAd8WjQcOr7fskRdeq3C2BPydwaiUMlynF8ta6a49E
	y56kz1xjXlRd+CfFc1Vw4eAp2betH3bBZ5YGKNx5lhwl27mFI0MSutYJsLpW3M2i4zcAq/MrN3H55
	bR95YSug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ33-0000000AEtd-1FDd;
	Tue, 15 Dec 2026 10:46:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ2z-0000000AEsb-3zdW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:46:19 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAdLCV4029563
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cq7ghAFT/qhrxh1dKRCukL
	IrFX03T/g80iFbq1yiEqo=; b=bjwu4Z9vp5IhHkrfoz48ep3QTTmeF1NiOThzbX
	qnHQmQT/GSeq9RYCB6u5Z+BcuVVYlRz1ooYJS00JaPe5PiqcPyrTKj1cwq75DLaB
	+0pO4Y2oM3NSC6p9phfc5gkfzGdSYzWnb1TKYCf7IjO9MBzeKnclIFr/LiigbvNo
	IiIU8sJMi0BTkXmcPnCpXCPXaipqsP3A8NgAnNMie1w1tuN93VX7W9+n1uDOeW+6
	eJ1Eu5Hfj5YVUDL+VOuE+wah7BylvgJyVCEbEpyBLroUYRYvlrDkdrJpEe9Sf4K1
	jEpsrT+vuxsOwVLifQZpwD7UWzSHKMCjcPFiUtZ8+qSFT2eg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09bmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:17 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc37ee6562so91900137.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331576; x=1797936376; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=KI6P3mTV7RJgc7XD8oIodlSoQJYmPhmcdP2L0ht40p5k8xodK0HwyJ1atek5sig46p
         5VHC9iXZAlHpvTEat/1qV5hYJ7faDrP4L2bhs1kxyhh4jf+bu7YmcfEQwcFN3ztWMsRA
         YnB7VKu7W5fNZ3JVrmyWLaalKjIJzrSxchyNmQAXBGk0uZ1M4RtqSpw3vDwxPRvAfEFx
         4qKu+6C8zHlp9KwkCLc0lSp4MnxzvLpIHdHZT/njz5X46026CiRHfplO0s6NsVlLl7iR
         NUuo2nTvFOn5mVA7aAK2QflA65Z357M4akTSETI6wsnPMm6bPy8K13VV947crpK/6i3J
         MYDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331576; x=1797936376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cq7ghAFT/qhrxh1dKRCukLIrFX03T/g80iFbq1yiEqo=;
        b=Jsw8vi+xt7cafIcB2FieGHpxB2ZdJEJya+MECrMZLeM29ubDSCnJnZdVKv5LOOb8C+
         2dEQWxmUNlk5LI8Od/+hhNQCISKWe+ukyciTI0vlBUVOVTHpM980VXUQkMX7GZANwfwu
         RrUv+Ystx4OKYNdX7AIdShD0MwR103wPAAt8/+XjC3CkdRs0wff+XUJwJ+SC7JTRog0y
         nfv07rDHjZIe+TgCqWvPnq+0oDdX3xZbdoxceliU107qt7cnELRS84bwRm0JgvmyTkZb
         JyUnGbFj/c5LCqIXRBWmKnJs1sjxA/dGErAlaqtWikkLTAyQkX6iUSFZN+AN9NFcJBOf
         abfw==
X-Forwarded-Encrypted: i=1; AL+hErHRCeZuVu+INZz7MgoDwgwduEDF2sSwp20JR015EJMZHr3M9R9uC4+A+JQR4999ixQVlZOEa9vntEQq1yT9zn63@lists.infradead.org
X-Gm-Message-State: AB4q+uGP3WW2Fs3rE5wZZ1XX0Z1u7NU/7Z1/+EIwNfwp5BbedYMwhkF+
	DaBhjwP2S1TJSWMnFUex/IQOculy3tVeyljM6VuhsbHyvOqdn8pHMkYa9hTBvuIy7/m53pAigN5
	81cL+pYU71Flz+ZUAcvS211zo1EyGlHM5k+BJZbBL8te+iv1gddVthyPiRvBZJ5ouqtFq2PCrAN
	U98Q==
X-Gm-Gg: AZFdTZerqsLVN7k0YgcJ3u9Ybjmcd5ZSiZA1wwZhbD9V96omtuxkWByjylMmQNtM8BW
	YUNa0vb66U+alP/yUlUGpUiwIkuzTcbM4SlYjlKS/bLQiddjPLY4JyrGnmW3MLCxEC+Ryn4jvNN
	JQBh1yOZiOzwt74qk7hn5z/7H8qRKOM2oU4kvOeqOt3oW400UeZFN1y/NmYJkbZyleoSfgyYRl/
	Nog9EKEFV/zGej/e+2z7mX+1B1emJbLu3z2v4dUsaJW+7Ic6N29tZTsZcrXu5wfR1eZLo6O4rVB
	HC9PXZL+ZXkRQec8Stw+/IIbsum3brY5e65v4w4AVIJ74Y9Hj7q2bDm8w+5KYJA3SRHAZx5hqiT
	5ziFsAJP1PKWZ7Ts9uIYWzzd1Xc2Zrh6Js8RWbba4YnpjxDpjIYBZtz2G6sRZqyG83ffE2w4pw+
	Q=
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661388137.28.1797331576226;
        Tue, 15 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a67:e713:0:b0:7d2:d65f:b479 with SMTP id ada2fe7eead31-7db8e167df3mr3661374137.28.1797331575648;
        Tue, 15 Dec 2026 02:46:15 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29591fsm2904724f8f.54.2026.12.15.02.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:14 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Date: Tue, 15 Dec 2026 11:46:00 +0100
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KuEv3YgiSI2VyldhHG0Q2uUJEhAv
 Huh7wDvQpGsUhDMhSynFt0Tguk7A37HtArpjGDgrR+dd45K3bbIlBsTf3f+0KKNDktD5HHurTy
 mOKEzOLIs2v7zE0kqJWkVr/v+AWGUyGZzAAAA
X-Change-ID: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXzEJyprstSnxQ
 OUFv6z93fq7XcQFgpFsq7ImFpXb9aDH5qr5XT73daaNkMqiRFKdpucDgiML9/KoYUBaS5VNopVt
 SNyA0m7U3FvQwqgGq0e3kNex5rAropDekbqO1RjsVn57l7fmDSVcHYDhprnc6m28crPGlX9VF4c
 kD03em6d5GKKe1QYOQzRrMJg7bVVZhYKA2pl+4pchDxtDmnUVHln7sKwHkhovfCPHjJtVuFkR0W
 7oDwVW0/9fdgSNTbO+6MgaBQAYsgAgq6YisLw3HMTY/lrqBSykR5PCgX7AlUsvBvbDPVfdmiM0D
 2PxxUPSC72FlxxmZ6n2lB0e9XH2AB+Jd7rEnhNVgODqBZ9vwt3qGrHciTXjg2tEkd+ISN4sCKqC
 lNMIt2q0acohq/wGS2v0FC6dtzlD5e+N7KuJu64q0TLRKm5aikbVunGehiTReupt2s19Ij1OLS/
 VbFB1oo7iCHPNhm1Oig==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211a79 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GSZ_aaFr9CW_KNNNJI0A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX7eEB3BzbBqm2
 31/tjokvC9qR8gs1BXX6XqmioFAiCXwXtb78S2uzvb9FzDKRLDZJrqb3wPNc/75t9p73TA5B/e9
 d3oe7qitnR0VwJsdYgPXS/+3Prn0dIo=
X-Proofpoint-ORIG-GUID: nX946oBfYL5rxQV3oFmSB4NOuWYcrNzr
X-Proofpoint-GUID: nX946oBfYL5rxQV3oFmSB4NOuWYcrNzr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024618_340657_9AC48653 
X-CRM114-Status: GOOD (  14.36  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a preliminary series to fix MAC/DMA registers configuration
while RXC clock is gated. Please note EST and PTP configurations
are not fixed yet.

---
Changes in v3:
- Fix possible race between stmmac_suspend() and
  stmmac_set_rx_mode_async()
- Rely on stmmac_set_rx_mode() in stmmac selftests
- Move selftest changes in a dedicated patch
- Link to v2: https://lore.kernel.org/netdev/20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com/

Changes in v2:
- Fix rx filter selftests, including syncing rx_mode after the
  promiscuity change in the flow control test
- Drop Fixes tags: net-next preparatory work, not intended for stable
- Link to v1: https://lore.kernel.org/r/20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com

---
Lorenzo Bianconi (3):
      net: stmmac: implement ndo_set_rx_mode_async callback
      net: stmmac: selftests: program the RX filter synchronously
      net: stmmac: keep RXC running while accessing VLAN registers

 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   | 16 +++--
 .../net/ethernet/stmicro/stmmac/dwmac100_core.c    | 10 +--
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  | 15 ++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 15 ++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 81 +++++++++++-----------
 .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |  8 +++
 9 files changed, 96 insertions(+), 69 deletions(-)
---
base-commit: 8985a8c567cbc71b6645b7c24dc20b5d1df8886e
change-id: 20261211-stmmac-rxc-clock-fix-p0-4ac6d30e98a8

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


