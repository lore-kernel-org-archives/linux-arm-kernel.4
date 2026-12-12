Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBC1606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IfVZn7cx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUTzGLSW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=; b=IfVZn7cx3p7+S6gFY4lFTVrrKd
	fntB1V4Q7+snqWh1bbGfG0W9tl+UvEDOW7UJyQVDxzfjWOQLgpLFcgPTj2Ok9BgBTNk5nQRshD5uX
	G3ymesizAhO/bu7G7bI9Ip+JHZ8JOI7j9hk7+QIRB7oQEkJmZwZyG14RV9U53gczV2cD4/LParXOG
	HwAGuzy+n/g33N0g8AbSPC9UXJcONz04ES2e5TaRi4ADYTl63w+WY78WVVkIXmeX1bQDM/j2r2nJE
	Hnhzk6obrLh7LU0OwYxBcFyKNJFpz3QzdG7cDdMKpaRv1NY/bIHHQEdaxp6r5HGoWMrPd5PIsnFJc
	njp58zMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbK-000000034tq-41na;
	Sat, 12 Dec 2026 12:53:23 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbG-000000034sy-3Pde
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:53:21 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1742256a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079997; x=1797684797; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=PUTzGLSWoGMPr3SGweLjR/VjXDwsNZtT2oKvdh7ea7a1K2u8/rRzxlaSqGzJirzbVP
         B0+7zPOMHz5ovhZMON3/YJwM4/48PtMrj9XTHcHOR5QfXNigqfQc5VkL9VrQzTPAT0mc
         VZD4S9XIrSNohbZxIoPgtEKo6MrnO3ez8ztWhu8QmpDNX1l3kJzUjBT5oqyXRjNBVoxo
         aQWAbi90dvnU8n+y0r72Hw/bfmxB2wb1yjznafu3m61QqTyMTviqPLhwRl2pxV/BNZmu
         bZByuUfxaRQbMPQYr4WLKFsz8xSww/3nJYQi3AQJHwQEb+yYBDC3Fb4Lj4iQw0lXrl4g
         E7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079997; x=1797684797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=a1xC9QweJ+koHLMsSPwb2pWomxcWww0HlHrMfom0niDD0+0BvvXc6svmf1J7D4Fy4G
         ePN1pKWkl7M89PPUwcKT0qWKfudRFUHxc3cdLtDfESjwK+ilhc0Z6g5qxQaP2TLHPMSj
         iMitfsdGjRy+KGacQIoqAqMJ3S1JYz6Ag7xkP4Ef68vz701wAbC04YOnT9zItnRjxNqF
         6jkitv7PFDyVytuPq2UOnpXm+NM9zTnMKnQlKX+ABe59sqx/3tntqR8929Vb+t/YcNsC
         FfPfkEm3IJ9VmcL8QMbGqalmp+7L4vFFau/ApWEbKWOgRCQLmQfCqJsYoyRPSq1C1FEu
         uVsw==
X-Gm-Message-State: AB4q+uFLg6Q8VDIRxvAceaOKIsdeh97LhEU/ZKU/0B30yR90USF/3v/x
	Nn2fEqJBA2NF79TrFR0D5PS6isFCZlV7QU8b3etGjD0BXHap+Bolk0pjAnKwmJxr
X-Gm-Gg: AZFdTZds2pbWJcUOcUtBIRpJZpsD6QEn+DcYAF+V9tWgCeHQYbOF4g+Kcew1DA7NqBG
	T0vJOCmY3qPGEx9BK1KhChKuADeOBpjB0tE+IjgCG7DpcPzP3prGCgfmdwvBDd0sFtF+5DUIxQT
	saAnXKCKGJKI2OVyFsS3mtpjGxsc++BpUPi7ijh/M/FVs76ylgKylrgbRUtgY4pJ6O9MoFlaX/A
	g3zOWs7veNv53jwe+8ozYo8+xZvVFd5tBRb9SGqmLfOj9vnYhsDAFbEiGvzLsRLUg3SLXtve0Wr
	+ZnPA7ml9vIi7a5Iy/cQqEXafXVfPdnwVntMY//L2lBtD1/KJIaiTsrKHneEZESo05Sd4ML3Ufo
	ZAz7nk21oI67jlOYkRUevWiL+6FKuPO9EZZV6df+kBf5eedhSeja3i1C5uIIy7NprOVyPcxvq0r
	hdQVm5LkSGJb6MysdTGNslKCF/ORLlAAy7SjGSTpLGvLWDw9nuVwImvO04N1CIxgLGPOfjK9LIe
	crVPTKUGI+dE9NenULtLrZo+i0UpdjDEmasRbB5Haf8BAd32O9eyx2AvLaU98Sut6nKTX+n51TB
	MJPMnB14vW3lxxVQopbjI0/b1DVcGBDQP0DzWVjaA6p8pDM=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr704396a12.2.1797079996825;
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffd12csm91793a12.27.2026.12.12.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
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
Subject: [PATCH v4 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:08 +0100
Message-ID: <20261212125311.1494299-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_045318_922453_1790F912 
X-CRM114-Status: GOOD (  13.10  )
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

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Board compatible is now "asus,rt-ax56u", "brcm,bcm6755",
  "brcm,bcmbca". Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   5 +-
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1


