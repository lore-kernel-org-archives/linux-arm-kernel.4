Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D2E606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c4PX7mtp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvLRepgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=; b=c4PX7mtpPnvC2dk2hlKPT4vLwv
	h4tww4Id4n2foRSGP/osZ+9brToPgY56C2+4TV3AEn+iBp/bv7ATRJ2aU4absUes4Y74WkQhkPPvQ
	03BP6zM69YjpkBUhgepDDaSFrCA/JqC5MOgV0Lwsme20bDg96tP113N93DYevixfuWv4A/XZN9PYA
	cqfPFrLn6asrTVAeiDIuw8LcZ1UO71ZnCijS8CwozeuOVZUDo+TWfvYDElHRqn2JegEGlWxmwVTW7
	LilJ6ivaBrPg/OYniZwqUkY+zFAovuHWqVf+uUI4AOPyvngw9ZhP+AfJtzatUlLvbcARgvbF286rN
	RV1+FU9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCiP-0000000BAnK-2X2x;
	Wed, 09 Dec 2026 08:07:53 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbChH-0000000BAZ7-3jSi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:06:45 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5198302d38so93236166b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803592; x=1797408392; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=AvLRepgGpBxgziOLJYUkAMX234Vf+vErirWaVJYACny6IAcmED7MA2BYtvEQXVZB+6
         CXNg4byyF6o2vpo3OpNBCmuVfs22m1uv3y7I9M/5zRAzOiWI7umQdGaLooNsS4QrNPSB
         hiBIkqd7cHClhGJxebfjgZlUBztTuZBetKuWG0vFkwEWOd011a55kACt1xKq4jPx6nNO
         Tm4uc7at6QVjl9wpR2JEp7QKj9Mn/oLYBDmRTOCVmHoC1dVYW/selrXbMFiYilni0xUt
         FHifKykI2DFmtPyCRkXwv+k+JvWQGUE4+up3xNJn2SlwdgIo0esGWHHsv0yp2gdUUhTL
         mnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803592; x=1797408392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=bYjPbzdGZRuB0cstUSngwR+uKhV4eQTIxIjTTIqPN/lJ/DcHfco3PB0X8x62P2ONf2
         nYPIenXcN5K4D+KbjDIPjC2WBVri3n0ANC5Cb2hWo0kMF3vDyOBPUmE0MLFp3r0fv+ZS
         0i/DmHwWIBUYL52v7E2FnBVvB5stMqhkq+D3TgyiT0qqhTrUXHe8BH5l1tgB3IYnvhoI
         PH3lieqHvO6P/H3SQ5nroPoPq/GkK63G1iFdeUTGhpQhIex/5AqR5V4hOyUvNEr1z1pf
         uPo0KFgZPJqW+FRVW5mKSgjAadWkcn7LFo7mMCd4k7Ao6wioP8w7TBQDuStDRm5I2giR
         u5WA==
X-Gm-Message-State: AB4q+uHpzDvyDI+PoSfn7lqtLpmiE/iHpjgUG+W0sFs2CHgQZ2JMvi/9
	vZi0Vl0IF8kcEXtc4rbORRMBzK6SFF3QealdBPCahkW5dZWBpYT6TDheydX8+z4P
X-Gm-Gg: AZFdTZdgip3Ijs507SdUaYoUMHWqY3gcxcrrRgybYC5BXJT1DqaksNE3PuPqmLrK8RX
	15Q88gLZ+eSsLnaMsJun5RX3SL/s9cJ5mhmrzTiYbKz27WSj1YLUdtIoaS1uZ5b9LRLYbViq7xq
	XKib6cQSlRqhIEkY9OPqn6AfvZRNhOWObQmmTViGyp7NKyo3/XQlspK9RY8Rp022YIuD4wHse7t
	C+tk0tkLvQAsNY5bzuwIjlQZNhlzlP4BLiYYZyT10jmR4UuYRJngBUMU2wxqGQey0Gm0kqjAhfo
	A/GI/HIGijRylspF9y4l4+cRWkBO5+GTZgABka0YkCqOxeR85QklqK7VX+wZ65ny7GcawpYLmMX
	SMWTiRKaVgt7P2eZl25H9hKduNE9vGLvJL9W5/lxBCVIDhLBxgNq435alzug9D47ft9CTys26Sl
	9optU2UdVEBTuDeB8D9guPqIQeCbHcpYaGGdQMHpYBKPdC0BwWGy5aSM94FnSEtLNC4VbuC7rsU
	cPvCc82EajneFJYyitrnkaRCuT5lT+GhXj01DEf41Ryqs/ndubc/w/9n08Uw8DNdU/XCj8M3A59
	aePSy1UWORQdmbE/WsnpOZxvwQYMYTmUQ9KVCvAZBnw/rVsUoQ==
X-Received: by 2002:a17:906:1982:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55965eb806mr101579866b.35.1796803592046;
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d484sm57291866b.68.2026.12.09.00.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:31 -0800 (PST)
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
Subject: [PATCH v3 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:25 +0100
Message-ID: <20261209080629.24676-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_000644_051385_1E206E27 
X-CRM114-Status: GOOD (  10.90  )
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
family). The SMP patches from Linus and Jie are in soc/next now, so
this is based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], I tested with it. The WAN port works
with my netdev series, its node comes later.

Changes since v2:
- drop the reboot node, use the watchdog restart instead (Linus)
- rebase on soc/next, the SMP patches are merged

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  21 +++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1


