Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC84E606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sLyEuh1m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtkEC5O0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=; b=sLyEuh1mD6mxwh/9VNeAdBv0Xq
	e2zU7X+n2vqsGmZ6DMajsA9dZweQl8+HkwJ+fj9UHVV8smbkNH7uBOl/66nuSlZqiJNmrOCG/vXCf
	aIps7wI1S1ZXfRy60+mvbdByoaZHYsd74eUaTCemaqGnc9drTZ5/XsAfIhQtMnt02nuyh0l2tskdR
	gmk1bPhFpPC/fHryKozoV2jqQhR78Ve9mhZEEXtf7jA4a6curj9wX0ojgM/UjumYteuq67D8+Tr2Y
	mtsh/nqN7acj3NuVbyQKKhD8rPc1uGhIEy0cNjnjknJSEmdNZTyX8FP9DxDN/VE2XGRyrcjK5bMnP
	DcpKfxUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtk-00000001j2w-2otd;
	Fri, 18 Dec 2026 09:05:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTth-00000001iyO-2amx;
	Fri, 18 Dec 2026 09:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8319745592;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=f4M05W6Fe7AX1ey+YH4zZei0umFxSkq05vM0Aou3yxsGA9EAPXWRY/mWx6WLDYPjVIrt
	 WmGc18nDRFaw/E5r+js/o5XRz0YGSFgkF9rz0MpAUTpL5d75U7+IQg/9JlCR78YsfTtr5
	 gsU+nO8EtuD+3B7WdnXg/tUqDFFCZzBKi3LqIyGvSpHhzFs/EaNj7/Hw4Apz5MAZA5tec
	 zVBVrmeMpMmfVa/qvZCXyr2f6xQQz2BWhjJS4lF/CNcCMZxxbac63XeSTUx0enbKGvw2c
	 1YeU3rRqEasG2IpYAPEg/VIoEEcVj5a253uKhX/mCLPPlCWYd6Ci5q8Fp9VWmU+Zlxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=;
	b=X9x+DnF5VvjnEi4KBxuSENjMa307pMjtE3s6oq82CNs98g6aT6wMwd4MZS+jiaf9BGQb
	 W6m0Tsy2iQ1LemvKiRaqOXtFfXz5St9tr/foJ4OgMu3FHHPFs7K0S1icB7cH9s2J/oovn
	 8PEZPGvPyzVsdXmKIYXypI//CszIE8O46GquYoSW4B/9JxWcT8OBNZK+JLZXk/zx5XmTo
	 4YU8KjzRvjSw5lEXEdLMyxQ6X0ONCXoLPoE+bgDmHblMN+x4rsGGy1sRiDSGhlLqtgCHb
	 i7ffcESQkz+LFxIL6duAHwa/QHVYiZakpbqFAVpHAQIjV7qHze7Oa7b+EuSWpyr8MZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D9F31F008B0;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MtkEC5O0hG07sch9arNyxc7y0VKwhM3TFtgkKckrolrvwEPK9GM81rqJrieajp5B4
	 htrCReb0ZLLpvHmYRyHK8lXROgKCTM89aoV066OOqLsXBnVlXrwVkMGR51MdyxSVzk
	 Z34FnYbsUYVmMJDCmdQ/Vp/J2i/YuBucLDlJBFISo202rv8XL9in9RtmVJgbmtvdaJ
	 XSI2CAzKI4SzGauJ5hsXJOvaxFQLYQ8ZpZkRUHz0iTRhDoarnrdX6yc0iAPJDRu77x
	 PeLZmVa2YvcbUirBO/9hfPjKERerJmT3ZBg7zePHP3bwmuGKHWKngbYz8LWReTmM/x
	 42EVDdkMDpmkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04AF3528B5;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:33 +0000
Subject: [PATCH v7 4/7] pmdomain: rockchip: Allow a per-domain clock-ungate
 bank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-4-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1165;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=um3Hm4o9Bz13RA++/4bQLOlhkpdsXpXyORrBwkCC2oA=;
 b=YQP7w0ZnnDl3+C9nNe6jCVCoHZf5w+pAOammi3GwVzDhsqEkn29irehuZcufSCbHp11xbjEJ2
 92VzQJpxi3iAFhXhuBcH1InwSXY+0skjmyltmrGYz+/go/v1HB0wDgQ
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

RK3572 ungates the NVM0, NPU and GPU clocks through the register at
0x154. Other domains use the register at 0x150. Add the domain offset
when writing the high-word mask so each transition ungates its clocks.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index a5c7f4d6a06a..2bab09f782a3 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -61,6 +61,7 @@ struct rockchip_domain_info {
 	u32 mem_offset;
 	u32 req_offset;
 	u32 status_offset;
+	u32 clk_ungate_offset;
 	u32 delay_us;
 };
 
@@ -412,7 +413,10 @@ static int rockchip_pmu_ungate_clk(struct rockchip_pm_domain *pd, bool ungate)
 
 	val = ungate ? (pd_info->clk_ungate_mask | clk_ungate_w_mask) :
 			clk_ungate_w_mask;
-	regmap_write(pmu->regmap, pmu->info->clk_ungate_offset, val);
+
+	regmap_write(pmu->regmap,
+		     pmu->info->clk_ungate_offset + pd_info->clk_ungate_offset,
+		     val);
 
 	return 0;
 }

-- 
2.53.0



