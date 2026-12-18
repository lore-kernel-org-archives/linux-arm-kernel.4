Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6457F606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VxaqAMot;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9m/gd3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=; b=VxaqAMotEmVAqS6rBbDF4onjv0
	5G/1oNlKYIssU5N6e671WDBsAY2LQiChWVnaUyW2Wy8sC8uHsbhBlAcxDES3R5pIeh59+qOiWF5iM
	xvK1WDoSo5AmgiUvC8JI07uqpvX+ZGl9TMDXwm1VYjbpHCPpqLy6cJ59wTexwS8e5RR04jUOtZyXp
	IkysvQ5M7uS7ld1cJZawl9hAgX9kKYwrPqrCDjE2mVkwV1LTVz8uoX4tPRPTvnt6Ml9gxCnFeg873
	g4MkKHnlDmrvOUjRsxyf5z4lhbhbiI946HrCjlFA4MMoxZ6FkbuTPcSgVYMOunJE9AHEtdt8U1MTg
	Ew8BHM+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtj-00000001j1S-47e3;
	Fri, 18 Dec 2026 09:05:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtg-00000001iyS-1uUQ;
	Fri, 18 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC0DE457BD;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=igM+hlkGeaRVUWeiG+l+PYJ1845WrqTPLsNIe8icN33MBT0L3VVLW/vdARpsuY+pS9x7
	 JRhsA9YrxnOokJx0I+ywBLFSSXmjtMDA5J6t3vfSg9wH6fOBLGzXIgRhCKkkU/1Hihj39
	 s3/UX33gB/Wt1bVJvnxXzr0rzj3bzIEX0e3AyY1NaRD4ey5Fkdw7cEzMVFR4EzGWpt+WW
	 L4DOXYVZugPVQ5FuCcOFFEqJp0GNZN7uO24HjefmofoeBWwZhfK5XafiKAQMlIh1jOflV
	 FUI34IhR8fYgXZjMqrf1XtF4wKbMXOke3xTrXHvOWA0pCkSK7nxhUYLOWrxfYbbPnqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=;
	b=oJSW/mPhDy8OEhaBg9lptEtEme7prPqO2Oy8vY+zkfi2KENqFCck7j6cSQs+/Iah3A7n
	 XmTJF7h3n8EiJRzNi3pP2yifX9mIcOf6o57cWn/iD8inq/xYW6NU0OvkA0iP7rBrvnOZT
	 MKjt1B3ebEdE9NS0jjQIaGOBMGuGCtNHa/BTJHR4I2UrxHVqwqvGA3NsEUMzLw4Ag1eAD
	 zNLeKUnDo2adfZcd/QGwS6lDSL8K+gc2gHBkYJSVIB4c5JrOFfjM8l9ujt2bdYbEA33ES
	 8RyQM2r6M8AhUN1cRCSr6zdNJkdkDS4mWVghZHuCHPW0hH1Jn2OggU9+RdRMGMis1Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F11091F000D9;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U9m/gd3Vw9fKN0+rvPcPMYMV3vF9ip2JYpwqxgY3UJBYf2HF159hxOvUVBlokrWds
	 4jEiICOnGZ41qzf41/NLkTjndP9A2Mat+Oaag9uqki74HQh04bwkIb/SCTc4lFEZX1
	 NwY2gi55LxDiNI9JjG02FsAmIfp5Bpq3loTaP4ArlkB6UvuuDC4KUKF2CaCy/pJmyd
	 GzYiJL2ckB0+H0rkks7bIym5IC1te4NVvzxS5ZgPHO+Ff07DpDDYtjd1TaFJRVcPhl
	 VHKwjvpO4z74AjnndYxORX2NRrSHwfBFkMdp3zM3iRC0xb/q3G/yUad7UmMY7Mr5gO
	 Heg/xeCPYGd+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3834D528B9;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:34 +0000
Subject: [PATCH v7 5/7] pmdomain: rockchip: Support active-low power-chain
 status
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-5-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1094;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=XEMANCRUaBlNm5G1psf0lCpp7mZLEVJ43uUCXekGlpU=;
 b=JaDq+OHza0u5rwo+6v0eBrSyGL4yzgAO3K24pv2TdDFyBEOPMBqIOiWEjmFrdI8qkjBoFjAcL
 emq8qTDq4yhA9IzL65WoYk4HPXyrLlWDrhf/GMdKN1Eud6FOv19idfm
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

The memory reset sequence waits for the power chain to come up before
cycling domain memory. RK3572 reports completion by clearing the chain
status bit.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 2bab09f782a3..75d639bff153 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -66,6 +66,8 @@ struct rockchip_domain_info {
 };
 
 struct rockchip_pmu_info {
+	bool chain_status_inverted;
+
 	u32 pwr_offset;
 	u32 status_offset;
 	u32 req_offset;
@@ -558,6 +560,9 @@ static bool rockchip_pmu_domain_is_chain_on(struct rockchip_pm_domain *pd)
 	regmap_read(pmu->regmap,
 		    pmu->info->chain_status_offset + pd->info->mem_offset, &val);
 
+	if (pmu->info->chain_status_inverted)
+		return !(val & pd->info->mem_status_mask);
+
 	/* 1'b1: power on, 1'b0: power off */
 	return val & pd->info->mem_status_mask;
 }

-- 
2.53.0



