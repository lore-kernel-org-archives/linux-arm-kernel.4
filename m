Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCD0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BL1j+BwA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=HKr7PA2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hkJGFBJHoDbxvkYHZ+UkRZURoLf7RTHjT4OFBns+y78=; b=BL1j+BwAL0PpAegm3t45NV8KJl
	mTWDUlfQj/RQkQ4GJCKDN458We9dj8kPAVXZlpFXe+7tiHEei4BzXMjPOSBRb0nsV3R2hzobVUTOs
	uatoQ7wVMMmFOtIEZtO01o5NEsA3diHSXNaswVriOT2FbNg2+CbJpz5pP0odW7TzGXae7hh093gTB
	lcOGLKckL2h1HNT4yd8tGqTPjJHbTPSEO0A/xLg1/kSXj3ohVKulMv2udQ9b7spHirmyGzaYgo/S3
	PbrpIfdFKqi6mkXPwf9daB114UUxgp1zs036qmY1oaLqNT+v4BEXNhiUwzY90VHl+sVqz6uiRWsqs
	pPDv+uzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqMv-00000008SxC-2dK5;
	Tue, 08 Dec 2026 08:16:13 +0000
Received: from cp2.siel.si ([46.19.12.180])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqMm-00000008SrG-2VJZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:16:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hkJGFBJHoDbxvkYHZ+UkRZURoLf7RTHjT4OFBns+y78=; b=HKr7PA2KibThkNJ7SBycAzsQ8m
	cdq+1sttp/6MlDlM22UPIy5Fo9FeRKFzXQKEo8lO1wpFMuVoy0kW5W+QTmXRH4qWkHQQm03casNsC
	OLA+Oft6xg9HjrwhEgIu4zlW7KFMtgztIs0XSd4UyXjnrOoRaXxJtpfPMYmHDo1P6Pzd285aVCfI6
	gu964XvdHDdMlzhyDAe5S6Vu1041SAthBuHUdKAuZDy51IQYDZWEM9DFexman1/ZpijpPeDtXEQ9j
	Cv+nYaDH/WZGkISW0naNs8CmIgP64s3+yd0g7bXchn5BtQGVbPz6ObUZH8H4CLqRLkOyyH3pgdqQc
	LiC2zZ2g==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1X-0000000GtRY-1HQK;
	Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 0/3] drm/panel: simple: Use datasheet timings for POWERTIP PH128800T006-ZHC01
Date: Tue,  8 Dec 2026 08:53:38 +0100
Message-Id: <20261208075341.1718159-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_001606_347744_DF124AA8 
X-CRM114-Status: UNSURE (   4.40  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel-simple mode of the POWERTIP PH128800T006-ZHC01 (66.5 MHz,
1368x824 total) is below the minimum values of the panel datasheet.
Patch 1 switches it to the datasheet timings (72.4 MHz typical).

The i.MX8MP overlays pin VIDEO_PLL1 to 7 times the old pixel clock, so
patch 2 sets it to 7 x 72.4 MHz. Patch 3 fixes display glitches of this
panel on the phyBOARD-Polis, the same way as for the ETML1010G3DRA.

Patches 2 and 3 depend on patch 1.

Tested on phyBOARD-Polis i.MX8MM, phyBOARD-Pollux i.MX8MP (both
overlays) and phyBOARD-Izar AM68. The Libra RDK FPSC i.MX8MP overlay
is not tested; it gets the same VIDEO_PLL1 rate as its ETML1010G3DRA
overlay already uses.

Andrej Picej (3):
  drm/panel: simple: Use datasheet timings for POWERTIP
    PH128800T006-ZHC01
  arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel
  arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display
    glitches

 ...phyboard-polis-peb-av-10-ph128800t006.dtso | 38 +++++++++++++++++++
 ...ibra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso |  8 ++--
 ...hyboard-pollux-peb-av-10-ph128800t006.dtso |  8 ++--
 .../imx8mp-phyboard-pollux-ph128800t006.dtso  |  6 +--
 drivers/gpu/drm/panel/panel-simple.c          | 27 ++++++-------
 5 files changed, 63 insertions(+), 24 deletions(-)


base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
-- 
2.34.1


