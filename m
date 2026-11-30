Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912A9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ve/u1JJi;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E3ZIWqis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Uv/jHOQ3u93DN2WpUYFli7+MD4nNIY7DLqJx2GSwqW4=; b=ve/u1JJiTWNzdYxlH7svHL70sO
	ILAt77PBeMd0KTNaRnOplRRK0wwvx42g37teQpEHPY4CZJbfTWiS1PfbEakELS3OODGR8N9GC+3NH
	RMfJnjai8rB+s6FCXqGjgnysZTdU2AsWy7FD0gEY4PPvO9UR4OxxqA5yext1EjZMcNJYZeOmkq/u9
	W67cLfTKaYXPtbOULCUz+3WZbAaStDQnOXc89EVIr2qQFLQ95o3WwCm3jRi0iwB66OyLbbZNFqTSd
	eM4W7OCyPsbrD98JJ+yrHTsB0rY6QlDQEhpCwN3/qSaNQ+R/iCR/10yKe8wzjpV3jTbYcXqo8Uyzh
	FTPv6Rpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1Dv-00000004f8t-0XZo;
	Mon, 30 Nov 2026 13:15:17 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1DB-00000004ehy-2ZBk;
	Mon, 30 Nov 2026 13:14:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Uv
	/jHOQ3u93DN2WpUYFli7+MD4nNIY7DLqJx2GSwqW4=; b=E3ZIWqiseN9paDjoEG
	BnTjt9AJLzSk13yWe4bINnlzHcPupP10iPyYQ69a61BoKSXWyJvdrUSrMAVuKWTv
	1i3Un1ZLqJtNv7wtBSs+477Z/dhekUDD84g34FGnmKxzE5Oew3w+sxyV4fIcGerz
	QJ3p/Dq8e1ML3EgBM7O0ZFDNM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNxOcdg1r9yBqLQ--.3880S2;
	Mon, 30 Nov 2026 21:14:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:14:02 +0800
Message-ID: <20261130131402.81012-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wBXNxOcdg1r9yBqLQ--.3880S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKF48Kw48ZFWDGr13Kw1fCrg_yoW8JF1rpF
	Zaka4DJrn7KrWUXF4qyFyrCFWFqws2qrW2yr4ft3Wa9F9rCF9a9as29FZrXF9rtrs7Ar43
	K3s5Ka4xAFWUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R3iq2sNdp3N7gAA3X
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051430_188534_757C2097 
X-CRM114-Status: UNSURE (   7.99  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy-rockchip-samsung-dcphy.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_ROCKCHIP_SAMSUNG_DCPHY does not
select REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb..0b9be5a 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -88,6 +88,7 @@ config PHY_ROCKCHIP_SAMSUNG_DCPHY
 	depends on (ARCH_ROCKCHIP || COMPILE_TEST)
 	select GENERIC_PHY
 	select GENERIC_PHY_MIPI_DPHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the Rockchip MIPI DCPHY with
 	  Samsung IP block.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


