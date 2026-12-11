Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D436B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ue17IxAa;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Im+XqKr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=; b=ue17IxAabCBnEezNS+MWBaandy
	B1bltGumYsJTDnyf0/oYj7zrulvSce25SP8uP7Bow2s6Ld2VZo5+2kt5h9zJmjZyCE1ThkbLa0KfK
	DfDd581mFWcCicT8zvk/vqjGeWbzxuFA4RDqeQqIBbGNGdnS0Ra0o14sBMfD2ZG/FEMFNT01Of3ei
	awYlLa1SgmxjAbSitI53qyO0e64w0oH1/zm5JRq74rXtVDe1FYNo8dejJq6+ccWH80Df68brCmzrT
	cRd8rhisx31/jb2mtv3cNI36psMcVy8OBF8QApRxD4HNVABaDw7RYBTtUwY++agGtz2porYb1RNGF
	iwZJP/aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSM-0000000Habv-3U3C;
	Fri, 11 Dec 2026 07:54:18 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSI-0000000HaZT-2Awf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:16 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so4846285e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975652; x=1797580452; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=Im+XqKr04XDIFhZuqyCinVVwKFwW/KPYVKlV5B28U1INXiMNgq1rjoY1aNMTBomBYT
         tQozC5WF9PpzAZANNX97+QhTfFEFD/qw2BwRF6NsOVLYw83mtR/L+N1sD7NAYeeQAHsM
         9wFypDUka50ThBKlSUSA75VR1V3K7WuszdurwdtfaS6JadLn2sAb7iSBWMkmJZG2+0il
         HUykMBArQh7gkIwP8ftVcDug591LqzZH20+D8kswWdydG7zRzUhlYBNonDuk0Cps+Cko
         Kkirr/zovF+N8bbXmGy+9RlxmeNuEHz6Irk67nnRZGsAXrsJa4Squra+GkY5Lgp4NTfc
         3nNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975652; x=1797580452;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRZzI4ImQZ08uvFvfi+fIxgnk7DCergugdtSWkJulpU=;
        b=PlVCAp931XC1ntJMMANCEBiB5lTMZMck0qwR0Mj1S+C5VfNQtVE5krfbpqGrUCMy2H
         icOnFnG/v8bobsnM8MmbGIJKW9Ly8MBACLN1vHuxXz0BtTffq9QvuNqM+pK8oRw12QqU
         V82O3+uh/bIrATZdVCuPj3DSczRTYa5MpBx1PHkRTlaTpcs2d6WjGOid1yn72thOPqFb
         hVfOqmW8Mr63ajV4svO8mhSTFCqVz4nQv0l6pACm0cVFEEbelfpgSlUSRcmYgvbiQ027
         b5pz3U0+U082i2aH+9zgxJqOqJ5n7mEwcX689M/82hayKfK+pk2YoHzheUYf/N/bCBkR
         TYyQ==
X-Gm-Message-State: APuU4Z844B0FT0ppy36cOXl/H8Er9bvrsXwrhWkmzm3MF4Q+oPop51vZ
	GLOiLWyD0DSFe3CWTgr3aCC/3lD50Si5+h/KW1ONl87ianQiot5fJYp88VOOgb/lHX0=
X-Gm-Gg: AZFdTZctLPIxg3OCC6FAmZGXOZ3Q5GghdvFCZzOYgvB5av9LdCqtwkDUSR8CUO9kiQW
	WpLaRfpnZT6Pjl21sHq0Pm6xq4aUt6uOY6OG/BEyYLRI5mK8Q5gkpubJIeAHdfgzrBp/6sNxYgh
	EoK34kLfY5lzQ4o3e4J5ucUXtIw2zuneArCHJ9Ef/FpUT+EYMrf/YY+Kk11pW9L9vrJHcNGq9vw
	GfVECiib7HQlw3bvYJcDU6vixE/RQjXSeb6vmv4x1+jA1Fz2fgq2z5/SlemXWkrFImM2B/Y/IYs
	zrioW01iJFUfZlEO4xPdMiubjmr7njjfXywVFzVkokqpTVAm15b8d0QGUdmTLlVL/pALoR+viLO
	be3o2rFdx4fFj4GjuztLOXUH5TNcY+FG6LEO4bFjlcvOI09JR0gYWBXlizBnTb8ydTt+D2IPNu4
	MStM8XAbIva6ec+am4mYD183H9J8P5s9erpj9q+AnshSSG3Kh10DSMW0i9GfeIMdRhxAYOzoWWF
	S6izYHopa+KFUl3pyNf5wwWgt3mGFg2If/OMonWIbXatrb4jrwXdEfBAVG5YOmLml29p/uUYl7o
	/dMFLaR44xmxtG0SWnOincg42dV4Zh3fecX4fJkGQRIymnTtITFloY4izAo0fyjE7X8tVlTyyYF
	gryEfvzKD4pamslw7UYUHIRIGs0lV82s=
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr31300165e9.21.1796975652640;
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:12 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
Date: Fri, 11 Dec 2026 08:54:02 +0100
Message-Id: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBBFfyXyGiO/a2fV/0As/BhTQ9MU24moq
 vw7TlqBBF1e6c45d66oQE5QUN9dUYY5lTSeWuBPHfIHe3oDnELLiBGmKGEaT+dSM9gBlx32xw8
 cKo7SMSmUBAMetcNzhpi+NujL6y2Xyb2Dryvp3sjwOTVbvdV+ZX13V6l/Kh4dqMi5kiz0M1tBz
 hbAfhyGVPtOmOC0DUyTnSXGW8mlZwqs9dSJEIFyp4MzEa2jDqnUMV+2x2e6bdjElPFHP84UE2x
 kFCqoXdBO7J29HJPL8Nz0G7Et+qEwSh5SWKNQp7QgQRoiwx/KsizfiyAarpIBAAA=
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_235414_580920_38C1C13E 
X-CRM114-Status: GOOD (  10.76  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v3:
- Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
  clock gate, instead of the crystal, so that the gate has a user once
  the peripherals clock controller is described.
- Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com

Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (4):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller
      arm64: dts: amlogic: s7: use the real UART B pclk

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
 2 files changed, 109 insertions(+), 1 deletion(-)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


