Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FADC606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OK8LQgxM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anMz3kiS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=; b=OK8LQgxMh8VJvTdUDu/57mQSco
	semI7Gvll4IFYIVOXW70IJgsiIRXx/SrjhIxWrvKg6djPZGO7CsSU7f2u8Uy/ZuOSWnHvpMxSkLC6
	AMPlTdkwuFKj+ErTJ5Du2uODl9w3+RUsatnycflXyCF99hO9lCxX4TM2aFxI6ylBgXbP+F2aFiseZ
	FWKqbX/+yPm7B92AWHYoHegeXJyqqVOIECxGFQhjnQVYtUZuFWBcTkNwNm2S8MLzragE1vKDu/vjX
	9CsbGdeDM/ZC0/MAn+teG2yGKUwWuX2ESqPm6hTRnDa0Q4JhwXT3fm/jA8U/VyMqRPvYeAiClmtND
	M5YBqC+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1K-000000040IJ-3lqC;
	Sun, 06 Dec 2026 19:35:38 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1H-000000040E4-1VAI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:37 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2715240f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585733; x=1797190533; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=anMz3kiSgKBTh1Vg7lDySOElzroszG/dlstN0I4R411KHxQRFB/deHDbhvOGmBucmw
         Lmh8aBHcO5cjJFE5VCbtR1LqBiiJVkxAhrbH9/76MJxCyvcZEITDt3WS2LlZx3VKck9V
         zWPA9nb9MPwEChD/pakwrM8tDXhRHeYy0FIg4h8TPw/cvCDCxOtTbQf4K+fJ+9qLQF0W
         ryrGHhLCDnQlI4hwJj1Oe60mafK14AfiE4oDURJsJ6pqb8cc+oGAHFWhSzuqpDA6WYm+
         sYtZknfWaI8nzizzxtHhrd0rBIgqYAPHdc0Qwwi9sBFuHhHq069KSVBvAJSJcJ8ky1Iu
         5P6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585733; x=1797190533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=boU1rkUoeXjfcpQR5Dx0IAtQzkqx/k9OIuStJcUtk71A9MVhnOWZdIr4Ar//dCotA4
         0yvg6kFSYJDR+v+CK/L+6iaCTGGsBNapqqHCi5kCpdlYeZhNXK4pogEJBzVWiJkV2q0O
         MWmTGhfIXrtlNFUHH6qK5BvednCKI7bnk5juUBMu53bfPgsxHN3wy+IEbtq1mzpr11ad
         WQy1a5Kls7W1x13ugDNsnQln30aN4vJscwEB9sCU2d21sKJlmR8b3J9fQuliSBAJWqml
         vp9lp9+S92HOObiAgYgQRP+kzGViC2pO6Fj4F75vrU8mtMIlmXpnF92jXj5CkL9UMAGY
         vDkw==
X-Gm-Message-State: AB4q+uHXAliO/NMSfGc5HtcXEpV9hoKTmzF6pLy7xc1KV1tNbEq98v5g
	/ZNR2izAJU7Rm9+1akxCbyNQSioZUCPRIxTBQjrrB4UvjbjPwpqlFGYVeTTaUFeU
X-Gm-Gg: AZFdTZdkAIyicCviT0JTJgZF9BUaW7KCz1grTvvJsYuynATfmvVPNcsBp3SQLLmJTnf
	IzhnMQmXi0WnWOAbYrHnm2CB4bwYYbSZWEveGuSAd0qmH9NKkdojZwkxdi7cP8pRZmjllt2SgVX
	vCDZ/O/GoQ0zukpj6318AfGVlP3mHgMyXSedpaqxgaHl/GBN2EUfByCe7Xc6b0EuR7ylkdiq2Yu
	Gd6GxXXJoIQUOo2vZHdVPyEgVKuWSHLcnabQUfzU79CqoUgIFMtBRHcNjdPbzK9NgRpb37MWi9K
	ONZz9X5h9ZQKVpjNwYIqRPpF1sUQmCfa+mNN/vdgnqTw78tlPMH/vqD3oaAlKmBBm6BZRrGUTDd
	sUK5/VTJOT0Q9QxtwNpTo0w9i23ubZ9q2aE0SYZnthmWJf6HErGwhRzXblblEgJKc54tLl0xqBT
	EbccVJ8rlme2znpdDsPahCk+YEt/iEBXe5lgqRYMA+Z1NiBIciTzRrbI2Kf3Y2GhKYSE77Ry5/9
	+L/jMx4mJjbXTYapZhXCj5L4TfjMEy8F/T1l8dftmiDSRFSzs1vW+8otCno5S1bIQR17QW7vSlz
	UvcnaV5SjF8QKHbmeZeYYBmjXzLLpUA5mND0kM57U69Inlsd
X-Received: by 2002:a05:6000:2f87:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4d1ebca0b25mr17409481f8f.39.1796585733376;
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm19032861f8f.33.2026.12.06.11.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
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
Subject: [PATCH v2 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:24 +0100
Message-ID: <20261206193528.136838-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113535_420514_4C4F4033 
X-CRM114-Status: GOOD (  11.19  )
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
family).

SMP needs two patches which are not in soc/next yet:
- Linus' "ARM: bcm: Send the BCMBCA CFE wakeup SGI directly" [1]
- Jie's "dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp
  secondaries" [2]
With both, all 4 CPUs come up on RT-AX56U (tested 4 boots).

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only). The
WAN port works with my netdev series "Add Broadcom BCMBCA SYSTEMPORT
driver", its node comes later together with the binding. LAN (BCM53134) and WiFi are not done yet.

Changes since RFC v1:
- drop my SMP binding and code, use Linus' and Jie's patches instead
  (William Zhang, Jie Feng)
- DTS: disable PSCI like on XG6846B, cpu-release-addr only on
  secondary CPUs
- DTS: remove SYSTEMPORT0 node (Florian Fainelli)
- DTS: MAC address from CFE NVRAM as NVMEM cell, drop
  local-mac-address (Florian Fainelli)
- TWD: document the larger register window, add reboot child to the
  binding
- sort nodes, use BCM6755 compatible, add board to bindings

Partitions are still fixed-partitions, I will look at
brcm,bcm4908-partitions later.

Thanks to William Zhang, Florian Fainelli, Jie Feng and the Sashiko
review for the comments on v1.

[1] https://lore.kernel.org/all/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
[2] https://lore.kernel.org/all/20261205080738.1477219-1-hjf3108@gmail.com/
v1: https://lore.kernel.org/all/20261204151052.393800-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 ++
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   4 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  29 ++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
prerequisite-patch-id: ce4a9efb01e7fa9ccd4d540618ed8248e936b5bc
prerequisite-patch-id: 976421534cfb14af967dfc2b1ba8f18d6576f2b2
-- 
2.56.1


