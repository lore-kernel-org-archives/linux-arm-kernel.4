Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DEF606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E4uVI7a7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeI5bh+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=; b=E4uVI7a778xaqTXyEQEJixqHdo
	0LIArPl1cKznf78f/L8nqXttpPdDlJjCchfbK5rnPUu/p+kYb3lBViPHdEu/XRY6+jVOP0Nj4pFQl
	Nz5mBYPFvDuFmZi46MaK3X3bk+2dmDcbJPfNlRArDFJJHy9QubUyk3VPYZK2ODCNLWDlz6G1TdVZm
	RiBN/zzBtdRSE/I06Uxlx42PMoolAT3brIHW9RNdVWl7JvujyeXvgjkkF+It8Eu1YJytfDIK11vsJ
	dwM2u+g97U8ohHbnNBtrUXkePoUc2OVkwmD+9GsB6P1g1enI/Q/tpS9P8CfXiuqyr5a1/svxH15Tj
	lKpWi07Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtm-00000001j4Q-0i81;
	Fri, 18 Dec 2026 09:05:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtf-00000001iyM-3ECo;
	Fri, 18 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 356E062359;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584702;
	b=Kk9uMD23/jb/ijMmoMss8FXLl/4sAJ1BjRy1IFmu9ew+adu7EX5HRHeUnJ/1Uf94Un6N
	 O72LkJpzeBhRp+RGqzrSeilDUVgo7v3zbtSsNZTVaPQ5tbSOenGnNupOg0qz+VVK9Qx3v
	 bPjR22UjmkwbRSRnlQxjcNAMsSLWdwGeSNa872lsGFhQD+nUo+MRCrgdrC3lbtKgpqOQh
	 7ONp4saGz7pz23qmAwhFU6lOxfgHPO+xCx+lBxtnI0sVCDYG6xSFTJ1hTCq9HXS2+YcXt
	 P4br7FFKQ+CH4G762BEkGJS/KSRRToXIl8oCYbeSQH2k8ZU4pn80TXXinkjLpMwPGEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=;
	b=ockb5Cl5A3tEbfTk7hI2XVOh2qJOf/kqy0nmNJskBOLUXGOJIARESWHWjLmSsUt9JX2C
	 xKdaRqK7/M1PvVZER5sJJLAfR4IgXBBTwkUuRI9rVASIgDhd1FvSBcfbc9vt3B9yuUQjG
	 m7jHcchtv9m2VHNSHyPkxrIFmyz7LDldJ+zBdUy8sjijJSWQ+Q/MDpeYFHwSGEVzuPS23
	 9jCEzngKzg6dqX1KwCkGzv/A9NVINhriVGbuyPHX09wSowFGBqOH9ug53d9M9uUNMuhvM
	 a25RSTCUEDLxxBEhk8fAe76Hm1fKTz6SlMDx1CjRHV+9vsnFzmIQyNOTY5OrvsYKTfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 140611F000DB;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584702;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TeI5bh+l1KwpmdF+B6zwdfPAyXbbtYPNzBntOBoUH8lgeKXaXZ4PaHEIXIyRHV3xt
	 VU05KLs0F+ytQ5GJcFj+R/+zjo/Ilhi6tYL//Fw58xW+Cq3kjVhah6LEI+PIr6fsgR
	 M9zsFbzGkR1yuvoJa+z9aRofeSoAF8ROeQ7JLP4tr5vbYF6VGzBKabDeBOPzEfiD4N
	 A10cVYwxa/LvuU5SehooZw9stvdj+TxAxY6jEY/hLIm6d4R0HGdWy+do3ob3AY+7xo
	 O5ap0gfoL32IgRuNxrHandZPbkmKMKO5rVphSC8HhsL5UW1bMb+X1FBCNuxYkb5H62
	 Gjzn//HVOdycQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F59C528AD;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:31 +0000
Subject: [PATCH v7 2/7] pmdomain: rockchip: Use an unsigned clock-ungate
 mask
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-2-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1257;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=K4QpDSPO6on7aSBp3qitkGMj+ifUjZ9kufsOiLhDfHk=;
 b=xGrwvGh84Zttn3RJIYe3TrTvGqU2xu4lB6dh0O2tAQfRa9wlQqHX5qpcZXFviNsLAEX8cOOXV
 cJneZuFyx52ApZ50x/D5bJkNj7p4CLjRngbzZokg8rGBrVS/GGkAlB5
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

The PHP domain on RK3576 uses bit 15 of the clock-ungate register.
Its high-word write enable occupies bit 31. Store the mask as u32 so
the left shift that constructs the register value is unsigned.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 44ad85baba05..730c15cd77d3 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -54,9 +54,9 @@ struct rockchip_domain_info {
 	bool need_regulator;
 	int pwr_w_mask;
 	int req_w_mask;
-	int clk_ungate_mask;
 	int mem_status_mask;
 	int repair_status_mask;
+	u32 clk_ungate_mask;
 	u32 pwr_offset;
 	u32 mem_offset;
 	u32 req_offset;
@@ -397,8 +397,8 @@ static int rockchip_pmu_ungate_clk(struct rockchip_pm_domain *pd, bool ungate)
 {
 	const struct rockchip_domain_info *pd_info = pd->info;
 	struct rockchip_pmu *pmu = pd->pmu;
+	u32 clk_ungate_w_mask = pd_info->clk_ungate_mask << 16;
 	unsigned int val;
-	int clk_ungate_w_mask = pd_info->clk_ungate_mask << 16;
 
 	if (!pd_info->clk_ungate_mask)
 		return 0;

-- 
2.53.0



