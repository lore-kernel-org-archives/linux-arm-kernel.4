Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2325E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtD08mJG;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bwx4Goi6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9HOkzDf6EdO62KcYl0VPl3pRIitrAKCpaIbAJeFnCDw=; b=jtD08mJG+xN2DWNB1RRW/L1QnO
	efOeGP5pwkjtw1rML2BT4+5ghCzkl78O1vnp2W+40PN14PfLOQDbMZ5m3bz6ffpaAlAaRrB4iGrUg
	9v1X7To/fJKwy/+V1oeJQsLf7Y2Xt71g+GnA18wTWkyh12DvT7vsYosl1YJ1FMfmFRko0LQqBiaKy
	GZJVk5snXlxilyYj48HOrENsELxKIgQLUQ5gRKvzigrGXFWS8/nrU/OZ6EdhvJ02Jg4YffyYM061t
	06j/cVuWYNTOo6jGNTy+C15j6pR1s5yYLNdVI0oToTP9yorrcQ7A+OCI35b2waLVd34sECfrsRRt6
	oWEcAuaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpH-0000000HNej-2kBi;
	Fri, 11 Dec 2026 06:09:51 +0000
Received: from mx0a-0016f401.pphosted.com ([67.231.148.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpA-0000000HNYs-3MmW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:45 +0000
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ubA2909111;
	Thu, 10 Dec 2026 22:09:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=9
	HOkzDf6EdO62KcYl0VPl3pRIitrAKCpaIbAJeFnCDw=; b=bwx4Goi6rumzcPiK5
	DGOIQma1Ft9npXx9drHUiK3HBSnwFo/plUoflXCol+J6cta65asvR932FPqokouU
	5tMP2DuOMH5c7XHtcheBVxAT9NdDAhC44/jAyBDFihW6qYQv+pm10oKocS332Ux7
	wEPHVfDNJskro9y7cnxtrz78mFHaweZlA7tIIjs1WoHHXGJa2hdfmg+YRro1b6Qn
	JJd/KAcNDFzCerVxwGirsPmiX1vH5xAY7C35GoocqU+s8S1q3EzXIt/P5HnD33A4
	6kOh3cRWUJrka+5rbxDpV2ManTZNs9Q+bQGxDaEY43A/Uad7cnTZS/ALQSUQx0HT
	I3EXg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc5rcn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:39 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:38 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:38 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 119BC3F7091;
	Thu, 10 Dec 2026 22:09:38 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: marvell: cp11x: Add syscon property to PCIe nodes
Date: Fri, 11 Dec 2026 06:09:22 +0000
Message-ID: <20261211060925.1324058-6-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: Rh1uri_RWFZiO9JZjMxRSYu6_BKVwTwW
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1b93a3 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=Gx_HRtfH-uUaL27el2AA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: Rh1uri_RWFZiO9JZjMxRSYu6_BKVwTwW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX5ZMcixSlRNJb
 ot3ERKjgQ0UbecZCQJIBTR5ZYr+4O0yHhHR2ZTLFOsd8UUIZeuVgZxaq9zdQI/hdXvOWSH/HQWX
 0Y3Zj9iq8bKDsz0JUruo/9xrhoWr+vcdvRpEDMM6pKZKjo5GUI0FP/plYyUHAZnvZvoR/U84HYa
 NqTiQgxkdRqCfc0/+Ch3yz4kNJ90H9uiK4XeSM6+f9fz2pBtHLe0DFOV21NgJw8qs966mqVWdTA
 HJgjPOJktGZu4DexMnw1Ef+lHGNUcjHHzZE31jOH33F6sJcnvvemlSkRetpc4N7MTPiund/l0bL
 xv2C2MMzgIbPJhApT6jQyYOa9GpVCs4vpr+2UrhDtCN3abh/seKc+s9TPl99oFno8Sgig1sc0wM
 DAU8N/EuTBEWoYH4oPij0h9SKdnYQsfRhqeDGx7RMYvSzWn4iravG0X/voqWjMpUf9zphPEviiM
 n+ji5VjOZECy/YK4xaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX7HYUrTnOzz/z
 6EJKG89C9qH9/NSD2dPwaEwnQBsgm2jsJaET0lbnvSPJyRCifPZKQRgTLVhbd4GO3xpm/KNwiRT
 rOx9iIaydxShpq7jmxYSSDNxsgLJK7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220944_848664_CDE5F83C 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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

Add the "marvell,system-controller" property to
the CP11x PCIe nodes, pointing at the syscon node,
so the armada8k driver can reset the PCIe MAC.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi b/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
index 39599171d51b..b20dab0f0a9d 100644
--- a/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
+++ b/arch/arm64/boot/dts/marvell/armada-cp11x.dtsi
@@ -551,6 +551,7 @@ CP11X_LABEL(pcie0): pcie@CP11X_PCIE0_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 13>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 
@@ -576,6 +577,7 @@ CP11X_LABEL(pcie1): pcie@CP11X_PCIE1_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 11>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 
@@ -601,6 +603,7 @@ CP11X_LABEL(pcie2): pcie@CP11X_PCIE2_BASE {
 		num-lanes = <1>;
 		clock-names = "core", "reg";
 		clocks = <&CP11X_LABEL(clk) 1 12>, <&CP11X_LABEL(clk) 1 14>;
+		marvell,system-controller = <&CP11X_LABEL(syscon0)>;
 		status = "disabled";
 	};
 };
-- 
2.25.1


