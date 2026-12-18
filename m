Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983CD606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NTfQpBJV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAOg0hYx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J2gDDYi0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=; b=NTfQpBJVVjK6RzlAl1R2TehlWf
	YtfOktmqdVnnZLGO4DJxMvCccj4kf3/dGJE8o/wyygDA8n3ylJEcDWdHfXuRoavEI1EXRNTLkAW4r
	7ZdegiHPSBaO+7iLa/OO4vNtwvSO8yK/qpIZGdf+zPDEbNtQcibkOy+vDatmemNnjNO2MYSFM5wH9
	g8IfKHfV3oZ+XG7UXN5Ys/6fAMBYeKKl1HYnaIAnr0cN6lIZgpXyhDiWUeiJ5VFI6Equvn2yj1jOB
	K9MiuBu1DcICg13l+GmOZO20HtFewiWCCqp/XIcm+hU4l+6ifERCvRf1U47q7xqge5abNE6Gta4rI
	Hq5aGHMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhZ-00000001uQq-1FPd;
	Fri, 18 Dec 2026 09:56:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUh7-00000001uML-2eYq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:29 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDkO1837517
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jLEpwpVOdc8ewWiTpz0Dcw
	IqPYszBnPecrVw9X6Yd14=; b=fAOg0hYxFwySvEToQsLQxHzm00TnCSMESOqp1c
	jpvsNl0ZhwbJPudWnGcEUIEJqtN8Ic1fXmk95BnlKqqtFSpRLUPFr+NBnLla+l2S
	GSJ6XDuH1MdC6ytFfxLO6Prc4EeP5xKKYTAZ57YhXq02bgknonQEPgzu5X3xBhaL
	I0Q5DiMiwR8wGoI5/u3t1lFi7i5YTShuMxdy0TxCkRvTwLjHHX+j+gQQ+kiq2ACS
	YyngWxlMr7HHiBEDK+YnByDX2U6bAc4dSEqrd4RnP/siZnVedNiLFIh3onOA0z/2
	CgY26xHagv/xpuWJfgBOaEsXwviKcFO8jUqKBawcuOTP8QHw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a20gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:09 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1394121b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587768; x=1798192568; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=;
        b=J2gDDYi0xlhHLUj0RoakVegPNjYzqFLnRDoRQyPkXDZFghrRBPitacV6g0FWSWbsEW
         BPhtNGCSpqadmG20iY6GfqphWgeBYBLMz52tqMnCx0+HAZNBeQgrVk5QYcD82/imdqw8
         MwgQ6DozWJAmdvZwTgCf95MQuu2X5RMrBinT8QHfKTiBVO7+/1yk3HhIOeK+CLMChn08
         6meSrOxGNzdwgSh3fQeBq/XyUjPp3eNBfmGl/aPZxKh9OuCsKDlbA/eoWb4KRBmGt069
         49Dbe+l2nArph9b/JGQcrhoSNH0g+FCnJEZDKwb5G/hkhMIs1SuF7R9/q2kO1a8TCi1o
         vCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587768; x=1798192568;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jLEpwpVOdc8ewWiTpz0DcwIqPYszBnPecrVw9X6Yd14=;
        b=ORvDilpW+cAf6SBXwTMDZ41GM1K6DKf1ggwOwmSEaMkPcqZQHraRkn7/0MRkrMVHx1
         F/L2YvFjt+nYAM7W6GXaNgEuJy4oewwdSgRHCGXPENYSVCGB3nDvkmdFoUYaaQrwfcGq
         DJLARo9uMLo+iraK62XPBu3HdQMceaVOpewyefEd3WZ0DqOutGBbYnhn6OHt5W6X8rcA
         v6pdsQt+4B83NLYnjnHOmX5wXbrDpRqbq2Xph6Pju0U5Jcg9ZgvMEWciLwwqQP6Tmp6E
         HDvNrTBdecyRwAhb5C863zngJD5ASfd2oqgnK9RziSndhJsRQDlrX6Nu0YGg+ucMtHFI
         AZkQ==
X-Forwarded-Encrypted: i=1; AL+hErGWypZVNFYFYqNpjuyl5qmCl0hy+fIqHHryYwkJnLVso2ibfZ3yjc3BgWw56ZYZapduHzC34pQnXoXkwh3NpNd1@lists.infradead.org
X-Gm-Message-State: AB4q+uFeVfu1ui3OEcjde0OOhNism8UMkG8zninlX8H0kiVeeJyPL5h6
	kKlQZVJzkkOk2R1Q4iulyR8EFMp3p8MWEQ031as99R9u6NMpa1kLK46b3Jp0XJgFvR/AMr5Kgaw
	OFPDvjTkW9fQuNqA28trhWMlZilkQnmycVqfdZqp4UEVbIrZYBTgS60ZVJ9n2k+ghm5Cz4Lwzbs
	PuUg==
X-Gm-Gg: AZFdTZeoDvwB4j4VAYSJTHYWR8LMMOteyqC+mpxBGmW90a2byD/3b1UU88fAZju3D9y
	7IPTs5A2ZAnBw3pBrS5W/FWIJezNt6+NJqYEBsuiarQdZAZ4V0xS14SS76Ur9TQqKEbzGwOVw/y
	73Th3tn+1QMtKKbcfV2RV3wdA1p4DInMBlGcO2SBAOuIQIhkk1lC8IIYnUOwnwx+TwIgZLZoDMn
	w8arWvwNbrRtFrcFSTJ5N2kP5Nf1deO9MVFwWlk1+Tex5Nb05z3BhdfoAsCkaKYfBIsiTE5w7Th
	dv0sitkPBrKTal5QjSPSKN/TK9blZzEEnXTX9eOOKmzGQ31JD/Qax1ZM5IBh/0/jIAcG8B9BEaO
	w/Chn2lZdFpnXXJG4vqaDHYEjsmRT1dU10qGhiX6T1HbBvV0kFkXGeRMbqIG0K7/KP47mOwKN0A
	n9gSzbfBNAANTb
X-Received: by 2002:a17:902:ef01:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f5492c5856mr44716245ad.59.1797587768244;
        Fri, 18 Dec 2026 01:56:08 -0800 (PST)
X-Received: by 2002:a17:902:ef01:b0:2f3:fd4a:720f with SMTP id d9443c01a7336-2f5492c5856mr44715865ad.59.1797587767624;
        Fri, 18 Dec 2026 01:56:07 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:07 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH net-next v6 00/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Date: Fri, 18 Dec 2026 15:25:43 +0530
Message-Id: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAB8DJWsC/3XP0U7DMAwF0F+Z8kwmx03SZE/8B0Io7W5pBGshK
 dXQ1H8nVAiQur1YurJ9LF9ERorI4rC7iIQ55jgOJdi7nWj7MDxDxmPJgokteapk7uNLCk+YeqQ
 BkwyoG8DAkYYoW28JXTyv4oP4HhhwnsRj6fQxT2P6XE/Nau3/qHqjzkqSDIZqa7y3VJn7Mef9+
 0d4bcfTaV/KSs78n3FbhgvTNKgq549kDd9g9C+jlKq3jC5Mq5Unhum4CzcY88ewuvKUKQwCMSt
 yPji6wizL8gUM4/xIlAEAAA==
X-Change-ID: 20260903-shikra_ethernet-ae7bee5e804e
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=8324;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=aC84zCn+qF5HaLPTYXdAV7x0q7B9hfyYcsNIiDKwryA=;
 b=iyzqJleEqbRsIFc8NAiegjh18czZgtZCq0FHtC7yFNSVxTBQjbZi1Pvt7P17zv05UdW0/rz7R
 DY8x3TKY8BcA3QY4VYDo1PWh72uHzcGtCFvTosyk/qpHTgr4ox1RhBS
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b250339 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=TKBBSSEnUQWDLVrB2TcA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2l/3iPqrNyUD
 dF7u2/iQtDEYWmWy2XAW7saJLWNwOYq3uGtcVvWz/Fb0Q1Ep1RTN6Msulzjzd2tWoZAEYuW19dQ
 61vSakRi5MqEkMIWFKOGMIf9+KSPg0VI2LLCiMU3jQYwHplgciF+0e8HQCPfeMbVFEhO1wqZsOt
 R/PtjCxkaJwORnni9h48uEgUOT2bAfOhAdIDjc8q6gHF+bvMfMCjz0Myh3uxroBvyOpikc+N0kc
 vNtRG4I1kIhgNa0TMqXIxPgmRRcNFGNZqnV1g9jJqfHRhTw06EIaZahlBQZIGfLCzD1GWkAbaoJ
 unF4IXMkKXIXHNbMHmNmncVSVGt+Got37eTjW9fteFKcfsFfIixXLCIXH9HjB1HVZOBflLNgWfX
 ma3f/IO+GDNRQ47Gv8Izb/W5zlHGy0Sq/ttSL7ua1+Va4SvHoVIPJulrPSeniOeO7rQrlkLQDNn
 C9Iw4IF4qiGs0tfC7OA==
X-Proofpoint-ORIG-GUID: dBSJQ0-rHSvRS1U9GNEMb-4VgozfbQ5G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5R9++DPYhzmT
 u0EOguIRFAA92nH2ipXrF2qR1s5yi0GO/TAXqm3pJRZ7+azsbEmdXa90rEpmbEQ1FJF6aiK3EEa
 u3lJMWPqbsxhKysgDvbLqtxBoEbNHKA=
X-Proofpoint-GUID: dBSJQ0-rHSvRS1U9GNEMb-4VgozfbQ5G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015609_735723_47914C47 
X-CRM114-Status: GOOD (  24.83  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series incorporates feedback from the RFC and adds the dt-bindings
and driver changes required to enable Gigabit Ethernet support on the
Qualcomm Shikra SoC. DTS changes will be sent out separately.

The series has grown from the RFC and can be broadly divided into three
areas: PHY power supply management, proper support for RGMII ID mode in
the Qualcomm ETHQOS driver, and Shikra specific clock dependencies
required for NOC access.

1. Shikra EVK boards use a GPIO-gated regulator for the DP83867 PHY
power supply. Patches 1 and 2 add supply management to the DP83867
driver so the PHY driver holds the regulator vote at probe. These
changes are largely inspired by similar work done for the QCA8081 PHY:
https://lore.kernel.org/netdev/20261015143849.483339-1-elder@riscstar.com/

2. The generic RGMII fixes from the RFC remain. As suggested, the new
flow to use phy managed delays is protected by a platform specific
boolean to ensure that it affects only tested hardware. Legacy boards
will remain unaffected. Some other optimizations are carried forward
(initial link clock to SPEED_10, common structure for custom
dwmac4_addrs).

3. NOC clock voting (patch 8) now uses dev_pm_opp_set_opp() so the
required VDD_CX performance state can be propagated through the clock
controller. The Shikra binding (patch 3) is updated accordingly: an
if/else block constrains Shikra to exactly six clocks and requires
operating-points-v2 and power-domains.

Testing:
The following boards were tested with the PHY-managed RGMII ID
sequence in earlier revisions:
  - Shikra CQ/IQ variants (with the TI DP83867 PHY)
  - QCS615 Ride (with the Micrel KSZ9031 PHY)
  - Talos EVK (again with the Micrel KSZ9031 PHY)
  - Talos Lyra EVK (TI DP83867 PHY, this board also has a GPIO-gated
    regulator for the PHY power supply)

Changes in v6:
- Select the no-MAC-delay DLL-bypass sequence and link-clock rates
  solely from phy_managed_delays, leaving the RGMII interface mode for
  the PHY to interpret: Andrew.
- Remove the obsolete warning for PHY-managed non-RGMII-ID modes and
  rename the bypass helper functions.
- Link to v5: https://lore.kernel.org/netdev/20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com/

Changes in v5:
 - Collect Rob and Lorenzo's Reviewed-by tags.
 - In the dp83867 driver change, clarify PHY discovery and
   supply-enable delay in the commit message -- Sashiko.
 - Simplify the Shikra clock-name constraints and retain the four-clock
   limits for existing compatibles -- Rob.
 - Clarify Shikra's RGMII-only hardware support and explain that the
   EMAC RCG clocks gate DMA NOC access outside interconnect-provider
   control -- Rob, Sashiko.
 - Guard the reduced 100M/10M clock rates with phy_managed_delays to
   preserve the existing clock requests on legacy platforms -- Sashiko.
 - Add a probe warning for other RGMII modes on flagged platforms and
   clarify the bypassed delay fields -- Sashiko.
 - Pass the requested frequency into qcom_ethqos_set_opp() -- Lorenzo.
 - Describe the OPP sequence in detail and clarify the implemented
   RGMII_ID support and QCS615 POR omission -- Sashiko.
 - Link to v4: https://lore.kernel.org/netdev/20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com/

Changes in v4:
 - Re-added the bindings patch for DP83867 PHY regulators which was
   accidentally dropped in v3.
 - Skip dp83867_power_on() if CONFIG_REGULATOR is disabled to avoid
   unintentional delay due to its code stub: Sashiko.
 - Moved operating-points description to the top-level of ethqos
   bindings: Krzysztof.
 - Added power-domains as a required property for Shikra due to its OPP
   dependency: Sashiko.
 - Protect the phy-managed delay sequence with a platform specific
   boolean to avoid impact on legacy hardware: Andrew.
 - Dropped "net: stmmac: qcom-ethqos: warn about legacy RGMII PHY modes"
   since only Shikra and QCS615 are going to use the RGMII-ID mode.
 - Added additional details to some commit messages to clarify Sashiko
   queries.
 - Since QCS615/Talos was also tested, a new patch adds its platform
   descriptor with phy_managed_delays set to true.
 - Link to v3: https://lore.kernel.org/netdev/20261017-shikra_ethernet-v3-0-26a8beb44b8f@oss.qualcomm.com/

Changes in v3:
 - Remove #ifdef CONFIG_OF from the dp83867_power_on() function. This is
   a result of the recent discussion regarding similar handling in the
   qca808x driver:
   https://lore.kernel.org/netdev/atCSWZQAyqvz62_K@aspen.lan/
 - Clean up the -ENODEV handling in dp83867_power_on() and use a boolean
   to identify if supplies are provided -- Lorenzo.
 - Patch 7's commit message now says set_clk_tx_rate instead of
   fix_mac_speed -- Sashiko.
 - Add a new patch to abstract away the common dwma4_addrs for different
   versions of ethqos rather than duplicating them -- Lorenzo.
 - Use OPP table to set both the required clock rates and power state,
   update ethqos bindings accordingly to specify how the clock rates are
   described in DTS -- Konrad, Lorenzo.
 - Link to v2: https://lore.kernel.org/r/20260908-shikra_ethernet-v2-0-bbe3389d0652@oss.qualcomm.com

Changes in v2:
  - Collected Maxime's Reviewed-by tags.
  - Updated Patch 9's commit message to explain the double enable vote
    on the "stmmaceth" clock. Open to discussion on how best to handle
    this.
  - Wrapped regulator vote for dp83867 inside an #ifdef CONFIG_OF check
    to avoid adding an unnecessary 200 ms delay on systems where
    devm_regulator_get_enable_optional() would return 0. The change now
    mirrors the QCA8081 patch -- Sashiko.
  - Fixed ethqos_set_clk_tx_rate() to double the rate for all PHY modes
    other than RGMII-ID -- Sashiko.
  - Moved warning about the use of non RGMII-ID mode to probe instead
    of fix_mac_speed to avoid spamming during each link up event --
    Sashiko.
  - Fixed error unwind drops OPP before stopping link_clk -- Sashiko.
  - Fixed OPP vote set in probe not cleaned up on error -- Sashiko.
  - Link to v1: https://lore.kernel.org/netdev/20260904-shikra_ethernet-v1-0-a50765996035@oss.qualcomm.com/#t

Changes since RFC:
  - Two new patches add supply management for the DP83867, replacing
    the gpio-hog approach for PHY power -- Konrad, Andrew.
  - Use dev_pm_opp_set_rate() for the NOC AXI clock and require
    operating-points-v2 for Shikra -- Konrad.
  - Warn on legacy "rgmii"/"rgmii-txid" to encourage DTB migration --
    Andrew, Maxime.
  - Updated binding document for qcom,ethqos and snps,dwmac.
  - Drop the duplicate "axi" clock from Shikra's DT; use "axi-noc" and
    "pcie-tile-axi-noc" as the only additional clock-names.
  - Initialise RGMII link clock at SPEED_10 rather than SPEED_1000 on
    probe.
  - Link to RFC: https://lore.kernel.org/netdev/20260612-shikra_ethernet-v1-0-f0f4a1d19929@oss.qualcomm.com/

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (10):
      dt-bindings: net: ti,dp83867: add supply properties
      net: phy: dp83867: add regulator supply management
      dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible
      net: stmmac: qcom-ethqos: convert ethqos_rgmii_macro_init() to void
      net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays
      net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
      net: stmmac: qcom-ethqos: share common GMAC4 address table
      net: stmmac: qcom-ethqos: add per-platform NOC clock voting
      net: stmmac: qcom-ethqos: add Shikra EMAC support
      net: stmmac: qcom-ethqos: add QCS615 EMAC support

 .../devicetree/bindings/net/qcom,ethqos.yaml       |  44 +++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |   2 +
 .../devicetree/bindings/net/ti,dp83867.yaml        |  14 +
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 287 ++++++++++++++++-----
 drivers/net/phy/dp83867.c                          |  35 +++
 6 files changed, 318 insertions(+), 65 deletions(-)
---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20260903-shikra_ethernet-ae7bee5e804e

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>


