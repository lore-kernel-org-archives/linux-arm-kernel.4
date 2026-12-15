Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A28606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r0gpTWDw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY5DzTtJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=; b=r0gpTWDwMpau/8PYlAetIg0fud
	v8xenKEY6GwhcVifu9S5u9M9dP4bMYgOgKZW9aWGEGz0U3EEW1qFtvhs0JeJucHNacyYCl+3Rcgfu
	qIDmTNrzSOb/wuIIUpTexsDy5uMAgYy8Qf2xpV471eGg8DUc79ZRznc/nuHxzdBO/H/bMoid2dJ/z
	L3qcBL3g30l5b+mkpGN5Aui+p7ME5s+i4b6sPCeM0udHF2q7cnIMMIoLlX1/ZWXWGR0w7+0yiVQQz
	3+KkKgUswQoK6g3r9vc2NiblgWZUWP7rmZlaqdG80RlsPYETVCklQHeH/KxGDBu6C39onayxIaQDF
	dI5aSzLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJB-0000000Bl9d-0Jq4;
	Tue, 15 Dec 2026 22:47:45 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbJ7-0000000Bl90-1bZO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:47:43 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1170381f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374859; x=1797979659; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=;
        b=iY5DzTtJXOSGkJ7CyYPJkCsyTTDnyG+KHLNCeijsIpJDyjfCaRXvpHESz4hWwDe8Tk
         8MVR7fkT+JL5e94LQ151icR74RgBazERjXEPyPeCz8NwvJqVHCX2GoFau1yzNNU1S6Wm
         emvMMuZZ3D+Ej5QNVnhAd8dEwjV0KyOclcYgUpIk4pkgY+gNBREORuiJyyb0jlc1pYE/
         73oXFPoSiG017/J+IeX/wyViPQyBiShcYPWJA5I+0ZnhfI08WGMUmKUOeyzgsRUgY/oK
         uEWDQSVcUfDNuzrneqmKqTEUX2X7FHLimYn4bib3l4azlzqLkmlOy0gtvwDmqzGsSFiU
         veMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374859; x=1797979659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IuHownUEaeOBaMuRHRQx7aqrih4Guar+0rpJz91PiWQ=;
        b=e9QgDlKHgAM2j04xsC2+CNpDWdPY/GXEAo6eOdyULSIprNGKh5vbJXvxNIs183YMkV
         JMSyqEsugCMqRbxIEJa4L6gGz4QiiScqyv0s80PuaZaxcREOxlNh3VL+oEKSTBU8uG3C
         NGvPWf25znK/FLnG3kEmEdkOBL4hyI9Key6LRKD3wwVAILdhf0AHM6ekg6sd/IkR5zoJ
         qUgAGVhVb5rUDu0HBwX74Y3kHbIxC6dteCHxnYPiMMxFcL2MLxn3NxxhrKIKmbydzj/O
         rEW7OZWqQVwXcEdtMUTeaux+a4/TZTWfczcjQxla149r/lqgWA4N0JM5ayjZUkYFt4n4
         lwgw==
X-Gm-Message-State: AB4q+uEKwVYm0RvljM3SqRMpoVb5gbkh6wzRz1P3tBlx5Y0aYpkflYVV
	VWyfafcIuEE7lBoPbZRlhH3pCg9lCe7edP3rOMLS4s1Kx2m06rDn78uAwW5gezL0
X-Gm-Gg: AZFdTZdPys6gsXdTtcNn/f0E2ytfGENLnO3nttrFkkLlZsIX+wSvRxwrWIReGYT/EJn
	zmb3aJj7DQybWFD2SjXmaPrilImw/DzP2SPQZbr7ff8BmyhahHLA7mwbuhwmTdISIORvewZWQeu
	1w3RupdA/A7sTYPyE9HZrYKYXzolWBuNcpkcjWXD3BEQ4k8GoNkjanJ7J0Za3WBY8BwNAcPZrJH
	bTwLjX00jk0CPI2qIurAN/DkITNBJktZAklUFbw8rySKFkTP2GZIxMeJ+pJZLX2uGkUP4qSUGKO
	DpyyYQekCvhZhKInBbtXM4jaOjWkRToGNcw7uVyFAo7Aa+EyABQpW/Agay4U8PkRt4nU8ZBI+uS
	uyoHwUZGLXKGynVHtkJ4ANpMvtshpgRwjiGTNdhqNqJggy0g8M7hXAljaws/1PEgbxQ55BaHcdC
	eTKblxqDI7p3EuK4v9PwodeiOJaZ8RkDa5W7ONdZSpiGOnDxGRmSll9Y4UlqrMUhPIo952S3/M7
	fDQf0/tYxg0NClCUDiFiXzT5yJSrrOPKsKr5paGGFL82FNYbh23LaXVNhE3oPVnaEXYb4jibDuV
	K7K4clxBilzonJW1y94nOMYUAoc=
X-Received: by 2002:a05:6000:1884:b0:4e5:f447:426d with SMTP id ffacd0b85a97d-4ea7c9483bbmr675409f8f.8.1797374859391;
        Tue, 15 Dec 2026 14:47:39 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c756sm1379683f8f.25.2026.12.15.14.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:38 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:35 +0100
Message-ID: <20261215224738.191955-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144741_440712_622FC8C8 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family), based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], it is applied in the watchdog tree.
I tested with it. The WAN port works with my netdev series, its node
comes later.

Changes since v4:
- bindings: own entry for BCM6755 based boards again, the two enums
  allowed wrong combinations (Krzysztof). William also prefers an own
  entry over a compatible list with two SoCs. Board compatible stays
  "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca". Dropped William's
  R-b on this patch because it changed.
- add R-b tags from William and Linus to the dtsi patch

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v4: https://lore.kernel.org/all/20261212125311.1494299-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   7 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 171 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1


