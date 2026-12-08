Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB84B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESaLbDk+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcYtPuG6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=; b=ESaLbDk+IHoqF0yzEFCx5hwc8O
	r/IV2pIZMCfTArsSjJSOp39pr7dHY/1C1bR67r2sdgzRK7/aZnjxO1Hjw8UfJ6mhSxOAMdvrNW9sP
	Mcf7NmkWU6AycidvEOKV5rI4XrbX5T/2x/5lx3ZpEsz7KV8s0rN40HP2hA8XLD3C5NDTaK3qLw9Sz
	gYr4Nx/0DKoLSf+gOVZ49G4D4kBpOBlMA4915ErmhUpYyXx1+5BQmb/pU3J8zBlX3k8cLN0sWsdX8
	SilMvgW5S4qhmQwUwFvyPhB5BRmIY7akoiMWPuI4cYVpYH6B2JwSGA8ViIgVP5ytAK7OBEsrhORE9
	ilu4beKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasj6-00000008nRE-27Vn;
	Tue, 08 Dec 2026 10:47:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasit-00000008nI7-2GfE;
	Tue, 08 Dec 2026 10:47:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF08F4532A;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=jVVPABsxSvUr1bEzOUsW11pp4PBsrjxeGT/ZnqXhy73C1QfIJAnwCFN/IuTL4icMolJ2
	 q31oA/aObzn087WWn5CkUcH7vt2knVUbtEKIL1Hfbv90il115MbmjpsYBUHhHAtBT8Vmv
	 /pJpLWFaxJYds/kSRX1fO5ubaTTbf9UxvEN/qr8l8psXk0Ah3E9Y93Rn6h+noSaNeq5Bk
	 R+L8MkMEzIObDAhb+ebahtHc7W9Rsh4NvcUd5eW4Ua7VKB8KHzwo+e37ZuSToAj1EwXUJ
	 46QVZWxm/olnJ9fkP9SCYXlSKsTryDgI/VuuXeRFa50phf27wpJ2IUg4+bcbRrpYEQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=;
	b=qA4fUt5PE2VmmZgZqfOEgeDmZJcylgqKup0xew/xmaLPi9N2RQoEbunMRD56eJ958ZM/
	 30lgMONDLz7XHT1lfDTJsH/1BGJIJ0GYGID3T4VArdh9u3Uq6qcxlX/rJ/o0dnNI7VDbu
	 KXJ8zAjuoxsNajvm8/1UrCserlF7Q16HJoRFWbNMMSniNqlCe/Y331kciTMhMKKB8e+k4
	 FMbJCAdiKmdrurd3hVnKXVcmLP227yTK7z1TQs2xAae0O5kf2geEDksHEZ3nMGEiEDUz3
	 kp6zVhRJDSmh5L8N83WZ+Wy/y00FtfyhHsrHckdBuy0RYN3Hdz9V+LuIFYl4YeH8zpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1345F1F00A07;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hcYtPuG6n1NGHb5sV47c0Mr2SK3BxfT/mBikxqP0Fwytmw3Ro0KrRfFcseo1MlT1+
	 w8yHTbgqm2cnBpbfCL8ZWTmPnelA/GAuQ3uswiJdRa58IkHLgbH1+ZfjhRXM/qgfqw
	 9KlXOQ8ZZ5wQt9r4y0lAjXQuqBwaMCjHCtMcuUYkGY3qQrUyGtTMhGNi5kzyKl4yuT
	 RXFhhqm+MRcNteSTOfGaPLiyaCjP+bhXk3sK7Matbk+jSZwqMguKhfysv/fDV05zLp
	 +XSzCjjlrGsyIht3aHA4CT0UwbCKKsnRM4G0hD3GNuHJck3iEyRXnulqOrtmeIepIb
	 RyGIjqDWXf8gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FF07512B4;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:46:59 +0800
Subject: [PATCH v6 3/7] pmdomain: rockchip: Allow per-domain idle and ACK
 status offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-3-600a5260268d@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1944;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=hr1LAxzPuScmo29JdC329SjUTFLN4ewzMzpRTMLPpAg=;
 b=e17EL/cSAMOfRy56SXIX9Mc3keHki58wWQQ9HZHd0h2DLpkQhG8dRh/4csvWZYPFK2IJqM8Bz
 m8+c82pL2+XCe+R5uupAUr9IoaDINjXbtGYi6sUBqmf7BRqtVzAH85q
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

On RK3572 the NVM0, NPU and GPU idle ACK bits are in the
second register bank. Poll the idle status and ACK registers
selected by each domain. The zero offset selects the first bank on
existing SoCs.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index f8c741087fbe..c4d8ff2b515d 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -60,6 +60,7 @@ struct rockchip_domain_info {
 	u32 pwr_offset;
 	u32 mem_offset;
 	u32 req_offset;
+	u32 status_offset;
 	u32 delay_us;
 };
 
@@ -381,15 +382,18 @@ static bool rockchip_pmu_domain_is_idle(struct rockchip_pm_domain *pd)
 	const struct rockchip_domain_info *pd_info = pd->info;
 	unsigned int val;
 
-	regmap_read(pmu->regmap, pmu->info->idle_offset, &val);
+	regmap_read(pmu->regmap,
+		    pmu->info->idle_offset + pd_info->status_offset, &val);
 	return (val & pd_info->idle_mask) == pd_info->idle_mask;
 }
 
-static unsigned int rockchip_pmu_read_ack(struct rockchip_pmu *pmu)
+static unsigned int rockchip_pmu_read_ack(struct rockchip_pm_domain *pd)
 {
+	struct rockchip_pmu *pmu = pd->pmu;
 	unsigned int val;
 
-	regmap_read(pmu->regmap, pmu->info->ack_offset, &val);
+	regmap_read(pmu->regmap,
+		    pmu->info->ack_offset + pd->info->status_offset, &val);
 	return val;
 }
 
@@ -437,9 +441,8 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 
 	wmb();
 
-	/* Wait util idle_ack = 1 */
 	target_ack = idle ? pd_info->ack_mask : 0;
-	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pmu, val,
+	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pd, val,
 					(val & pd_info->ack_mask) == target_ack,
 					0, 10000);
 	if (ret) {

-- 
2.34.1



