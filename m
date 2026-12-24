Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3A9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1gQ2XQK;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VynbzXlM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z6c1jcYqHgRfoCvqQ+A3N2WnXw8yZ0hniet1yh/oowk=; b=F1gQ2XQKW1Rzb9KhcOeo59Zvp7
	0d5ISMr42jqgay6P1ISZeSloj0CopZz+WbXD2R1eVRWqNWnzly+X0bUloaBR0/fMepFKMArKe9Di3
	3eBKfHIN6hZHBXbKPB+RRdjpJ7WtszB+xqYsaS0xg5YsvS3+XZ8UQ4LkZ/QA4bky87k0GXMJ+p0OL
	6l35kk3khllgO7X17r9d8zhs3z7V2BB0yN1vbI0JwkHacdx7MdM3c9rvAJzRkXInQD9Hz1GcDiJzp
	+sjsod4hI91A2bf4/PXLnprOjBkEccaRnbbzmwQac7lM4WiP5LzHz/ghhFdtXKkT0iEiZAMQnM3rz
	5t9IT6TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggzK-0000000Eyfp-2ds1;
	Thu, 24 Dec 2026 11:28:02 +0000
Received: from mail-m16023653124.xmail.ntesmail.com ([160.236.53.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggzG-0000000EyfD-2LjN;
	Thu, 24 Dec 2026 11:28:01 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722146175;
	Thu, 24 Dec 2026 19:27:52 +0800 (GMT+08:00)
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
Subject: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 19:27:37 +0800
Message-Id: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a7ceb9ad03a4kunm71cfce7cca02f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0hLVh0ZTxhCTkpLGRpPQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=VynbzXlMlX+tbKVIYV6yUjD1+h41M4qWJQIem2yBG/WLPeHbEqJsxcK6YIfIyHDDKZ9EfhmOxJfc/qt6qWBYIDILQHANG5paeUBDLzJIXHt2iRc9DnPmyzHg5GYSFiH+pK772AliHSAxyou6MLCRyhZ8ysh3rSL32Jn0IHrYoNs=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Z6c1jcYqHgRfoCvqQ+A3N2WnXw8yZ0hniet1yh/oowk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_032759_245262_81F12A16 
X-CRM114-Status: UNSURE (   9.66  )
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

Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
-EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.

On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
glue driver, but it no longer forces genpd on. If the XPCS device is never
instantiated the driver simply never probes; if it is probed without genpd,
dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Reported-by: Marius Dinu <marius@psihoexpert.ro>
Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

---

Changes in v2:
- Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
  adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
  stub.

 drivers/net/pcs/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..19ae5af2335a 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
 	tristate "Rockchip XPCS controller support"
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
 	select GENERIC_PHY
-	select PM_GENERIC_DOMAINS if PM
 	help
 	  Support for XPCS controller on Rockchip RK356x SoC.
 
-- 
2.25.1


