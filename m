Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC1F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 12:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3jOHtIiO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEBbzumi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iBBqfo+d2+cFn8zVtVbNnGx1ZajuTlfBHFQX3dJVgqY=; b=3jOHtIiOsgE8f1AQzfWeWLUV6y
	aHSptITU4GEbuLu4TRqHTMXlgniR733UVbW2uwiZqi0Jqc4YY8CQxTwJjLh0tWmZaLRO0hUfuW633
	yntIZg+NrVhZQ2gIdoVj/yV/tzOE4AVU51umaqmYJqVOYkrS0WncCSR1Iv/NOCc+ne/G47J5JP+/t
	Gn1CLfJVXATaHau59kRBn0qyBWDo/fdzaqnoehzvGBh3fMtbCSKS5kb9xN3Ta9plMgjQ6l3KGpZiX
	ec/A3Jpkc5BzyKIV+zl3XSwHME4IcowqU2jXOcOHQZep2sb3XxfNiQP8vYlJoMoU6kQ+CdoUwiul0
	9l1cjkzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdb7-00000001vdM-1ysj;
	Sun, 29 Nov 2026 12:01:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdb3-00000001vbj-0KrA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 12:01:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3CFC40581;
	Sun, 29 Nov 2026 12:01:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795953692;
	b=uN5558oXcDrwaVWtswBYsApecNH7GMvBcYnX1jaOAjqTh2Ri+VwEO/rO40am4zsqLddY
	 oWXSkyAYGspQnvzRaMgSqCgvMlY+LO1SDJ9PSRUarJppPnD27Is+iPEa+nIvsJwY9W5D7
	 3n6CaxY2fHRGDab8SCD2dsWEjxy4eTeNOs0zWD42ujotvCW4sxtCaN3iRHLlFGvbENijU
	 m9urvq0lpZwWInCC+kqkLLZzrZQBm0nEQDkunW9cAB8OTpjI7F2dqMAOJEJBavJ0v9aL4
	 ktAoMuYI0r44PX057w8nsiXaQDNkUj2VDq0RYEQpcBB3FI6zRjZftlrkJvltgzQVg+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953692;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iBBqfo+d2+cFn8zVtVbNnGx1ZajuTlfBHFQX3dJVgqY=;
	b=hmTioAMPE8jiQDRbf7YUP/J2Ab9eAttagBMcIbvquOOPoEEy0fjgdF5UtGbUbNiRKset
	 ZIvSP+gEzRq1bZmNNV9btxFZ3hrYcmN/YdrjUO9rhefAmDoKBKr5F1EkDut/gO5tJWTbI
	 HtXcBiHMh7VxSeYG58xTfgeZpPUw4nYm4KdYwHSiCc5OfrcsNHw+cUbtRCBTDP6idR8gl
	 k1Jpc574WCuHYKsxHjtgK9oeZObmyrYmD+L24jAAvCaV0IFwUxCzh3RJVUzhjUib1aQZP
	 Bx+tNQkB/y7FQXJ9g3XqK+q23ZcFdTw8wZE9sAwpJz9m/hYmVzLmZ3qjp5NvdNQnxpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 382CA1F00926;
	Sun, 29 Nov 2026 12:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795953692;
	bh=iBBqfo+d2+cFn8zVtVbNnGx1ZajuTlfBHFQX3dJVgqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QEBbzumiuHKBVefEcPu2FgbYSck61+hdgoJ+sfWbG5cEGNedc6+zRFoW9Rs7s8Lq1
	 gSZjMPhjOSfPzoGN61/Vi4PT5i9wLhWEalr7zIo9BhWi1r3fZ4/Ekh7bWk3bwPv5oO
	 dLHSswSaXfbq9K70RuKf5JghhxtTghHdBAY+TJqb1HDQWtRkpZ77M9WoeuTkT8dgdY
	 r1x1YI8RCGCnPnK2+jKccFU8f7rpfYtxZ8D9fCrTT3pgydg131d0QJdu3gR3MR0laZ
	 2AXh6jAQ875E4KazDOxSB3YrKd9SOD0YiI/j+gDGxXH++doUKSKeIeQlh4O56FGHJK
	 rXxcjcnzaAUzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8A274E470;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 15:00:55 +0300
Subject: [PATCH v6 6/6] MAINTAINERS: Add CS7542 global control support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-cs7542-syscon-v6-6-553dc4c01460@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
In-Reply-To: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795953678; l=1145;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=451qyYBYGcKQBnv4zkYbgyAEFoN+lZtfxN3rOpF09y8=;
 b=7iH1KZ9H7JE7A8tODAMzREwCC+86I5uQd1EKh08QUZiNXRNPomhu2zOIwrbTFPRDlLfxwl9IM
 C6lJY8CKkngB862CsPiU/iO/+/KD8ptj0T8J4ymvS3BQIVzX5RcS+eH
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add contacts and paths for the CS7542 clock, reset and pinctrl
drivers and their device tree bindings.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..703e95e83 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,18 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 GLOBAL CONTROL
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
+F:	Documentation/devicetree/bindings/soc/cortina/
+F:	drivers/clk/clk-cs7542.c
+F:	drivers/pinctrl/pinctrl-cs7542.c
+F:	drivers/reset/reset-cs7542.c
+F:	include/dt-bindings/clock/cortina,cs7542-clock.h
+F:	include/dt-bindings/reset/cortina,cs7542-reset.h
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0



