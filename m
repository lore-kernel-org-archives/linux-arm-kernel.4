Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED1A606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQWs0qnS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcS5DM00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=; b=oQWs0qnShB8O4VlG7PYGEbDz5T
	lVGu/pYcUrbjkDUFB2L1aAe5EkjAr0zhRcFJyFjpCVxzq1Lx0bHQTF6xdutBquxzUdG/GVBxF3Bxi
	wvvMPTfYjZQZphpyqD18LRbHeOuWuUnDMqhJM1BNa+x3WZ/LLkMUB362HJ4f0iDQRYwFZgvF15evI
	l76X7pTmKREaOhGfxQUGYH1QidfG+/KwJdSEs1V12o2WePQnhyJrZaUWtIMqIASRDeLkHcmj8UsIr
	QE0PG5le85oLLU+ujSovVm4NYtbsrOoKt7b39JvcO/n7ahpWTI5X7LJNEL09KDHbbIz8oSr22qNd/
	Okjy/bNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrH-00000005t5n-1Xgu;
	Sun, 20 Dec 2026 09:05:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr9-00000005t19-1Qcv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D22A42F3E;
	Sun, 20 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757527;
	b=ARU4Byx42brn45O+6l0stjOMCgEN8D+wGm/8y5WXzWzsJ4Bq15xy4Z2c+N43NasttmBJ
	 X0xrkOzlMyxnb+BQc044dqtPoL8wbmZD4eYLIURQeSgEvqYRIHR5TblbKBITTECnTw+rY
	 fIb4kSZBpkupn4ABpu/T18U0j6cs+a1MuqTR8RKNqA1a9SLFwKRZasbgZg7/SCyD3eIk4
	 1drOUfiiyJiJdBR20BwlBndRFgd12yE3mOPfUEPtiQCiy2dNgUcbO5jn73NCgmhCX7Po8
	 mwzS8KLvS3oFVuUdziTF/Runr+95FSOcjmAoGTuaIwH6m81/P5+s4AfRliT+bcZzgCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757527;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=;
	b=vtkvj7ksoSoX4NisMyzcka6LHVY0V2tpkd0bXdXk5ugoYtbRou1D14YqUIdQzhvffZlm
	 RYsSbRfaRrGARv1IoIOwaMJViFdFARU5AI9yJaFQGj85T4nsnUUHRArrQv0zOQpwY4jUK
	 h1o4sS1GIH6GDeF3oaZgi9gwxxr/TR+QKigEmwCHlvo+8bspj2vc1KJW380Bt9PeYwcC/
	 4Iw6P4xiTztI317XH5ngj7Ar3d9FqJG7tIBM7yX0t4FZKeUbkPiJHmLB0Nl3aCVj0UPQy
	 GYYtZ9y1ETtgHfK6fBiShDHQa2p9j5T+CisuplcnO9QA0PGzdY10Klewy/r8q6LvuvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77BC01F00AE7;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757527;
	bh=rhBNhuncx23WyBkxkoUqfz294A5YK2tOWj4e8xfXgv4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WcS5DM009kbWsAQk7DOywfQxdUhDZdZimbR9cxaCqHrjGXcCvz2NhRH4IPF9zpNzH
	 IaTCXcIcYLdlUgeu5wdPLMgVfDLyERlgvDbNFC7Yg6hfP0IXgPue7WXn8TgYDkRMaI
	 1yY+Fz5KhXDTeZ9F0nlJUdnJRcB2jP72x1hbRLoA8Ou/nLHKn4eHnWnCU2X1GjtZ/0
	 caoGhjFoJ5gWA0PD2hFoDtEwaNv5xsPuKWKSfJ/ia5JjMLasOLG0Don8XunT9p1MCV
	 zZ7cdoW87pZsr6Y1rOj+5u6AmIqjIVU2Y3eTpZccSbtkofSgVqS6XWVQKYaBCFZ0L+
	 altHDu93q9rnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02CFB55BE5;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] mfd: exynos-lpass: add Exynos7420 LPASS support
Date: Sun, 20 Dec 2026 09:05:24 +0000
Message-Id: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2iYwFor8imHRx1Rr5GEHDIbw7
 1ZheXJvzlmBKQZiaLIVIr0Dh6FPUJwysHfd30gElxgwx6pAzEXnnaDl0w8snqNmPkDJtKEnlOW
 l0hZLSIYxkg/L335td+bZPMhOP+XxiPSaU3bab2A0k7BD14WpyXKLxipSytdapn7pKqfPSueyT
 uRJOSdNakK7bV8OSUxyywAAAA==
X-Change-ID: 20261220-mfd-exynos-lpass-exynos7420-2fe24596ac25
To: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
 krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org
Cc: mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757525; l=1176;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=vCjxfOKf3PSN78ITcRZp7N/7KLnOucK6NhDOEV4d41A=;
 b=zntUqfeerSOFJgkZLUHigYi4F8nAGDiFslTWQa5L9V+8xBykD8eNRW6urCD4nOIucjZSj7bql
 +ChN6mUZPuODAlMBcIjEfKi4ZruVVPfmj84RSTErMq45RACtH8WR0vp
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

Use separate LPASS clock sets, interrupt masks and reset order on
Exynos5433 and Exynos7420. The latter uses the DMAC and SRAMC bus
clocks. Its board description needs the new Exynos7 AUD SRAM gate
from the clock series. This is a runtime dependency only.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
      mfd: exynos-lpass: Add Exynos7420 support

 .../bindings/mfd/samsung,exynos5433-lpass.yaml     |  58 +++++++--
 drivers/mfd/exynos-lpass.c                         | 132 +++++++++++++++------
 2 files changed, 145 insertions(+), 45 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-mfd-exynos-lpass-exynos7420-2fe24596ac25

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



