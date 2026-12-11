Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DC5606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3TJmvYf5;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=YTjNz3PB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2absNfHB/wXZ0SlMbsCkZ9UWxtvgQQBgFZ4p0wvjWhg=; b=3TJmvYf5w+I9AAw9nplWXacb60
	78xTFP8GXoCee6GBmdFRhd/4wHjvT4Xda4iNjtANLTbPo2Y2RYj3LtQn1ZkxFp2OVgrtGn8O0TOe+
	Ng+cvizgTnsh2Imynp4l/ucxWdD4lfF4cOaSW2Nk10r1ukt+kn89EyDUY6hIbH1xZbl2Ox6jtfv0l
	kwUfoHtQBE97FhD701mV0CvdxnOl3Yg3is7b9y/UlgkPZFv2pDwd7DW/SNkjUSjRvFi6hHTHuN6ki
	Oa3F6kYhkmh9mBwhkX6GNdhgn05I6sDVbnXixAfHx0EZFZGD7gkdYPIvSyYM1qypB9bfpx2V6opis
	LU6/Dx8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp8-0000000HNWl-1L54;
	Fri, 11 Dec 2026 06:09:42 +0000
Received: from mx0a-0016f401.pphosted.com ([67.231.148.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp4-0000000HNUc-0AY0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:39 +0000
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ub9v909111;
	Thu, 10 Dec 2026 22:09:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=2
	absNfHB/wXZ0SlMbsCkZ9UWxtvgQQBgFZ4p0wvjWhg=; b=YTjNz3PBdlGMoWlvB
	+fdpWEmcuIbzd4KLX1ce83Q4fN1wzYn8o7B6p8AVIiWXy8jMrWIWBhAwGwcXrr7v
	hTQwtNQ5wjNc0hLErEpu16vQw+D+AkDClD4KF/jG+UhBCXrDxOJSY23YaEYVHnqR
	ojJBGr4oTUtbtw+PdbY8wgnhmbcZANS0Z449MHfpzBG9oCfPEbWj6qIXS4zRV+Tn
	s5VYDggk3bTbpTJz19kaWFOizRzrlitfCBftNZWc3GaQi8sj2xXdEHO1DtxfW0ZT
	oD0n8Jv2Lqwl9C7DwfwzYK09oE5sXKj7z2is0Qh3P/KmeWxUdXlA10dbIJuzHt2Z
	TXF3w==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc5rc5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:33 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:32 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:32 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 23CFF3F7091;
	Thu, 10 Dec 2026 22:09:32 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Andrew
 Lunn" <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: [PATCH 2/6] arm64: dts: marvell: cn9131-db: Fix PCI reset-gpios property
Date: Fri, 11 Dec 2026 06:09:19 +0000
Message-ID: <20261211060925.1324058-3-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: n5mazTLLJ_lcA4a2iyL8noNg98b8e096
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1b939d cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=ltIRbEsdnDUcytE7fi4A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: n5mazTLLJ_lcA4a2iyL8noNg98b8e096
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX/vZ2pObzXG2n
 bK16TN76aqo++vpFuSBfJGOBU8gscCbEh00g7OpRB7kNFuXQpp+l2YOBnZB3WMmKnUnvGoLX3TV
 OkWPIM44d/8p5YezS5RFwB/A4xlFlEYrcTpuTEDUqlJdS4WRqBUgG84XX4jP1k/DqbHxRlEMh8u
 Fa+Omsfw9/SH+zMKlK/jTLmRDEGNWyOHnl55vqMJ6ClZ6uQPO9Sdw/ED3MASmUYgg9pG2a/CKkE
 JWOGxJn4jGcE44vypMLFgCx4huGM2REwe9MAWLFmsW7EXtVN8RgCpd10Cd0VWnOLnLvtXXlAG/P
 /LfsIP0zPaOlrxffbplDoc5Ef6TzU+wNrgPUurQfq+qGLhQ5oKatsLt91XlmyTsjI6slvWd5ikw
 vi0Ce95iRJG15Ivma2p86bhze3A81ubkvaQZRS2G4KcKDO/oB+2tvYYGrpnrVrdwdUqe5Mh3jwI
 meqWFZdEZInZsAtls4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX+T1wRfW11N6b
 DBazBfQLi4LGl5TEB12G4Gn543Gxjw1YBcxl3cqPxAQ0IojHjuOzwavM12r6qPgiBhY6jvm/xhQ
 uJX3BJtIwFduUOkSYIcwbZ3piSH43cM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220938_080750_D5054B91 
X-CRM114-Status: GOOD (  12.41  )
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

Use the standard PCI 'reset-gpios' property name instead of the
vendor-specific 'marvell,reset-gpio'.

Since the reset GPIO is used for #PERST, the GPIO flag should
be set to GPIO_ACTIVE_LOW.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 arch/arm64/boot/dts/marvell/cn9131-db.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/marvell/cn9131-db.dtsi b/arch/arm64/boot/dts/marvell/cn9131-db.dtsi
index 26dc91c88677..3eb848c7ef78 100644
--- a/arch/arm64/boot/dts/marvell/cn9131-db.dtsi
+++ b/arch/arm64/boot/dts/marvell/cn9131-db.dtsi
@@ -114,7 +114,7 @@ &cp1_pcie0 {
 	pinctrl-0 = <&cp1_pcie_reset_pins>;
 	num-lanes = <2>;
 	num-viewport = <8>;
-	marvell,reset-gpio = <&cp1_gpio1 0 GPIO_ACTIVE_HIGH>;
+	reset-gpios = <&cp1_gpio1 0 GPIO_ACTIVE_LOW>;
 	status = "okay";
 	/* Generic PHY, providing serdes lanes */
 	phys = <&cp1_comphy0 0
-- 
2.25.1


