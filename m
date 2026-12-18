Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3276606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YdPdzBbf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUqMWMq+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=; b=YdPdzBbf/mD5Ewk1sKf8xTdjUs
	/d0Lp4N9dTIhQ+TyRgkvhcxRwZ1IHudXNmchx/cRL1k28h0H3V77GeCARlM1owkpGe00llZtYKZx2
	aIIvxJWJIf+cee9tIWsETW9RtFvGMetvTfBpYrgBiXFJgGyu72XsDoi4L2b+lGZyiQa5XmGTGSSVT
	r9jNMDwew5r7bVJTqCYRnV/7AKoooMCFtO2lwPFDHnZJGZTEmntMbDi9OJs6VYGUOdpscLkohaAaO
	TXC5iDq9bzCGWY90gSMpxV89nzPWQbBcJ6HT0R+ZNyE7xNEnOnM4Ct44kjkV0cwSYYWXvE9Y9Gu7l
	uj2Q1C6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtj-00000001j16-2lZJ;
	Fri, 18 Dec 2026 09:05:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtg-00000001iyV-19EJ;
	Fri, 18 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD7B2623A8;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=hj0F5dguDgAssaXuVcxkkxABdVLs3/90vZmI4GoaJmZICIcGj0uy5j3tuDJ8jtJ+30nr
	 uLW/mwqZrm2FliopcYnxkjkFBXuRnFSrShqYB0NopWqdqwvKQrbiu/x02QG8jeodMAmpv
	 rz3/cZCmZfHAoaGeC3GWJzUZxrvjS5dafZ0G2oiWsi4jROaCRtfoQvpuN8SsuWzjQ0rQj
	 FJjPHcsDflZtoDH8ThOuf80juD11cMNcqb7wTxkBQm4xUulTD2VnfQMc2P7nj79rM4Wud
	 D97ZkhQO1/UbzQfhP2p4/LtMT4oQdxMQzJB2PqudYicHNcCcPKtx590hyCcqCQ5+OQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=;
	b=CLS1uWkemaSQOQk3zH5ZzgSc2astwZhY5GwKcV8hZT0hVe9TZ0GD8qzhLOpsgKAfEpjh
	 zPTOcDjNUEa+2YNDtimRe/gXzjtWzil2i+shQAvOQntknNpct/r1PrZwQOaqdJWxuA5eg
	 x/dZNS9T3bmOaHRTMEw1yzyoRNcsfACxXnj3lIj9KWniQMHtHdS6irowTpogqfgAccO7o
	 R3NsjB1zwUq57VCs4n7GD6gmXK2Ck69P2kNoAPodeNcNiKomf7FeFo1RAtpzaddoZJ0Z3
	 ooICUKXTTz+E290ekb1eHYG25AMGpj4kX4WB0QX+qNPVP6VbvlZScfH0yGc3ArPMkbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F34E61F000DE;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cUqMWMq+xywDwuF9yJS6V3R8vV55CyscUcoZptgPyPSXMF0VC7AMoNUOjhA2aGAlP
	 PJ5y8Z+x2tvQutlN+yVjQE0L6S/OSF0xhXNSFIvuDoAw4cbUpNTH4HjUlEJt0yshdY
	 JtkQpftF4pM4TlhZP9AJVV9sam/K+2tu8i8VN+KVpDnaCH+h7Bbh12ymSwYkTUXKaU
	 QC8OzUE6FQ4LdqT5xg7FH7EffKNgBIk4tul0pbgKqQol7faPTddsXl1LWtFs+p/Z6O
	 4WJgCS/FVfikmD8SsWC/agodGM54XMBPut0WLImLnHQM1FKMtMf3TsvDtLCeuRAmBm
	 LDu7L7xLSdlCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BDE2528BD;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:35 +0000
Subject: [PATCH v7 6/7] pmdomain: rockchip: Handle pm_genpd_init() failures
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-6-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
To: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1751;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=T1XL+x78oK/AVN5xcmBRcAYRRTTFGojBK8DorwIUlX8=;
 b=jlj4xHBCdDOe2jZ+WrqtRL+1vjEk8cS6DEN+2Dp3Vv+qu+3Dt6rVXvBN6USKUk2EPjDPGGoVH
 5Gb0E4XlKBBA7qW9s8IJ5s7mJtDLABiakhD4Yod8H7he4Ez5yCd1YSC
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 75d639bff153..e7d4bb8d3136 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -850,6 +850,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	const struct rockchip_domain_info *pd_info;
 	struct rockchip_pm_domain *pd;
 	struct device_node *qos_node;
+	bool is_off;
 	int i, j;
 	u32 id;
 	int error;
@@ -976,11 +977,16 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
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
2.53.0



