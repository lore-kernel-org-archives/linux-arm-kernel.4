Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2FD606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SiaIQJD2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCSCObBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=; b=SiaIQJD2+IKX8W2xJZ0grcBzKx
	GuK0B+OsmgTstufzjZahFp1N05dB0QHPFztCihUpRDqBCkQEf17fvPzrufbtTcyMqlrGn8mCaBl0x
	/7WfBamkOGLU3sGUcKxk9UIgGui3+G1Xb/1fye+1EXSCV/H5J/b32O5jL2J8XEqGz/RFE0lTAgmhJ
	DIeGr7YiJYhpnNHuBU6th7ZxvpALihexf7itBdSsTmpFJn33lChAxW3/KyoL19Lg6NFBEwm0jX7tX
	ataWhOKbVyaV+coThf8NfzEO8kVDgkcJ4igqZLTY1yuI7gldm+WD8enjLU0w2Ljhn5jbU5xI+N7gg
	9746ePGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasj1-00000008nNS-2wIV;
	Tue, 08 Dec 2026 10:47:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasit-00000008nIB-15C7;
	Tue, 08 Dec 2026 10:47:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00F4545472;
	Tue,  8 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=nzIAuTmMWzLRrcfNRLkOuc5ZDhMDGSwuIaN+TF1ZFKLOQu83a+AKFCZ2+gFSxDVYO934
	 Rr4EXHtJ1fLat9ARlzfP4E4CvT+2ZNaTGUMhiV2CcYFOD3kX0nTusGfIDPgdZpdTdQWk6
	 1Ew2uJYipKz/qytUc3A2UDIphPz0mGfoQ0gg6nPNNle/VrCq+bg8nbU8KgHBIaLUG/ymE
	 d1OArdTAcBXz1zFOpYVJolnRy+PaUyOUJU7buZVF9+lZERcqXOMaMqYpO8427ozSyxg1E
	 HvDTzFBgmko9Qk53jXGWlXZGMsAe2J+1i9ay2Bvk8XZwmUp0MFkE271Lc11FQ9nG7pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=;
	b=Qp+i21ITojgENLCysQofn/xisZUg6nV/wnb/Q24cBnG4jPXq5Y9FvVDdrBekj4BonP+N
	 mg5EXShcZm4O5WyOfvj3eNCOgKgMWJCA/PkBEu4cbc4dhcHisldvfTK3ahftrdSAYxdBp
	 29IwkHYu9GZeMdKvuiLAAV+2h20i/2GScBDA6lp2WNdcyT/t+hv1nAPnjfFlS+hryd2ub
	 +Op8OsxExgaCsE5n2+mdXICJStVTLqqiiMja0ay6+JaEb3QmozDFnOxO2kSRtkcSNI6p8
	 u8z29i2B+8E+BwdZvpKseY78Njp1EnXdowQXECET9FE/c6dS+MEL7xPtrTwX5hlYeVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F2031F00A14;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RCSCObBmipzLglQH8OnGi5LK0ISagYNV6UxBsDUP6DX9BYcyfMnjNlzmGRG2IqrMJ
	 YARH380xNxabpNPP3VfGJ5IVcJNkfWSxmBYOSzfGv3eD2Fr61oLQYZscNbxKUzwmU0
	 An6no9X5ZNsK0cuDDpXuQZQ5787SvdaYJXypbekB9vz2aAlHRIaacBNP4/C76wbXJJ
	 ml4+ez8de/5150Svjj332nt2Wy3uJswqq9vu1SnsqVyNU6CshNDW+P1F5pBgFXkA/K
	 SvW0LpDfpjUejLjLM/oOun8HPXUioQ+XYSUAZBXwjbU4S3ySsWTmHWd/6TjOy9/Iqg
	 YKK1AOkCKM+xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB484512B8;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:47:00 +0800
Subject: [PATCH v6 4/7] pmdomain: rockchip: Allow a per-domain clock-ungate
 bank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-4-600a5260268d@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1165;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=n5P0VwKzKbZfQmawsrgd+ov0C14QvTGZPJAOBxz8qHo=;
 b=+lQuuZK92D4IvwXRrKMrUPm6LJxIqnEvjfuEeUeTPMHEE7wo4RhRtA1cgtxzMAZF90msxWhSx
 AyQDt4DpFt0AEJZcLnjAcje8YjIdquIt7KiB7d7AUfc7+1MJ7Ph0985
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

RK3572 ungates the NVM0, NPU and GPU clocks through the register at
0x154. Other domains use the register at 0x150. Add the domain offset
when writing the high-word mask so each transition ungates its clocks.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index c4d8ff2b515d..7001b19c5414 100644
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
2.34.1



