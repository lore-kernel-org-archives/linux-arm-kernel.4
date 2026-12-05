Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4149D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 07:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5EFyviUk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0wn2weK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=; b=5EFyviUkdMVgQD3gCuOzP9QrOu
	w3S8wDIMC9bJaTZDB3oBTqJf9/45UMRTRSeu3a9D8opwW+cD/4FkwoH/HgWfj4r6NGz2e8c4b3LJV
	42g+v3O/mIX13xxBYZ8OPX0fUa8QsZZdY1eNLLWp6ZqkKLnj1AvpWp4xVLqUa9gUSfl1DByf6xuhB
	EB3DJ/PY6hOL3VlRIVYgN2RUXhmlhoOqQFTNk0B1EWCdGnZ8zDpg228r0FBTWgH1DIKIkXDk3queP
	hmTbmBOBpOBdSjnY17lx9Elf/5H+KYLhOLxVbfaJ8HiAaoCdAWIwuVQjHp1BxpASKD7pozJdPB0gc
	7mgrOpVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZkIG-0000000279U-1SOQ;
	Sat, 05 Dec 2026 07:34:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZkIE-00000002794-31w4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 07:34:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20F6D40350;
	Sat,  5 Dec 2026 07:34:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796456090;
	b=oeh+d6Gua7POwUOzdUhFD6hnxEqyJZBeoGZBS9idFX4Us9HNG/Xv+Ds49un2jVEQcl+X
	 9V2J0ZkO11pzOW9vbUmohJ3z/pfUm3DsYbS9lb7HW4TTZfiix8oXCuZTH5FD6uoJ0RocH
	 m4APlkzsowjep62cmiOr5Jafpg71F4Z1Lq2iC1eB8fNqvlpidlLU1kJnS/d+Dz3l0ZOK0
	 FlDD9WWvTlqJHRC5G2VTVikf/JVh1aX656aPeKsR9+MFRmTvwLF0wga8x5qK21ww+YFTj
	 8yHLsz0pbVT6s5Fgj6oPH2ad6VY1NJq5Y6ramREx+TgY+VDHRUgPM4sXw+NleD8be2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796456090;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=T2pMyJ70W7R3wvijtl09xC32MMXikxbDHzond0BS8Iw6NUqRtv3vK2Tij7mhFPiVsMgO
	 tvg6ibnRCCcpCAaGSMsLAol1kG4qTmoVC0RNJ4m7TMPbgrCrzpFTARZ09AhnD7FxyxVAG
	 Ed1lGg4cMvw6gKPJLjO9hyUnpb023BO5ZbYQDLV/TO0lKQS7W6Ghk2YtVoL/g8L6u+D29
	 oBGJBWGRijyNkxINMchsP/9eypWpkCfxIMFget1wgswdwj9r0D4UrDvbej4DSzexvYnsL
	 8wGf7eWpOOmOZ+ty/4pyNdWzYs5vIREPf8EdY7IFhU3mPHGaArRIpDZCcJFFKreR91g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39BDD1F00A14;
	Sat,  5 Dec 2026 07:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456090;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z0wn2weK81nHNBspvy9pljFRPMeQYN4QTRfNcQkBxSb1D04aX2dIbRcShqRkjajQq
	 zLoPuxSpaXN7mG+i4QoJI3QcJUuG6r031pk9Tkmyz+UF7LhpCFHpORoGG746xJrWt3
	 hQk2zgzf8iNh4MazAdVG85stT0hvedCQs0oo0UUyccz4OQ5S7P+ChkSJ4WfO8SCe4Y
	 oMo26p/8xdlLD4cW9ZZWXaZBZ5qT6KHTaF3ZKHCPFSjuhGaIzgPl/XwAQAokQR31TP
	 yeBQDIm3ALgzSKyeegPzTkmWLB98OTp2MiOq2g7lIx+y8t9tCTsRoffWwlDPo2sdpH
	 g+KNPAPJaIwnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDFE65020A;
	Sat,  5 Dec 2026 07:34:48 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 10:34:49 +0300
Subject: [PATCH v8 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-cs7542-rtc-v8-3-b3ee34c6cac8@gmail.com>
References: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
In-Reply-To: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796456087; l=866;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=I7qIYAh4s+zkg3kLOSP9Nag13EmnEMz0ZLmVGnNes8s=;
 b=6vqevMf9vP6rpplNP1X+JmpMSLbdjt2mVur/1eVonYWj7nFfSfLVyoC5xe7uxL+z1gm9KpiY2
 U9HC4pTPs13C2OO68JTOKFJtS7F26ch3c7He0ImDaL90eAaNTDAgka4
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Route changes to the CS7542 calendar clock driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2..e7f97fb962 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RTC
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
+F:	drivers/rtc/rtc-cs75xx.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0



