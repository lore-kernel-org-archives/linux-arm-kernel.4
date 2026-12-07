Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768FF606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rnS8OWYm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m35mPcm7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=STpoKMjhzhzYgop6aNG7DjviOC1XuZs6U6o0cxFkkgY=; b=rnS8OWYmMMTj6skj2GjaZiinE+
	7BqfCSXJpQXxr+2bt7c4xOXo5dtqC8/5T62rhfpwJ+Xr+E/Igb575WNNYWQfz+zDf8zYArN4tbRfo
	DH8bcNWP8ywYkSj2MRs+l0jUmd0M1zdLVp9zlnCLdhdck7FJ2Ig5cFekWHVLdkWdvmXWvUny9nnnS
	dElFSWrWM8X4r39jdY9EVar5pp3rELuUJa6skEevMYHC872Ghfrng4hoMlmTE1wBeZSDr2rnAgrs+
	1rKydoDitwxdWXRv3RSvDUP07Mnplyc6c8MK7x592wLh0moPCSq+09B/6N6YApDPAZN6BQUoNJg4X
	MtuO7uUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnc-00000007Zwt-493w;
	Mon, 07 Dec 2026 22:03:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagnS-00000007ZqU-37Z7;
	Mon, 07 Dec 2026 22:02:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DD04452C1;
	Mon,  7 Dec 2026 22:02:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680978;
	b=v+ta3InwU/aIQGm4IAsQKqTFakYoE1+PDDzQZiQXkdIl8RhykhcXHLJasfbgDP+IYgmQ
	 8uzhSLnSAnA1JXMPGGMAvkTrNlztihiPHb0qNuJ5S83t8yfM7zW5aQIKjz8unK31aAZZi
	 vahIf3vxBLpV6t+C6nMRYN0Oqb0THlYlaqKhGhSrN+e0axRVENSHnGrvc5TesqoBcJZAp
	 laxwpGlDlGzOPQWclS22m1IyLA6KPW1yWjxwMFr2gWnFdVaIt0BtIl0gmu+Iz3AHKZLvY
	 5/ThCaPpuSbgF+Ivh7ljJ8i/cUOotmiVW4grOeBosOV6XsPhD9GlGGJY5krbu40xRuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=STpoKMjhzhzYgop6aNG7DjviOC1XuZs6U6o0cxFkkgY=;
	b=WwKfo5FtwJ+WQsyxvbr8poDiitXSM/bXEG2KxZiSPIxKdL0Scla9toqxh8g9j1PyVVBV
	 vo/ayrCknB+veYtLxelwZveYnZIJAMtZ2QN23esmRT/M2bdakCrrkyXqREw1uV8nwOhTC
	 l+zO6Qt+2SYeNx5C9BrDx8JW7iUFVYs5deup6gFkJaNOZpjjvkNAQ+Rl0TOijGtmMmU+c
	 paL7Uzc/5k4WHkWXRMN4M71sJpRFk19IqviOOdiPwh0EBZkG3nq9qWTPqqkyOkdKZY8Uo
	 VWUpYFQphuAF3qJVUyCv/OzAYxPRo7kebh8JNkaFEOo4jpc2FMlBqh4mo/BU3XdIrhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D7951F00A12;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680978;
	bh=STpoKMjhzhzYgop6aNG7DjviOC1XuZs6U6o0cxFkkgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m35mPcm7EN/PwgSuBO8lU4Nd92Zc85LxwNfccOotEheLdBSta99QrST0BmgW694mB
	 rM96AajrfdYw/Gwu4JytS/enxKb/stzVSi0RVPeiY+0hK36gRE8NxRMfoXUG5a3vNt
	 qJrMqmjMxsSXpED+B8LBrLdJkFoLErqhM+2yGHZQ4FMQAtPVsIiNKcyd1e8cP3Cyeg
	 eZP6UTQSTTYHljqR+bpNi/LdbTOeHoFVHbnJAsrFmV8VMRm8aaiR97I9/IR0XdrB9w
	 i20g4uuZ0D01Vy1r7xqWMh1c4jsegbNictpZpUZn7jITa8dlT9NZOcg1pxm0wT2hQo
	 XxRRSd6P3xcKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E00FE50F4F;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 22:02:53 +0000
Subject: [PATCH net-next v11 3/5] net: phy: stop postponing PHY interrupts
 when phy_suspend() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-3-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1941; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=27RbVic7wHWhH+MWMSqV9SHL0GzkztgsckQ4vvWb/e4=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniunxHrs4tKT1kdzzfUC3VtuXqrE47N8/mttzdjtW7r
 dQUZld2lLIwiHExyIopskw4pHErY8nVv/4e5g9g5rAygQxh4OIUgIsUMDIsa7m6925pk9Hu/uuH
 g/6ULbbesPq3rMb6xhd3pI8ZrLTbyPC/2GvLai+d1N9Z0W/7V/3XkbZU9zBffuZxcmOwb/GUt1y
 8AA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

When phy_suspend() fails in mdio_bus_phy_suspend(), the PM core does
not resume the PHY. irq_suspended stays set, the state machine stays
stopped, and the next PHY interrupt disables its line.

Undo the postponing and restart the state machine on failure. Set
suspended_by_mdio_bus only after phy_suspend() succeeds, so that a
later resume does not reinitialize a PHY the bus did not suspend. The
error returns of mdio_bus_phy_resume() keep postponing: the handler
must not run on a PHY that did not resume.

Found by code inspection and an AI review agent, not reproduced.
Tested with the series on Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy_device.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index a608910a2eb6..ca9b7bc4e06a 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -368,6 +368,7 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
+	int ret;
 
 	if (phydev->mac_managed_pm)
 		return 0;
@@ -385,9 +386,20 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	if (!mdio_bus_phy_may_suspend(phydev))
 		return 0;
 
+	ret = phy_suspend(phydev);
+	if (ret) {
+		/* The PM core skips the resume callback of a device whose
+		 * suspend callback failed.
+		 */
+		mdio_bus_phy_resume_irq(phydev);
+		if (phy_uses_state_machine(phydev))
+			phy_start_machine(phydev);
+		return ret;
+	}
+
 	phydev->suspended_by_mdio_bus = 1;
 
-	return phy_suspend(phydev);
+	return 0;
 }
 
 static __maybe_unused int mdio_bus_phy_resume(struct device *dev)

-- 
2.43.0



