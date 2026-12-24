Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2059B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wLkNW/D1;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VWPAV7ct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=84KvovpmAqqndaT3O4VA/1Rz1adIbIpJApjbLjdKGBQ=; b=wLkNW/D103qFhDnIaRwo9Z9pIQ
	smzNf3SF6q26yLDrJI7TAB5f6/d1GQ8cJOjYJbVtFwQuFWBanFtgIlIpWOouGBtiwCBEH9ZCi222c
	/kCTf8bc+mwNqmelpO6HxiLjikHP+ItpeaMaufzSb4nX7et0S/wbdk9gbYydPaNTqhTsMNQqeveu+
	JYWJtC2mSpTfh576T57WDyK2hQZJ7UBneHW2nNtMCBdRGNrXoqt6HdR6CS9UWN0s1ZOl2faVxu3qy
	kJLr+PJm14Pumf5hfQgCriYzaXOYM1beklmGgqVJzAfZvu0sNcANHTLf5+Tz6gPyboqmGJ5rRn7+s
	9hxh0Zvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgev1-0000000Ejxx-3xUk;
	Thu, 24 Dec 2026 09:15:27 +0000
Received: from mail-m158208.netease.com ([47.251.158.208])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeux-0000000EjxS-2GhQ;
	Thu, 24 Dec 2026 09:15:26 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 721d5e2ee;
	Thu, 24 Dec 2026 17:15:11 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	Marius Dinu <marius@psihoexpert.ro>,
	Heiko Stuebner <heiko@sntech.de>,
	Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 17:15:01 +0800
Message-Id: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a755400d03a4kunmcafc8623b5b1d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHx1LVk4YGR9JHkoaH0gfGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pOTE5VSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VWPAV7ct0kzU1hnkBMDN7wCzTSzOJqNXzhn1M+1bSa6dYjmT54FVSKqbab8FjfBh99D/10gwTEy18O8QIVJAETi+rlwZKBLlt+J8keyQ6/nU6zvJ4aVUh4lPI8Ev9io5PyTAe9scL9VGMVVuRw+zj/qtGCcN/mnnLqCV/F4CK40=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=84KvovpmAqqndaT3O4VA/1Rz1adIbIpJApjbLjdKGBQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_011524_478980_BACDF2C0 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
PM_GENERIC_DOMAINS_OF.

RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
PSCI. All devices with power-domains then fail to attach to a domain and
fail probe when CONFIG_MODULES=n:

  rockchip-rga ff920000.rga: ignoring dependency for device,
  assuming no driver
  ...
  panfrost ffa30000.gpu: ignoring dependency for device,
  assuming no driver

Make PCS_XPCS_ROCKCHIP depend on PM_GENERIC_DOMAINS instead of selecting
it. Since select ignores dependencies, only select PCS_XPCS_ROCKCHIP from
DWMAC_ROCKCHIP when the dependency is met, and provide a stub for
xpcs_rk_create() so DWMAC_ROCKCHIP still builds on RK3288 without the XPCS
driver. RK356x already gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Reported-by: Marius Dinu <marius@psihoexpert.ro>
Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
Tested-by: Marius Dinu <marius@psihoexpert.ro>
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 drivers/net/ethernet/stmicro/stmmac/Kconfig | 2 +-
 drivers/net/pcs/Kconfig                     | 2 +-
 include/linux/pcs/pcs-xpcs-rk.h             | 9 +++++++++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c3346b686999..b87f3516128f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -170,7 +170,7 @@ config DWMAC_ROCKCHIP
 	default ARCH_ROCKCHIP
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
 	select MFD_SYSCON
-	select PCS_XPCS_ROCKCHIP
+	select PCS_XPCS_ROCKCHIP if PM_GENERIC_DOMAINS || COMPILE_TEST
 	help
 	  Support for Ethernet controller on Rockchip RK3288 SoC.
 
diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..da06b0a11f97 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -26,8 +26,8 @@ config PCS_XPCS_PLATFORM
 config PCS_XPCS_ROCKCHIP
 	tristate "Rockchip XPCS controller support"
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
+	depends on PM_GENERIC_DOMAINS || COMPILE_TEST
 	select GENERIC_PHY
-	select PM_GENERIC_DOMAINS if PM
 	help
 	  Support for XPCS controller on Rockchip RK356x SoC.
 
diff --git a/include/linux/pcs/pcs-xpcs-rk.h b/include/linux/pcs/pcs-xpcs-rk.h
index e3ca3d51f7c7..34f421a76ebd 100644
--- a/include/linux/pcs/pcs-xpcs-rk.h
+++ b/include/linux/pcs/pcs-xpcs-rk.h
@@ -3,9 +3,18 @@
 #define __LINUX_PCS_XPCS_ROCKCHIP_H
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/of.h>
 #include <linux/pcs/pcs-xpcs.h>
 
+#if IS_ENABLED(CONFIG_PCS_XPCS_ROCKCHIP)
 struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *pcs, int port);
+#else
+static inline struct dw_xpcs *xpcs_rk_create(struct device *dev,
+					     struct device_node *pcs, int port)
+{
+	return ERR_PTR(-ENODEV);
+}
+#endif
 
 #endif /* __LINUX_PCS_XPCS_ROCKCHIP_H */
-- 
2.25.1


