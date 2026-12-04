Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F90606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P8R6hwsu;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il08WDN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=; b=P8R6hwsu4WKkkc07kHI/Qy2qIW
	PluZszcFm3mm8cStbWx9Hmw5in+UyApbOLdMJg3p9bT19QH8ja7DkMVKhD/TjoO19Z3bvwjHDIzvI
	JYtRqF3gz7RcY6Y0Bkh7YH+AL7SDIB0Zc93GlP+UWSV8as9YOAehHWrgEzgiOteBBKdSHQ4UuupcT
	qwZirBgmvCDhqGb4KiutWIYZpBEBG1vWI78Ep2E7JhHBGgT8VtjlGwqUWQ++Lbmf7ETlW2bvrDcZ8
	IWUtLJ41fW9bNAvIu/pKwJsVOUFhhBgz6K83Eu114N5c/Dy4Y4pOkxY5DhxXhxqRc8SBeDECo6Bun
	wngwwEMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwT-00000000i4F-3KVJ;
	Fri, 04 Dec 2026 15:11:21 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUw9-00000000hyt-1ZqW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:19 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so177621866b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397059; x=1797001859; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=Il08WDN/09rWq1yTO92KYhZ+wKVghPP7PFYf+Av2hbL1Gf5vBBdvSJVyR3uDDOS2uI
         s60hgE2NObqvSSt/zKl2/9AFvzZHK9ow7ZOSxZL/B5Q3ABdCHSUV+Lhf+N00v4t6JCaT
         yYMsjfpnWuwFYqD2mLMYhMGbQ3el3isifzh3OtgQNsCkQZGeO3OIgqHmUJE1MD8NouuY
         B45QGO6y5pTmz93SRgJbts62EnBvp4Oh3HWgcK8+GESQ7mGfk47DFqfp+wtFb9w0RToQ
         9H77rjNlZZEED9XIh6yQgXDRFwZOsUX0CdYa08r3m3PKIbyzRMNvTwRJ/FkDE++7RwVk
         GD7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397059; x=1797001859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=zVXvN4+e5KvyYK2YZkRcat+Rin5pPKgis+W7+c9TLjsjSHYUCarqR2Tv7JOa2BuhNf
         Epq1MwDROnNNkXjZFRguUUha18C2tE2ZYpE8qLbktJVvI1XknFgerE1AR+4AJi1gKZ9N
         I6KGbj2hwhO4bDqLGCOFBwz4yXSCkK5dQ4X0u8f8xpGj7uiXns7gRGuBZpWc2Q/tYtrU
         oRMPukUXqCgxBT6gJHPv1RrVNE9Dh+spHLN17iNR8lGRaODDClaZieuA5P2s5DWTVGK2
         h19TSaBim4WCGR8X46EWoDj3jmtzJAIs9vGCtRmLJnRcadvbki8NXma+uKbGM5m8mnIP
         DbUA==
X-Gm-Message-State: APuU4Z8O8SvuhqAKNWW5JiEIzbEiWmz9TKtkfQqS8hTKBJGohPy57emO
	ze6xQG7rTrEAC3pVV3idn6LrKUHIyupqdU4+GnRauYakrXmnHkWREG41ORsdSFPR
X-Gm-Gg: AZFdTZclUHQivKsAWOmI/wf1gFsWIYYyjeSbtgw3aqab+9A/EPDqAeKEt8UPwVKEd90
	LsmsYhAdEKTz59ESZOYpIbirx3RRMMWsLj4+wgcBCHIrhPYFppopp6yexaTA8nQVyGhs2ORGHnL
	YAzTjyPJHq+JbNlhpjZX0A9Rhfqbe1n2CEc/yUgR8goNpKccQ7qEgIZyZGZFB9BG8eRrzvBUZxE
	TZW8TcY5y73reur4LvG4DSW/xe+Mc6/YUcBj7/zK8gi4kGsyFH4jzsNPiTQYc0v1coWDy4uwszy
	eKrXMqlufvkHVYY/qou3gR3idZOGrt3Q7vk2ZGKYIBQLYdOA34YnUHPSSRE8lnUHtKUdp45ORNI
	XvM3N91Bl/ku17Tf+OSO2AISb0FpuzBoXXM2rzI8BRsPvyoZuOJStzkyEPY+Z+ID5LCz2ECndMK
	66hVJoKtMipXdOPNjHWEUEQXkn0+3jXub7hRtz4iEeizMqpWAgxJMzPOi5hlc3yddYCK3A1TkDC
	2Zli4HeFRiH6bFnH4bx5HJwwVjpwRYhb2RBZLf4ZhqB9vEX0f08EgsVYPXsgKszIMygnxUJTyI7
	6EPaKfRR5PTjjKroCl1+75+C6vw=
X-Received: by 2002:a17:906:ecad:b0:c52:76ab:1f26 with SMTP id a640c23a62f3a-c5276ab35a1mr20686266b.21.1796397058895;
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7050sm130371366b.38.2026.12.04.07.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 0/6] ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:46 +0100
Message-ID: <20261204151052.393800-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_224817_8E79DA28 
X-CRM114-Status: GOOD (  11.57  )
X-Spam-Score: -0.8 (/)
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
family).

The stock CFE has no PSCI. It parks the secondary cores and releases
them through the GPIO GeneralPurpose register, so there is a new
enable-method "brcm,bca-smp" (same name as in the Broadcom DTS).

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only) and the WAN
port. LAN (BCM53134 switch) and WiFi are not done yet.

Patch 4 uses brcm,bcm47622-systemport from the series
"Add Broadcom BCMBCA SYSTEMPORT driver" sent to netdev.
20261204143652.386911-1-wafgo01@gmail.com

Questions:
- Is "brcm,bca-smp" fine, or should it be SoC specific?

Wadim Mueller (6):
  dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
  ARM: bcm: Add brcm,bca-smp enable-method
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 .../devicetree/bindings/arm/cpus.yaml         |   1 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  37 ++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 arch/arm/mach-bcm/Makefile                    |   1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S            |  36 +++++
 arch/arm/mach-bcm/platsmp-bcmbca.c            |  79 +++++++++++
 9 files changed, 281 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 515c03e1389da18d7b6c7fd771358b06c88f58af
prerequisite-patch-id: eda30458b90e0f926a5e6b535feffd678d7136e0
-- 
2.56.1


