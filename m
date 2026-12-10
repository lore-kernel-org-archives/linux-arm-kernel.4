Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D786606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QE+JDy6M;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KFxIEBed
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gSNZI5q28MwduagGvwYetoVhoFpJSRcSDVXOU3aPXHQ=; b=QE+JDy6MlRhweuuKpgBQp+2QHH
	a9Nhm63T7beXvamn/ElNwQSt0iN0FdF0ohNuSUIF9QdWekmNmYjMqmR1HBaBsLZheOR5LhVFUJ9Fd
	PcNlw4mV611KvHZr634Cv/Sy2VwT0CF5eLGdDtZF/4pcgDKrdgUqlirRYuQFuqYS5Ui080/A0zq0j
	bMfAzqOn7encCOsf0b7KLf78M1cSFdEvhxFBM5sBGDKINey8ztWr1x9fsjmXzu9KzcpWPg5Fbx43L
	4lMgzqVVHoPk3/rIXRZsXj/RTy8DPzQoaJERHatoSogiRKXN+gtrp0PiPESrHtyz28Bb+TPKcPLnV
	waDl+i0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbA0-0000000EWoL-3y0W;
	Thu, 10 Dec 2026 10:14:00 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb9y-0000000EWmx-2a9S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:14:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5E3E94E418FB;
	Thu, 10 Dec 2026 10:13:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22116604ED;
	Thu, 10 Dec 2026 10:13:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B08D111ED1CBD;
	Thu, 10 Dec 2026 11:13:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897631; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=gSNZI5q28MwduagGvwYetoVhoFpJSRcSDVXOU3aPXHQ=;
	b=KFxIEBed+a4YKYtVhTvoH+zdS2PRlhgY3OldeuZlbqKmgQ2op/c1ASlKV3kWY07l0rfJoL
	T29j0OqlFZw7Ijs0I/b/xX4Oz7lG2bhieMCvfPDo/AIsq1maCPLZug2hEQRVGbIkS7yWBE
	kX5zgGCtFHaRS988VV4uEGxICSXFBR+I/hmVX0d5XQyOa2w4nF3c/Hmmv2on6/Q4Xvd4gR
	j1/vLQOaSxEncUGah/E6HZ79iy33835A6tFbQk5uNaHQJO05/eQFHV/Vuz9KUMq8fJOBoj
	eAqYPHK8bUUD3A1dhiofpqx7Y+1DQgx49N+FIfphzUKKJO15yfh44qapyW6ipg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v4 0/2] arm64: dts: nuvoton: Improve MA35D1 support
Date: Thu, 10 Dec 2026 11:13:39 +0100
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQrCMBCG4atI1kYmk/4YV95DXKTJRAO2KUktS
 undjS4UEYrL94N5ZmKJoqfEdquJRRp98qHLUaxXzJx1dyLubW6GgBVsheQ9xRR4q2VpBb/2aYi
 kW26HxJVylbCEBoRh+b6P5PztZR+Ouc8+DSHeX69G8Vz/UUfBgTcNytrZ2kiD+yaE4eK7jQkte
 7ojfiwFxZKF2ZJgCMtSFyDcryXflkBQS5bMFmmpXY3GbUF9W/M8PwBJfe3dXAEAAA==
X-Change-ID: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_021358_802436_92E6DCA3 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -2.1 (--)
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

I am in possession of an MA35D1 NuMaker board. The SPI controller has
been contributed, but:
1- it lacks a DT description
2- it does not work with current clock driver
   [fixed]
3- it can be improved
   [done]

This series is addressing #1.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v4:
- Patches 1-3 applied, just resending 4 and 5 reorder with respect to
  each other in order to make sure the series is bisectable. 
- Link to v3: https://lore.kernel.org/r/20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com

Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (2):
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name

 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 7 ++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 7 ++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
 3 files changed, 14 insertions(+), 3 deletions(-)
---
base-commit: ec9dd9dd026d4992840854beb9ca39f45266722e
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


