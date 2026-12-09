Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B3A606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VBsZ7npz;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=; b=VBsZ7npz1KRJ1vq4ow4Qf45yQ2
	6hcLUSBZUHXU0OCftRsJYIXI92P0Eer/wqiWPlzAkq3/5IWBiethBaXOheexcKeholJAdq9Q6ISL6
	nm57Y5j7naGjRrTeocplZArzAKdKFQV5CFGk4a8hPI/Qtm+vhyvlSJRc9WawZc/skVo7h7kqx9wql
	SZT1xwvFM52G/ZDRqELpgpmMMbRXrRQ7be5H6WYJgHLiqGtdDr5746dqfWkAKO1vAm3DjEp4Xn3LW
	ltHht5GSpg4iRc6AVFEQHGQuaGN0e8/7XFJktA9aW4vcQDJJlm8dB7G10wtbGy4Vf3DKojrDlO5m4
	oD2nlcWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI8n-0000000CBtv-02EG;
	Wed, 09 Dec 2026 13:55:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI8k-0000000CBt7-0Bav
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:55:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3F1231A19E0;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 103DF601DE;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B632011ED1862;
	Wed, 09 Dec 2026 14:55:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824522; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=I7mTVVM0uMZoRq8AOUmdvmtJxSAkz/Q9qzeDQe70MySOYmUgHD+jgrX9tWsq6s0yU7oYu9
	UzzgOMqk6FAo7/FyLi7amnuLtLe9N6lKP+7Ya50bslXdmycCvIRlWnikjB4Ygd+zm4W7xG
	35rhChM6bMXQmvuPHno3c8nd6T4HQV0P4hGngV3miSYXQvVCXI2xRGjsohk60GQtAu9qZk
	Bb9FLQahljKRHLhsAiTCS+r+66eMNb5yNewDZ599vLXo8RNrD3uYYybCmUxaQ75aGa3ef8
	iWFA0gJkzJfJAdghOH+voGMI7AUrKLCCg4tanPJm9VdCwVimO28UnwEkF9cOkQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
Date: Wed, 09 Dec 2026 14:55:08 +0100
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4asY1o6BoT/WlfcwLihMLYktDSDRN
 L27tBvjxrh8v2SemVkgbymw025mnpIN1o055H7HdK/GG4E1uRlyrPhRSJjIBweDkqUR8JhC9KQ
 GMDFA03SVMISaC83y/eSps8/Nvlxz9zZE51/bqyTW9R81CeDQtijrztRaajy3zsW7HQ/aDWx1E
 36shhe/LMyW5JqwLFXBRfdtLcvyBq08F0cQAQAA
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
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_055526_646776_00E5AFA7 
X-CRM114-Status: GOOD (  10.13  )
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
Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (5):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +++-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 14 +++++++-
 6 files changed, 73 insertions(+), 4 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


