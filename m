Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A48606A690
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3LiufMhl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2MT653X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=; b=3LiufMhlLYvDuP8UGnTzPm8fWx
	GlWBpcdjrpISvBm9iBtxGepOFtwapsZdxiwRHXh064lMO/BFK+vkZjqbKgjl1rp+ZZ5/AekJjxNTU
	K10Od+1t8KaODdBKH2tFSHTRqKtvQ1wjna8J6L588T2s9TPbeduzPWI89VIYwA4sKpXEQFVzceOJP
	6u09vyAMi1rk3fJf9YRQc0/YslqrxzFBwiKyJLaW8ILEHsaKgR4sM87nntNJI9HLCzdY0EviLl7i8
	3dXSI0eb2MBsa7JnXGWKvnodB2L67efZH4iJ+gWl6jKZgGeKako1tRMR8nCya/4QP+A9soVZpS3Ze
	K8RxNxyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMd-00000006yj4-01CB;
	Mon, 21 Dec 2026 00:34:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMb-00000006yiX-2QXG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:34:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11849440F7;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813292;
	b=q+I5mLzRAjny+Bo6KFchWHCYrNp5UZAexJRVp/y46I+eF1LjqaKqreWkfAqLJ0F3uF0I
	 vhl+UUB0u7OqxSLueblb7Z1LKV2FQlT+2NqXlVoxywBzOGUavRRETLxDP9LYig1fnICbP
	 XeRt7r6lfGLXFPBg6Po6sdeIFe77pF1lSTiGPfn0n/q9iviJVTqyyak77tvGQlEOZOEqz
	 8gS8SzXVWNaKq0QWvk5NJdt+R2m0GnTyxso5jb5fZ0NAqw+KnpebHMvr9T2EGux1l9G7d
	 worui/Ijk3bP9hjkg/NNO3xWIRfa9pnUZjHrOxdc1IDRs8bC0QYxs0yg7SO2VIKSf5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813292;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=;
	b=OBwiDRb2ZhssNVQh4mrF0Sal/FpMtLuWgvRa5ZpK5vxvS3hdSfsHjq4sb/rHtPGRO1gl
	 N4P1+0/Yld+PeW1HxUHtIIjnCTMS2vxXBRNEzrWdxguZLHCCKjIFvTpoZZyGKRUxWib0J
	 Mnoj3eI+4/qN9ge3mZVOOldqABdsy4wev3NSNL4ect8IfAFuFRoP5+w5FQrZI+HrOh9+x
	 YaGroCPBIHikGtzkNuSW0VDy8Xrl+4tlQKD6GcuSvd14xE/JjYFTpcrGCJdrrg6+ifHCC
	 4gwEyg+GcfusalG7q+kcYpJp8C1HLno9d/Wz1B7b3dKSIKcvZxRWAGupmSnOeI+Cumw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5FF7F1F000DA;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813292;
	bh=hIRvcVUAu3LawME9ZTHyscuCRARZPeTGTfnf76FjZn0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F2MT653XPEvrbLtLFYOBOwb9YD2LY7l6kx7UyxIIFeGr2jtfICSttgCfCEHYfqJ9b
	 lylhryoxvmJC2pC/GdyeqnC/WU4oeWAWWxu8+5mn+QMGUmb5m4TTneXL5IIJOCsTzO
	 xh/nmZbzm9ysTfOsSDKHps5EUdBj4wbwujqM2em7D1awD3EvVgfetghMGng3dh0ClP
	 ISleNPoxd5sO0obGVuWASkZXZ1IjekioapsQwf14ZLmJLI6ia2Nyy7HN40aWLtQd6/
	 zCn/fovNIzzjuQVSrvH19R55oSC3HXW6Tp6Q8sWolfx/4LoQDQNOfufQD6zQyT3Chh
	 wwo0OSlke1Gzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B370A55E2E;
	Mon, 21 Dec 2026 00:34:51 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Mon, 21 Dec 2026 00:34:49 +0000
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Pz27CMAwG8Fepcp6n/ClN4cR7TBwcx4VstGVJW
 oFQ351QdtiR4yfZv8++i8QxcBK76i4izyGFcSjBfFSCTjgcGYIvWWipG6W1BDr/AF9vw5gsXMo
 uQU8ZcPLgXYOOaOs2jkXZv0TuwnW1vw6vnCb3zZSf4N9E5N+plObXmHCYGGjs+5B3lSTtyLK1X
 Yt1ad/4xqOxKOu2pI6t97VjXYunfgopj/G2PjKrFXvj5lmBBDROd771DSnaH3sM589ywqrO+m1
 JF8lsFSPLwhn9X1qW5QG6ssXjagEAAA==
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=1764;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=jbAiPToc3hImCfFPrb6mPGbuOvP+19HwHO+EymVm8rc=;
 b=ydUdWvovhphYtMFqyn8EsTBUOQyaiK7IkTSJIhC8RCtz5jOEjUSmLlvA3WR/qsTYpaKfsmS8H
 0ZxYG9fEHI6DlRpQWxC2SGFvgiaIEqN9Ft/6d3U4g0UhUDTlGzgvZzD
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first two patches protect the PERIC and PERIS register buses
independently of the new clock IDs. The last two patches expose the
MCT and audio clocks. ACLK_SRAMC and ACLK_ADMA supply the SRAM and
DMA clocks used by Exynos7420 LPASS [1].

[1] https://lore.kernel.org/r/20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com

Changes in v3
- Split the PERIS fix from the MCT and AUD additions and identify
  both the TOPC gate and the PERIS mux change in the Fixes tags.
- Link to v2: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com

Changes in v2
- Register PCLK_MCT only after the binding defines its ID.
- Keep the PERIS bus clock enabled and save its gate on suspend.
- Size PERIS and AUD clock tables locally, preserving existing macros.
- Link to v1: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com

Sashiko flagged issues in v2. OpenAI Codex (GPT-6) assisted with
review, code, commit messages and local testing. The changes were
built on v7.4-rc7. They have not been tested on hardware.

---
Jiang Tianyou (4):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      clk: samsung: exynos7: Keep the PERIS bus clock enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Expose MCT and AUD clocks

 drivers/clk/samsung/clk-exynos7.c       | 29 ++++++++++++++++++++++-------
 include/dt-bindings/clock/exynos7-clk.h |  6 ++++++
 2 files changed, 28 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



