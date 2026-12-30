Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FC1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 16:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VWYkfmKi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cvd51oLq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=; b=VWYkfmKiq/lzZZmGtBZDyxIeYa
	1TEEomni/DLr2UBIDTLnKCAXdYPhwh6MnKG8wXNiIN4L82HZTYZxhuNnFdJK4lsM3MhEUlj2uhmxM
	9zmh/LNZrQZicSMubXgb5S1vSUpmF4TtIf5v4E76N651zbb4ivebYGHpaoQQ8pcIn0+7qweJYrSzJ
	Rve+3ZQmXoaf81dgMUgrbGp3rTQ3j5f44NA4PmiCgR/JqRTJRmBBysSsOUD5HCMcRVFn6DIfFTpsm
	miYR2M/qGp0vg2r1Bgk759qCHw4zxZww+alCegcDiDTJ0gYPMW0mQYKfZxsce71//g/hmf2EDAyh+
	V1uDsepw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwv0-000000063yy-2YVW;
	Wed, 30 Dec 2026 16:52:54 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwuy-000000063yO-0RpL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 16:52:53 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso48656215e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649570; x=1799254370; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=Cvd51oLqZJOqpfC/dv0yv3HZaIC5hkJH2ZeeHxo1R8gksGDNPhL370iqXXMj8FOeTU
         u2bz1wi6NYiXzLnPyF7KKK6/A4TVuK2+41FH1mOqLmbjs/QMrIbfZ+LimjttpgtcZPzJ
         vDSDzwxse8ypIIfRyZIhHb3Gho5+dnFJeQk77V+yymnU/2Lyf77qM10JfDBOP2XSH1PP
         S/bPcowx3M0fpxp6KUFgUGATO/k/wPozbEJLqHfsswfId9clctyi5c3PUJNcNL/ymeVp
         p2XPremBth6MBZDbkAv+nWfw8jbbZa51lTOXcp1qYVZHoUxt0OfSDnp30SY9v3mbOoEi
         RCUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649570; x=1799254370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=YGRcgYJYdPTu/oIgpUvQ3vdm6hGYND7AZgs//zijGbLApKTHGyvBmYQSBO+DvMBu3Q
         7qFQ3NDhq5CZ5hH+bQb1PMt+Oh9NS65ZA0ZMt8W7LRjo8jdYdudyY+WvbbTPcIekTVVf
         IIBillbLdbA0qyb7qH60qxkFoMV+YC3YARIl3GNgQdPWLrraIIYsAY/RUCgHsoDukS80
         7a3YMvgx716j4spTHI9M7EZVlhtrziSgrZgQvORdBUE5FJmipGHrxU+QYbsvNljyW8p/
         LuFT+1+VBcQ/IlEkeIlO6CnTRevDa8rRKgK3iNXqL3TTnhrrlVlSu7IJ0J17vcI1KERr
         UnMg==
X-Forwarded-Encrypted: i=1; AL+hErEGU1HM37aERqJG9yZsVD+Rr+EumDzre6tTQjfJ2m9ZgC7JYaA6ig7xV6SGlc+QEf5Z/Ef1LRNSeTQUntcebhfd@lists.infradead.org
X-Gm-Message-State: AB4q+uHHJ10JO4KadtN/p0Lwmc1F1WxjfDDCQv1i6Ot8N1AktCitKmwj
	YgT4PNK6rsJfz+yUTy4PjoQxfpZsiw8nRMlcMpSCsmiaR+vmTR552Zad
X-Gm-Gg: AZFdTZdth2mpxx86XqbGy1sXZRBdV7/Vu5WdoylY5w1sqLUKSSads+yOgDkb1c0vsOL
	wIt0KlbjMIHKZ3y/pZ7szstcSqR84FO8lV0RpWQiqK0p69ojB0Ujfu5jfrKWLLz8N0bZuldp+Fh
	P9nq3KbKXLTqClPVf8nlE3k69vBVN3XBJexUzeKGEL+m/SjlmzVYLTG/mQ25ZQBT2VAdCt9aaAd
	QfaJZvX621GPJnhkHAbk/muM1P1zV9krsiUDUP9ZoqNaA/YR4Vt02ES1s5HItWaJraHHLIxC5B/
	myOpNVMYUb5eMJ+/HeAEcX1ZUdzLHZZdLxSpUNWoDzMHnFYtLs3PriKgR4+rrGOWECRaz+NYSsk
	4afWyYJBWZ3FHUn4J8OqYiLC6mPSHAE+sArFmiOnGJbYa2CbdjmyR8tIIW5dISdKxfzOdijq9Jc
	0Kr/ifXOtyOMczySfW6xevgyj1IFHEpUIFdT4Y2x2w+KdG8CwUZ3bhND74lHeJQa/Ji3laMicnI
	8CyFxtrKeZt4MM9irPSw2uWGGxfQ+xls60ujhORcx8Ll7zkMvzbLat1ArkBPt9RGCZvZY8LFFp1
	15ZesCsq/pCd3VhqYeRu4k3jmdk57Sh93zwJcjk4yxs67SqUdsqGc3qEHum3/aEmF57x5Ee3/fQ
	uOn6myrRvFK5xWE6mC1XSTh1TXOzDeoydRsijKE3k5Nj92Wz+zXLCcEjXfJ7H4n5mGJvs1iC3tM
	JI/217gwHUyV5B
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr428273415e9.34.1798649569630;
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 0/3] arm64: dts: Add Variscite DART-MX952 and Sonata support
Date: Wed, 30 Dec 2026 17:51:46 +0100
Message-ID: <cover.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_085252_219255_F35581E4 
X-CRM114-Status: GOOD (  13.18  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds device tree support for the Variscite DART-MX952 SoM on
the Sonata carrier board. The common DTSI describes the hardware on the
SoM, and the Sonata DTS describes the carrier wiring and peripherals.
The series also adds a Sonata variant for the Cortex-M7.

Patch 3 uses the remoteproc binding and driver updates for
memory-region-names (ebb21cc5d1c0 and 8396089f91fa). Both Sonata DTBs
build with W=1 on the base below with those prerequisites applied.

Thanks for reviewing, and happy New Year!

Stefano Radaelli (3):
  dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
  arm64: dts: freescale: Add support for Variscite DART-MX952
  arm64: dts: imx952-var-dart: Add support for Variscite Sonata board

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   3 +
 .../dts/freescale/imx952-var-dart-m7.dtsi     |  68 +++
 .../freescale/imx952-var-dart-sonata-m7.dts   |  71 +++
 .../dts/freescale/imx952-var-dart-sonata.dts  | 467 ++++++++++++++++++
 .../boot/dts/freescale/imx952-var-dart.dtsi   | 337 +++++++++++++
 6 files changed, 952 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart.dtsi


base-commit: bb478272f99552bec6527344074eaa6811bdda1c
prerequisite-patch-id: 143f641804a1dbce61e7b35f686e07709b133544
prerequisite-patch-id: 05af0abb0c658f1a502d11505e71c2110d26c414
-- 
2.47.3


