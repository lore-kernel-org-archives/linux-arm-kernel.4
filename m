Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB078606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3gy17wPI;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=HywVK3Fl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Pe0RY39S0amTxFV+xjEPNc/qGJqV7nUeF7s6wr+9yXw=; b=3gy17wPIeb0vrWXLLYM0FVo06t
	fAPvJTRdttYvgBGOIROaDoLmgASBBNleAQML+/+WQrYw5MGZ5b2jKiwCvawTsyEf2pfSa99nAtVsE
	tXu2Tvq6eznEhzuiMhaMT0o7ytA8SihpMenzSjoLE7WALPGBPz+P5OkylneuNLO8XxW+nY1N1Ash9
	7nt0Ye48vOLKyo/GLudsFjgRuqVfK09/397I41kEDXINc8MTidwOMc2qmyZaaUHrRfWYC/wxfWXeV
	hOi8SYMX1KgMJgE8vEo1bH6bV7VahZ/sZaZ00sRWhXD2t5ZyYBSi7kJKJMlm9C/TatzmqdgJIn9yI
	SrOJ2ROg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEr3-0000000HTyl-0KdU;
	Thu, 17 Dec 2026 17:01:21 +0000
Received: from sxb1nlsmtp02-03.prod.sxb1.secureserver.net ([92.204.71.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEqz-0000000HTwj-1BEi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:01:19 +0000
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvx8v5OdFL1eEpvxJ3wj; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=FsKQbGrq c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=oCdh37cABqpMrDqAps8A:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 24475D0536;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22D81C2F91;
	Thu, 17 Dec 2026 18:00:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Pe0RY39S0amTxFV+xjEPNc/qGJqV7nUeF7s6wr+9yXw=;
	b=HywVK3FloVIXBFV8JX9l1RjsQVthSTBjTBHSVRGVklssyR3UrjPnB3pndWosNT667A70Cj
	dDzdsBu5bOJQVg5exeGrr8uKJNRzTgGuX6MPD+VI6TKxNCa6P8dX6inAYYEoue+l4x8tWW
	MJnYUiwhqvq3LU7ZCN200JPmD/5+Yyjq+uHaCI3OorrUspYv/zIHs+2+thwghJyE7ttnBS
	A0j/ojZiR3m8GKmPTSVbfsojrJ5u88Ft/7pAUR6RxKkHOjurQsAJvbutbN4kYfj8j3pbQ1
	sQY1QrxVAMVdGvzBpKVKui808ec07GyYubypGEBKDLdqGnv33UKV703IC2QwSg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH 0/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:02 +0100
Message-ID: <20261217170004.835405-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfLO8kPv8wQz1fZruOdqP0AlJaiDhffynw/zbuv3G32kqdBZllELHg8DCWMguEODfVav2ehxEovLnRkRBbDy1owvNOjpfoa9hAfrYOyFzfoBzAKkCtMXn
 E2lxMVu7beBoR2lwCtwARQcWimfCs+vTMnGeZtCwNgukQvkg+n5Ddj86OhMuvd/SW9EEv2btC3HeApd1iC3a4ITNI7Slj6YU3KPDC4eE4sQ+UxBaVshBlvGG
 +yAgVi0R7ak13qUzPybzs17roNPUtPSSi+zQDeGDrEs7FK3PeT8U4mP9EqOM5fZwkUP8M2rEIFZLnXsD6z0h29uuWN9KUpPj4Y/uJIlDKqwOpwiIcajpX6KN
 yrOI5J0i48CstXEWAKF9GzSgNvukk5011O98JcdiRcnUqBdsF3RhZ9p513JYvg8IltQqXGty06A+iqVEYOysNmUdaaY3d7UtT4m2l/IGhcaCvsZLpEjxf0fV
 I9uR6VFFWjYpAfo9RLvEsrSjZBlBcfSaEZtVPwvGN7hZQla+AzmGHuTTmC1gEBAbU1d/ewH6/N1xyVSf36r7YHH6w5eWUuwDFSNRRA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090117_513022_616E3571 
X-CRM114-Status: UNSURE (   8.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.6 (+)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Ronetix RNX-iMX93-SMARC, a SMARC system on module
with the NXP i.MX93 SoC, and the Ronetix RNX-SMARC-CARRIER board.

Patch 1 adds the compatible strings, patch 2 the device trees.

Tested on the board with next-20261216:
 - boot from eMMC (HS400 Enhanced Strobe)
 - SD card, including card detection
 - both Ethernet ports at 1 Gbit/s
 - USB host on both controllers
 - RTC, heartbeat LED, PMIC regulators and GPIO expander

U-Boot support for the board has been submitted separately.

Ilko Iliev (2):
  dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
  arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   2 +
 .../dts/freescale/imx93-rnx-smarc-carrier.dts | 202 +++++++++++
 .../boot/dts/freescale/imx93-rnx-smarc.dtsi   | 322 ++++++++++++++++++
 4 files changed, 532 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc-carrier.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-rnx-smarc.dtsi


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0


