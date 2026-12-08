Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4876606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=APccelIN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4Qfzcl3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BzmacW+ml26W3Tp5SjIHzj5cOJTf3Hw7miodnWBqL7g=; b=APccelINg0wYjHbpgNKd1swBLb
	bw6Pc32inuL1wUzUisCjB9RdIR9y/omzw+9ljMQlnv51li4nIkLFcmeOIyhhnmupS45CRY+RN85WQ
	U6Lt1rUN/nkZQrYSkhmSWm6mKHw4VpjsM1YPWUQikRVZlFk6QAvXVvaxWsC4KFTHYPNSX3ylxM3b/
	hd42n3q/4OkpfLqAhhKp8RkAmSMDcpoO6qaVlH/6dcVshOzK6oryBVfERUhjiPYeb9Tn9ALWroFWz
	POaA2BgcolSZOmr7dOHwN+WGCOKCRiHlTvqW6aELq2dxUqnLh1MjXIptqRwzXWSImYtk8rbP6Hndf
	evCsZ/3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasjD-00000008nYn-3mIv;
	Tue, 08 Dec 2026 10:47:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasiu-00000008nJ0-1pC3;
	Tue, 08 Dec 2026 10:47:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA91A61244;
	Tue,  8 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726823;
	b=PHOKaOyi+PRv860OzUnSVb/gKTW8PYnfffgBlfjeHYbcKf4ttbF5MA2gr7NjnuUV11MA
	 vMjxNRNu3D7dURRfCrl3+GoX2Lu0VUPB68cSDqkUCBfG06oBOMqrRQ92397Wc0gohLVyB
	 70P3ZziQ91QAZMl0KBq0ki8UKasIjE3yVsr+nUD9r9RSAosnyxsolheTPj2t2Ao4NCugq
	 BGs2IWYtaN4fn+BDuafRpRYXdcb6C4T9sSeU9qbGXwZ9dDofDtCtNdboD1HMKJHczH8Ps
	 G8lQx97/SsmQJsrmDqvBF3TYfPiYyo/zrOV41snpAU1gneX+GFLPGTYq3Mh/oVL4dSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726823;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BzmacW+ml26W3Tp5SjIHzj5cOJTf3Hw7miodnWBqL7g=;
	b=psJBbcYsimITH7xERy5pdGbdE7RyLUK3gw+FeOHVCh62GBrnXnDF9WGfgxkVZuIgy94f
	 sM/H2rITER7lapEBapj2/Q1r76C8+BRj0kP9+CrYbnGO5m6wF3rt8/z4fFq5vh5tPhRH5
	 YOOLl3I5I9J0D1uHgNWkk7Zk9bW8Mpy254Q1cWLLLtCcDc93S9Cw9bVfT2Po6EX8yqDAD
	 zJ/Dij3usVe5BK5v3+uWKvdFkDzOSf/EjthcOzuco5+voePSIt1rLKsJ5x5Haq23hYVyR
	 F6lpOTGO7A+bNde07JjKjCocAYN3d+2GUj0Uiv+QsYyt+d/8Vvh9D4Jjfce0AFuaweQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5E871F00A12;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726823;
	bh=BzmacW+ml26W3Tp5SjIHzj5cOJTf3Hw7miodnWBqL7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D4Qfzcl3N38rKaKXEReFNCK6h4vF9S6vXibicYG9jwc71/YE6vF2KyRp1dP46gy3B
	 enmfk8eR3wODop5J6vB9GsXl+QQntEVfXdGVXllRuatqGNkwdx0/QDgqS3kTAKSD9i
	 ScLooKD6pcJmDF91nY09B6wYQNXVP7ZPcnBj0zgECKb5a5uNH7RmWpH0r3oNzjS7iZ
	 TX5+M7ud95Q731ECmSzddDIffd7MWjmWL8XvjFCJCTdHuSuwlpv7bIfrxIeZce0tmC
	 PXWEOFMfwwp8Fkk26ptx1nNc2wVNJqizYxN6tQ5jYS5DVxSfCPN9Cu+ZLOnLIQiPXi
	 RkRCtafFqmotw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1565F512C0;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:47:02 +0800
Subject: [PATCH v6 6/7] pmdomain: rockchip: Handle pm_genpd_init() failures
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-6-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1751;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=vSRJnxaO9F0+ie2MmEQkNi24ZaC5XlPoQhSOkKXUNKo=;
 b=t05hxKGcq2IPdzXa1zBaIDw5YApQn1cDwEP32U7dyYWNFMG8+9lX1hujjmVTlELAaPu32uXAj
 FQnS2WeUYnpBPXQl6/Ax2ACWzMa/LjeKaD6EYmbgpCIHZ5ZzMmqEx4F
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

pm_genpd_init() can fail to allocate the default power state. The
Rockchip driver ignores this error and adds the partially initialized
domain to the provider's domain table.

Return the error through the existing clock cleanup path before adding
the domain to the table.

Fixes: 59d65b73a23c ("PM / Domains: Make genpd state allocation dynamic")
Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 41ea915c77cf..c308fa32aca0 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -849,6 +849,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	const struct rockchip_domain_info *pd_info;
 	struct rockchip_pm_domain *pd;
 	struct device_node *qos_node;
+	bool is_off;
 	int i, j;
 	u32 id;
 	int error;
@@ -974,11 +975,16 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
 	if (pd_info->active_wakeup)
 		pd->genpd.flags |= GENPD_FLAG_ACTIVE_WAKEUP;
-	pm_genpd_init(&pd->genpd, NULL,
-		      pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
-		      (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd)));
+
+	is_off = pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
+		 (pd_info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd));
+
+	error = pm_genpd_init(&pd->genpd, NULL, is_off);
+	if (error)
+		goto err_unprepare_clocks;
 
 	pmu->genpd_data.domains[id] = &pd->genpd;
+
 	return 0;
 
 err_unprepare_clocks:

-- 
2.34.1



