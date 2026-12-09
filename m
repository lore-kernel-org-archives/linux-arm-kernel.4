Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C3D606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvc7Ddzy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4/cgkiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=; b=cvc7DdzyVlazKr944b3QLMD8fO
	f2HddWx6vtV+BPmnGsyOCppM4w0dfKOK3uKW+f/XMDuGXOXIvUKDj8w6uScgH6eMhWdEa0EEMU7dc
	R8Zi6ukFM5LjyvOOmAgLyeOMSlAyUwEASMNzCrwv/Hr/7Ko5RSxombQ2ULTLPBZZ7WeJ3je3G2L5z
	Qu8wumsBSCz4mgbKTHuKI8/Ny4VxjZu50ouC9A0X789acQbzBDC7VnkVDuSMnUuvKRVhW4MfN8yYf
	e/I7CQPNEPqUu1KkODXNBff88oc4MNxDpD+q1KfrzBaEZAkwyixySwyI0Wjhp5xG5DdYf4wODraV3
	+H2FoZbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCz-0000000Axyk-3Y6t;
	Wed, 09 Dec 2026 06:31:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBCu-0000000Axx0-2Jex;
	Wed, 09 Dec 2026 06:31:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A090441C8;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797875;
	b=NwLh+rtnjmX8Bs6xWSbfavN7HvNP2R4oavVang6iTFvdst+Psib3V1vxHmGv9e7eRQa/
	 HDO0SVVlxFMu7zWkveL0vzl+9zjL1+2uC+Lj8n1r1kdQz9/fOgoR5E1/m7Ex3n7Zq5Veq
	 QtOKoGLWJWiJ+XiVl8L7umv1yLuvsbFn40XPs5XNEiImZ+B1FTwzXApXc0DCmSGCS9XWU
	 +9kAE98CST/K1fEAy6xoPgGIEJT9rqO+5N3ygALNd6iOn1x5z7kndRTwbzReqb+iUqF+w
	 8QmoHjK381qmaDLsOQI+ThpAsC3kFhIYk+EEklB1PleBRb+Xmodsus+R3fJKDRtgSmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=;
	b=jYdkpSouD/+YtPfkYUXWOAAWBeBriZdrbiCoJ3bd+Diqm6wIz8Lma8fPY6Bv8aacrIDf
	 FPfyJDrdrZSQAECWlqNKMcU8de5zXRx5RT7nU9I8sZnqWnJurW0Rcw3RoSzo+LNHVg84L
	 ibRVsL1UoZmlngG3mbph9HhQjr1cpTjhHoCDabu40bDWc+Q3UjDQ91etpuw+9N1wX1dqv
	 g38MDJqute3GFj5NrzvbtZ1vfVvMTNLBNDSeZlEdke39ZxStwjaOz9XUsuED5Sefz2zIG
	 VI4I6U8b4T4XKGoUEsXDWnWiSruaeq/cQl7Q91Fi8xyLNBfX1taIW7hAMRWAOJOdlNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6712B1F00936;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797875;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i4/cgkiIS/cyYi9bDElC91cF75Mdy1dZxjpJrf8TQ/oKlhBPt2N1282zZ1D/MyUKx
	 eIMChnMdPK+cxy89G7eft80tEpgvbNpptTFN2ISOuV87zxUMxMhta+ANjosOyuBVpo
	 7PBZuI0xaz/EdUUO+ZAYSKzGhO40f+J/Sn13MhrjxqgVSDQeV//JEQliQpZE41NoqD
	 3Dhf6veCgpYL68TPLnKstJYBZt9gj0FmmOCrs59w5rRAJOqISZ1UVfJQAcMouLvb0Q
	 paq2hG6+Hq8wKbpaQ2LGJI9qsftXA68UbeoZ261HGpNU5d0rDkZ0zn2C6fRaCTDVhD
	 aYVmzqQt/HEFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB59B51762;
	Wed,  9 Dec 2026 06:31:14 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v3 0/3] thermal: Support Amlogic C3 thermal
Date: Wed, 09 Dec 2026 06:30:51 +0000
Message-Id: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJv1GGsC/23MSw7CIBSF4a0YxmLg9iWO3IdxAPTS3qQtBhqia
 bp3aUc2cXhO8v0LixgII7udFhYwUSQ/5VGcT8z2euqQU5s3AwGVaOSV24LPPYZRD9y61gkNxrg
 KWAavgI7ee+zxzLunOPvw2dtJbu/fTJJc8LopndJKyVqJux4H35G9WD+yLZTgBwMcMGRsAAppS
 oONwiNe1/UL89uOa+MAAAA=
X-Change-ID: 20250718-c3-thermal-cfdf0a2bbf52
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1139;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=Dku+9VYVH67tM85VhXvQ7xLJLHSsy2S3N8B4cQRgn2I=;
 b=X4ND1X7WbjDToOP0XNi/6M+3gUzFTdgsYg/gMp7nfsfThXybJg5AxOadYZxVm4Iz1PM4uFBJD
 1zmDYiF39c3AGuPUed84uwGNY8+vEJxjxBucCoodIOej1cbu4eBto7q
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Amlogic C3 thermal compatible string, private_data
of driver and device node.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v3:
- No code change, only rebase code and add reviewed-by tags.
- Link to v2: https://lore.kernel.org/r/20250722-c3-thermal-v2-0-b2231b4be79e@amlogic.com

Changes in v2:
- Modify the binding file according to Rob's suggestion.
- Link to v1: https://lore.kernel.org/r/20250718-c3-thermal-v1-0-674f9a991690@amlogic.com

---
Xianwei Zhao (3):
      dt-bindings: thermal: amlogic: Add compatible string for C3
      thermal: amlogic: Support C3 thermal controller driver
      arm64: dts: amlogic: c3: Add tempsensor controller node

 .../devicetree/bindings/thermal/amlogic,thermal.yaml          |  1 +
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi                   | 11 +++++++++++
 drivers/thermal/amlogic_thermal.c                             | 10 ++++++++++
 3 files changed, 22 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20250718-c3-thermal-cfdf0a2bbf52

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>



