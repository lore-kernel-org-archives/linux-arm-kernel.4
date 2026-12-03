Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615A5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bSC7Tdwt;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bGT1y0mQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CLdg7x3B/2C6i6pM159gZWVWvAx11KOoJGgy8HjT1P8=; b=bSC7TdwtCMhu+fNcE/wqeZRPjd
	3P7NSHQS2VcYvfW+q1HXbx9dFXA6nzeqgUF50kY0EizdTfvAVmI+RInKbxXOSi/YWv+yRYnL2iOLt
	6v1TeQD3zE+mFZDTgDMy2SL8JSClf0fF4neR9YlBKqD/upBq8FVWbIUMe3YHvgK+LU0HL9D3Dtku2
	IpN8ZP3DAhepLId0rC4F0JR2utV0i0S3RuoPF+GrGX92aRtydONvjOtLxVyNKbIQhndYRZvIGg4LX
	fb/oHYUI7PEtXTe3J+GE5QbKJHyUshsY/BSodEDaIw4075rq9novLV5XTnXgaEhJgb2ECJQVo32oz
	x7LLchWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxVu-0000000DNVT-2CBv;
	Thu, 03 Dec 2026 03:29:42 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxVq-0000000DNU6-1Zw6;
	Thu, 03 Dec 2026 03:29:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CLdg7x3B/2C6i6pM159gZWVWvAx11KOoJGgy8HjT1P8=;
	b=bGT1y0mQqF/5NAJHXHjRIvCJagKUZdAmhZKcT8JieZ0wp/D6+75DKQGA00WPrw
	4cGwG4hTbWeFoU9ZGhuM8DqhQnpU4xOT7KvKLoAFdk2Pu/l9bQuSwvhgM3yHaqpH
	hfpF9pew2FVxEwvj7H+AAk7gcAQlISf5zFu5IXMWmm8FQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3XzIJ4hBr21e5Mw--.61753S2;
	Thu, 03 Dec 2026 11:29:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Riesch <michael.riesch@collabora.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:29:11 +0800
Message-ID: <20261203032911.55819-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3XzIJ4hBr21e5Mw--.61753S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFWxCw4fAF1xtw48Jw17trb_yoW8Xry8pF
	Z0ka4UGr1fGF48Aw47CFyruFWFqwsxJrW7Jr4UJ3Wa9rnrZryxC3ZY9Fyjqr90yr4kAF42
	yF9xKa4xAayUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUU8n5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QqZYmsQ4gpBuAAA32
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_192938_832513_2C65DAF5 
X-CRM114-Status: UNSURE (   7.69  )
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

The DCPHY driver calls devm_regmap_init_mmio() but its Kconfig entry
does not select the MMIO regmap backend. Select REGMAP_MMIO so that the
backend is available whenever the driver is enabled.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
Cc: stable@vger.kernel.org
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Add the stable Cc and Michael's Reviewed-by.
Previous version: https://lore.kernel.org/r/20261130131402.81012-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb2fa1d10ca275fa9e449199f0a43d3e82f..0b9be5a2b81529ab218f9a229976c5cddf240202 100644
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

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790


