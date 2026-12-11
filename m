Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C908B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D46r4qDL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMSdVbVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=; b=D46r4qDL3RZyt8c8ikSqDSiGw0
	lNovhqej2UybMgcIVUJTGfr6sCWmWUZvYb4xfdSrOjj8XUXFBJpyiw3wLTuroxWEpGtO6JDWgHFvY
	pr2tONczarAGbeGvuCdLDVEfXeobzBlTZ3BdNC4pD42RVeJBjvrHtcgKUrYAZbcir8hO8+dothdvK
	GUQfQpQo80XXVJtCO6ILku0lL0d4YOv2PHFwcQDspl/xXpOKB4l4Q2Bi4upgYEdk3u9Et37lHi55X
	O/xO50u1AsEbEJJEFGo+i1GxVNGttOD928pIUw+5O5tIFX+Ml5ndTJe290qnkqSepDFCaAZiLhc8R
	lO5qu7oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4E4-00000001Pvo-2YXP;
	Fri, 11 Dec 2026 17:16:08 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4E1-00000001PuI-2ERH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:16:07 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10366245e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009364; x=1797614164; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=hMSdVbVw+T5gVd5wzHIeyUdEOynGhIqvGbLz0cS8mnS47Ymn/C9np8ibMGwibS9+sX
         4TSBncKdtxwIb7xeCfLHtobb9pR+G01D3+KJUK3lBGOAiGFqS+g6Qr4SIw6IEKBsGdfY
         AeFLcHR1PhDH2xSZj7ewp7hfYzPvdgQimOmolTLcnmPELxPXONXtUZkla6Y750E6Daab
         hI/sJ09P8qLj/RLpJDlDpSIyt+wlTFJXyCdCc3pte0ocN2bLRGBwVSz7FXcxTgji7oSL
         BfIjaMlKizkAX/SZxQlXyNs3PP80WQOrqcFbIJbuLtdWXKjiF/Yu9fKj8y0uKOJgbRW8
         H0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009364; x=1797614164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=0P8325DToJzW0tIP01uUKPBi5vMJVXD/IMC+/IPr79exo3DNfnazmop42QF1jgOJd8
         0K+DmIuX6LzHnofFSsoN/5/q/+JdxJMY9QjtRzbv+rhBrVaLcMoGOgJqlApsceEYTeQy
         acqPGTLR1fo7qkgHv3oqlQlIlC622/ZNxJQL1BorYwL57HxcIQ1JrdE0jxJf5DmunH5+
         i4vd4GKb+tt/o1yamcocUe2pDWckdIdKRDWjG2XpkmaXUQerewzEYFtkSbKJfiU+KiN0
         EZ2WuzGO5Sz+5ktt0u0QUs4B0ZPPV0GlJxcVKdZluvP7TBLhunAL5S4c/9xDzgqqR8Q7
         jSWg==
X-Forwarded-Encrypted: i=1; AL+hErGz42b2gEz45R1QUkFSME9Oww7y6kNlojV122eW5O8Ofca9LctSJHw3ZKLLAXz38VNcmlFWGdriWxy+29EUB2Xz@lists.infradead.org
X-Gm-Message-State: APuU4Z999NgE3sv9aAy6klV/9eNfFumJZY9AINC8zxaRi0rilKyzpVz7
	DwRQTBZl/MQ7L3/v/MKvCYVDP24924UExc5ofNo64Q4N/oz82CZWUTlU8CEb1mX4IK0=
X-Gm-Gg: AZFdTZfUjJV40vpg7Z8BENrGTJxBSjJPyHKOW3Y6JUI0C5LHF08mrhdhY5bZBK437At
	BLsERMSv0SJ45AEBHoTgaB0gvzN2OZbj6P6VCepZbKo9QBe5MRK2Xm97z0AjVXBhYCV0c0G0dm5
	5XGhk59VTEhi6Kca/+8GK1cqNALxCU6DTwMTV5ZnVOLsh/eb5Unox5MIFs1M+yki8WMe71FA8FK
	YmjoT2orJ7Q10F4CM1oLud9bDDkAgNdvCaie7m2ufrzT/9W7Pfun2eBnK0m4akJnjvu4q78TTXA
	q2sRbMz5Mv2xmBJ+sSXmVK6xS32pTb8HD4pBnaZZVfESH0+ZkAFVtI6GqRP3iHCvSUcy9AbAkTy
	4T9BY2szbl5g/eFMEE4s0u+8Yr40t8zfXvAvOD/t16+yb5x5AZJO/YlbGzrEREpXVr5ZIv60paz
	VuDM21E2JcEEbJ0ZDFPTwSoyb60ichhnVDlHl/HUlswzyuEXnTbseQHVVVg8BMIpM4Oh6uwrjug
	LEMa5LhSKpxVhIMpUbhplbgKsumWYFIz0cRkPMaix3XCNzDjQBi8hSYmX5r5PP8nRPJwrDhh9yS
	phv91mlxgCDbxxFVvXsshOTtdelhQ2y05Q596WkfcwmAq/J9xFQ4762xb/ZnUL5p6W1d3Tya
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr62876745e9.8.1797009363627;
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Fri, 11 Dec 2026 18:15:59 +0100
Message-ID: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091605_610271_3AA2E439 
X-CRM114-Status: GOOD (  18.45  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a pin controller driver for the CHIPTOP block of the MStar and
SigmaStar ARMv7 SoCs, with the SigmaStar SSD201 and SSD202D as the
first chips.

Each peripheral has a mode field in CHIPTOP that selects one of a few
sets of pads. The driver has one function per peripheral and one group
per value of its mode field.

No pin controller for these SoCs is in mainline or was posted before.
What the driver reuses:
- the pinctrl core: PINCTRL_PINGROUP(), PINCTRL_PINFUNCTION(),
  pinconf_generic_dt_node_to_map_all() and pinctrl-utils.
- the shape of gpio-msc313: one driver for the family, with the chip
  data as match data. Infinity, Infinity3 and Mercury5, already in
  mainline, can be added as tables.

pinctrl-single (bits mode) does not fit: it derives the pins from the
register bits, but here the bits are mode fields, not pads. The core
could then not see two groups claiming the same pad, gpio-ranges could
not map pads, and the DT would carry register values.

Sources:
- the field positions: the SSD202D datasheet [1], table "CHIPTOP
  Register (Bank = 101E)".
- the pads of each mode: the SigmaStar vendor kernel [2],
  drivers/sstar/gpio/infinity2m/padmux_tables.c. Where it disagrees
  with other tables (PWM3 mode 3), the vendor PWM driver of the same
  tree confirms it.
- the bonded pads: the datasheet pin list. The first 58 pins are the
  pads of gpio-msc313 for the SSD20xD, in the same order. The vendor
  names the UART2 pads GPIO8 and GPIO9.

Tested on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

The DT nodes will go to the soc tree once the binding is applied.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m

Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 drivers/pinctrl/Kconfig                       |  11 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 810 ++++++++++++++++++
 4 files changed, 910 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
-- 
2.53.0


