Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E033606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dWRwCS20
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GkWt0hOMP2SlSLetg6XpYgWPjxdNss59j69HpphjPpY=; b=dWRwCS20S7eZ0waeMwA3XyoY4L
	feKS2LFdzzEgf5teMIvsEwmcjTU60hrqsmLfbpGr1Wf1romIsK9DMaMs18CoMv1liUvQPMTwGdnfB
	CPYbnNHaudo0R5hHtbt3OVGDfrzT5t4ImIPaFIvj9Q+iQ3Hp44vMD5mHOegrp89vUVux6YJAIiMFK
	SCIaMf6AdBAyy7/sN5mwEYu8EJszmA2pIXbhAbo4znGDBI2NHNazuuvfnUeyeYi694GyxWFduwhNG
	kSWkxuyoEKMi8mDknz7VwSGpXwomkGfDeRYL6XenLFQqNJ7Ch0MKn9fLQiKVHrI6tPckBz/cZtsB+
	fP8MHGTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoxK-00000008Jds-0hFb;
	Tue, 08 Dec 2026 06:45:42 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoxC-00000008Jca-2zBX;
	Tue, 08 Dec 2026 06:45:40 +0000
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:27 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 0/3] can: flexcan: add support for Amlogic A9 SoC
Date: Tue, 8 Dec 2026 14:45:10 +0800
Message-ID: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_224534_754190_5FC78889 
X-CRM114-Status: UNSURE (   6.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zelong Dong <zelong.dong@amlogic.com>

The Amlogic A9 SoC integrates a FlexCAN controller. Besides the standard
FlexCAN register set it has a second register block holding the top-level
controls (version, DMA configuration, timestamp and glitch filter), and it
needs a dedicated "core" clock in addition to the "ipg" and "per" clocks.

Changes in v1:
- update FlexCAN driver rather than a new driver

Zelong Dong (3):
  dt-bindings: net: can: flexcan: add amlogic a9 support
  can: flexcan: add support for Amlogic A9 SoC
  arm64: dts: amlogic: a9: add CAN controller

 .../bindings/net/can/fsl,flexcan.yaml         | 55 +++++++++++--
 .../dts/amlogic/amlogic-a9-a311y3-by401.dts   |  7 ++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi   | 31 +++++++
 drivers/net/can/flexcan/flexcan-core.c        | 81 ++++++++++++++++++-
 drivers/net/can/flexcan/flexcan.h             |  2 +
 5 files changed, 167 insertions(+), 9 deletions(-)

-- 
2.47.1


