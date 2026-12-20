Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD61606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ttqlqmrk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHAjRCQM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=; b=TtqlqmrkXtlw9fGJxQgh7igCYs
	p7eUEq2zRJdKBssWd7Mr/cePzlDuQHbzNY66Aplt6p3jXEd75hYsEJrmuftOLpog/BT9P2BP7v7bp
	xta98MxFsMVsXhZErDR/lHnAlCi3KoTtssYZwpWP842BgWOZ0Y/jTXS/IaHgvdpu3BdhnyzycorC6
	Kei9f0L4zAgCD7COiT3Izx/HL+yT+vPiJ3/kPQpeOHvZLGQPZZQwgzgXYlcxx63ays4/n0SHej7In
	JPxfYL3GIsi2qIFfXG392StnypeOH3i3pL6I6Z8kkPgsUrdj/2QTyYFXlu2On03LnluXMc+vxF1XN
	IDUBn7bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIZ-00000006Nsy-0oPU;
	Sun, 20 Dec 2026 14:54:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIX-00000006NsW-29ir
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:54:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF9D54136C;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778444;
	b=nuu2piPgK8L+O0FYLaGKtEeoJdOJ9icDeGEwJO7aHk3zdc2xP80DHNKvEIUqnAvzD+g8
	 AR5RujJn7VRn0Ws+q2sB2GaIPHo5AqYN2MDK4Q46W/sjP2SrtpuBNmfF/CvDtEs3wXE3S
	 WDMqv/rkFplr3cVflsXUxGeUlaRo7basiYnpSE2lrCEa4VsEswhQjHXI+4I+nyrcPTyZR
	 GGjgGc3Hj5SVDc+t3nxLtIQ+WqBTgMKxlF3o4UCySgxF+SqeZWH7f73z4/iBgokvEafQT
	 IxKUF+JMrCmbG3EZiiV4h9+19F3XN2NpmtZTs4AXj9HZxB3663UfPx+KzdrJFHP4Xyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778444;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=;
	b=brDEhNwjgcMfuYNUVtGsBmaS7h5MiRg4nCDZu/evpshbKxqbhyhRe5ruRw+F3nWs35vs
	 8xGnBaGk/H0Suv1GUSeJ3gYU0Lt+bu+yqLreFcUrMp3NoBUf1rajknZfPzmcT5wvRMSyC
	 ECg3oHMFX7FWBM+sJlUjHACT2NWXMCfusu6zdW3oap5xnPdiolh81Sy+1MJs4sO2/J+U2
	 ZzNWMnn34BWPR5WXNg8/P8y/e7EloIZze7ZOfxGy9XZrWaRMGgRfWwgk6jIIQC0MInFeB
	 nXucDWqFruxweJYBsQfWLedPKsDM9rCY4lNLD1Z9hbCqNPpXM4nDUA089KDvQZmR0UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C08F1F000D9;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778444;
	bh=icW6QkP5G9aOH0cRZG4P540JmXr0BAzafZ4oJJgY8zw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MHAjRCQMBaJne/YKu5Y4HQhftZnED7ypvSU4UDeABNN1zGiZxvuHfYi1nzUITTBgd
	 726GvJhyhJg+yBlmHvQ0Fez5mXqjVEIjNAsIqOI4pq/AtCYxDKN+gXSFkEvlFvDnAD
	 epjHrYSasDG4fFWzlYeqoBxzvbYhccxdwkNklebOmnvhsCuBXf3zI7fHCusjBGW8OD
	 CmlAdkKkdCHR6q1Rr8IjnYalJoqCASclueERZNEARyK23sUz1/nev9hpkXWCi8uoWx
	 Bgf3OCUqN68x6w9asnyiHnKxg7R99UA0KnPHReFBv+yOF+Acd4LVquaB1KF7Q5/E4L
	 9zkm2QlcCWvcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F34B55CF6;
	Sun, 20 Dec 2026 14:54:03 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] clk: samsung: exynos7: Keep peripheral buses
 accessible and expose MCT and AUD
Date: Sun, 20 Dec 2026 14:54:01 +0000
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PQY7CMAxFr1JljVEaSlNYcY8RC9txIUBbJkkrE
 OrdCWUOMMsnfb///VJRgpeo9sVLBZl89EOfwawKxWfsTwLeZVZGm7o0RgPfriCPZz9EC/d8y9B
 xAhwdOKqRmHe0JVH5/h6k9Y/F/XP8chzpIpw+wr9EkN8xl6ZvTBFGAR66zqd9odkQW7G2bbDK7
 VtXO9xY1FWTqRXrXEViKvWxn31MQ3guj0zlIvvH5qkEDbgh07rG1Vzy4dShv63zBHWc5/kN/47
 tIyABAAA=
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=1431;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=SWx1xJWzVUmds2IsAXaB2hb/wWT9HYUELmtsLwmAedw=;
 b=9AI6S3+iw+QjjcbMzYLFyaMWjZEHxjxAjpkW3nPW70nUR0Qbt7ExVyMaPHIjrOkJnFn8ZBMUP
 JZv2yimmVXnCtpkxk6LxjZz/sBaVT8YZODw8zf/FwYOFkB63LC/wSn9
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first patch fixes the PERIC bus clocks independently. The next
two patches add the MCT and audio clocks. ACLK_SRAMC and ACLK_ADMA
supply the SRAM and DMA clocks used by Exynos7420 LPASS [1].

[1] https://lore.kernel.org/r/20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com

Changes in v2
- Register PCLK_MCT only after the binding defines its ID.
- Keep the PERIS bus clock enabled and save its gate on suspend.
- Size PERIS and AUD clock tables locally, preserving existing macros.
- Link to v1: https://lore.kernel.org/r/20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Keep PERIS accessible and expose MCT and AUD clocks

 drivers/clk/samsung/clk-exynos7.c       | 29 ++++++++++++++++++++++-------
 include/dt-bindings/clock/exynos7-clk.h |  6 ++++++
 2 files changed, 28 insertions(+), 7 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



