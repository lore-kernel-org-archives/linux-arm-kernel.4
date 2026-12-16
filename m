Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC55606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xz/BBzgJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdjXm4uo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=; b=Xz/BBzgJYl+y9SXRLtLcTvgRtq
	cxsuCsU0dk9luW6/g11rsbOk/B6cBuJFYYInq3NCIoyRhBXwimWfjd2r6MSpo1x2/qXwJ6fHOzQZ1
	G6qnkKGZhit9jRlbXWCYdCM6pyHt1oXacG1gaQE3DpPeZmVrpXV43WTdc5fdjcS0YrRPF0jfGIaSu
	x2rE0FVUuUQ0/NDA7ATOh/r5cNaEz761i6g/byOASKoIfRRX/LH6lhIqygK+HYuVU4pie1p7rAAyQ
	lRxcqrbXtcI3wE2iZPKgwOwQjIMTOcascKR3p4XUYeCtI353JpKEZg0+k38DV2e9MBtnF78aJqOD3
	LNXbr+cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlN9-0000000D9e5-1RoS;
	Wed, 16 Dec 2026 09:32:31 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlN7-0000000D9dD-1D6D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:32:30 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17067865e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413547; x=1798018347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=fdjXm4uoatfEi/XFu6dN5f8vQr4g0Jn/8L+pbFn6K4NQHGHUOm95Qnw6UgkUKpb9HE
         +prrQjLf3woIfZv4rlRUgY1JyqINMR8m55cc76Fy9Bn03vP+YKMiZ4cA1JAXGqwjfImI
         enoq+pyil8/rgUiZE6SBc10cTp9jp0UZHCUcWLdy1LoNfUn7Vnxpj1fuG7rZYXYkI47W
         pVP3UIn5fDWHAh59QyqMQ9Z1h4A3TC0/9c7lfJx46JwOUkqyZk9AIyvJ4aHgRlfylAYy
         2rMfqZ57GWXPCF+TvzDzMOZhs3yeLGDEJZhAyto8ZNnm3LY8Ny+MIkK5oI5sJMfTNyvi
         wbXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413547; x=1798018347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=yPCOR9NLyMmhtmwTSOc92vQalOZi5EcE9gUXZqmx0VM1J3BfvM7CcbK9Y3AvG7PPSf
         2hmWAOYpm2wufheCU3NB9Lh6En4X/CWfvVrGDe38WMjlWQrt+iiz/qWetpdSPwUV4P5F
         +NpfwTi3bvCLNlxf4/bW24WLPORF4B00ltVUnDJ9T0WURjGPbz4eC8j7b5Rsj1LDP0Ce
         Y1R566idPrhy/drOrHXRPmUHFX86bQFCcrvPyEJnzMwq5E0RZENM56bsX9g+6yuUK0EG
         /nt33kjswndobSdj97ScsGADcBKJHWNnqeNz3QWVhMI+HPJ8ciO93HNkJT7U7CIjjSvA
         OzZw==
X-Forwarded-Encrypted: i=1; AL+hErH1Kllnm7T4M0Jeac2VWRUEJNs2Bh8cu5yjxll5f7/8nwbMyeb/9Ph6sG2+IaHY9LOylHgY5mreWAlE46FRBeJX@lists.infradead.org
X-Gm-Message-State: AB4q+uFCUk8xolnsIUXYDcdUZGjd9sSu0G6//FoOrjvcg5YYeWZCa5ca
	idD1ZtnuDOKbnuaitUC6qN9l/Ix2W41CHSSBoclIQbChwyoXGti3VyxC
X-Gm-Gg: AZFdTZf6qy+3VQMICtz6VIyTKAEvx3Bh340DWS55xVoAybA5Unqb7QP+j/CWyvjxazB
	V4WzpW+yzrHTqxiVOcq333HHNcgUb3jaeJZcyqGIocNl/JYAVFRP+RmbZeYEkUV3+zibsdeK0oV
	7gE7wXCwDB3GziORVPnVw+IY8wor0kpLn9OJqEhFuA6yANhHxI7yKQuzoo4kGNYvdeFilSXnulh
	A0CYpcYkKj2FHmBuoVrvQbCsXP5eK8hD5jDU9P2X9sXSRzGKl9Ln6KDiFRegJ751MIczAbVVtAG
	AqpuF5hvLTDJS0mckrDU5PBvLfDBljeuYznsRoSdifhmTJjxSJYCgZy5aQaOxFU5aI4OS7fpet7
	mXvi50lPrF/uH4miq2iAzQtuX08u6+qrWZWk5uQEYkTEcCmvqI55y4PTJ/L7dUGHq11Dc25UCSD
	yUOVRx2p4NB2JI+iCELRr7asAjAiFQHxaVqk9O5hot/Ca53SSMhMcEMoG3izpy6iH3u+iV3Vx0l
	g3kQb8O6OwHaIOj00Oz/yowO4bnoKEx37so/dTsmT8Ro0MYNOZgVJjTB8cl26pqLQm2eWS1VsWd
	pJo6U6BQqWj4JLK1EWki6ETtCINGp5p3UVUSL8SjqMEMkc+G6T9nL3EgBgbBmKMERklQS84b7/M
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr27956995e9.33.1797413546933;
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Wed, 16 Dec 2026 10:32:22 +0100
Message-ID: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013229_357017_DD1D8AD0 
X-CRM114-Status: GOOD (  21.67  )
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

I tested v1 on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

I tested v2 on the same board. I set conflicting mode fields from U-Boot
(DMIC mode 4 on the uart1 pads, SPI0 mode 5 on the uart2 pads), and the
driver cleared them when it set the UART modes. Requesting a GPIO on a
pad of an unclaimed I2C0 mode cleared that mode, and requesting a GPIO
on a uart1 pad failed while the UART owned it.

The DT nodes will go to the soc tree once the binding is applied.

Changes in v2, after the review of v1 [3]:
- Selecting a group turns off the other functions that hold its pads,
  for example a mode left by the bootloader.
- Requesting a GPIO on a pad turns off the function that holds it
  (gpio_request_enable), and the pinmux is strict.
- Drop <linux/mod_devicetable.h> (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_objs().
- Add the files to the ARM/MStar entry of MAINTAINERS.
- Explain the family compatible and mode 0 in the binding commit
  message.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/r/20261211171601.2032235-1-angelo.compagnucci@gmail.com


Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 MAINTAINERS                                   |   2 +
 drivers/pinctrl/Kconfig                       |  14 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 918 ++++++++++++++++++
 5 files changed, 1023 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: 1762b328e8cc2d7a5cebb3162b47ebddb6ceada4
-- 
2.53.0


