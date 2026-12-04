Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F5A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRNuJaQS;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FSuorpVq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=; b=wRNuJaQS6JaaQJabI46dsz0Fvh
	bKhTX9DrNBr09vHNRRERUYswLehvrIafBuuW05pzQ83CpQVTZIeeBay4EM18dKdBxG8fGSFwoT8gQ
	zy5EZSzEIPlV2BZZt229Rjh9Coc1hKcf89w23Z+3oaSnrK29iPkFvW6CaeJQZhfB5ACFZOm6BRzM4
	GBzTTwB92lHuFuLlnwK5OyZ8/SsFYyvjkPiRroVgGQO8Wch5OtuT3B7HsgEvyV63xGT5IFe3FV/Yl
	Ul0OFloNGfmaUQyBl7CXbt0LihItjhP9F+Lry4ov/oZQq/nyAkQUpux7xp4tp1F/V2ZREvfw3+JaX
	yNwLNx9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPF7-0000000HHzE-2d4u;
	Fri, 04 Dec 2026 09:06:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPF0-0000000HHyX-0fFH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:06:11 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso660446f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 01:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796375164; x=1796979964; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=;
        b=FSuorpVqTT0V/Vny5f1YP91yBPHRUxj05VK88bGQqjFb/H+dGWlRgWol1o61T7++/S
         avYprlQBhDHxh2kEgnq717GsK4+TZfaMUxFyRiLgI7ORJzpmnOlheW3QbGrKVTuxkKCV
         yngBXsIzkbje2sxan2yRjlaR+ZfsHKj57DdsbUSgap32+gQD96BcHNNP7XLVS+YcbdN0
         ufO5Pc3qZ7Y6vJr+qfbVKqubeyMqxwhwW5B1PmzlxubsoIuZoHJ0wY+LP9ZOs6d03lB3
         zyqds7LipA9hftiNEhLuZ7UvEtm5/eRpssQdqtQCx3b3gpNCDz5uV2Z2jxvS8raAJCJl
         JzNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375164; x=1796979964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=;
        b=uur2rf7wknURMc4NPPu9ka7KPpgBEhTd4eoPpTUeQ/xicf+ReaacEyv436IwFRGxMR
         hwpZyfUiVfJm2xbc91DN7A+zFcPLZyZlWI6ergqAuHp/bCsz5DLgAK21aVGC5vpc7CPw
         9TrO2APwZBs2y+vLtjW7/z3RlhCrs0nKd1lOgNPvn4X4eUBplxfngq/PyZs7WBOuNGOB
         mKQWhSGC8SGyRedh6hCP/sPeACcBg9VkQTVK3+9Orcaq7j2rmLvXJ4EMXik9lm9/4b18
         vZNxNqNJxggH2fdWpSxgsQ+UlICHfQA5XxIz58ZqzlwCnPNUNQ0z3bWfLoduMTwtROPC
         2cmQ==
X-Gm-Message-State: APuU4Z9HCV0ymM3Fv6RAlrWg8O2cngXvpNj0kMCyRuwkmUJDShf3ZIlu
	cpjnATGW+141lTVlob17+0yeanLsOjXr305PsNmkQcSluNpEpQa6IbF1ZKcuQhk24eE=
X-Gm-Gg: AZFdTZept1Z0vP3f0jOqvsCo4opMXygZ5wD0rrwS0vsa0EP9nUhbp1RTtPNNpqY4yNM
	tuK6gkhtYeFVThfK3mwrn7+vpBxu8CTy3HVXmkm8LGwtBEn8flItIUaB6QxZnO9Yj4riIZAu2Ce
	m5r8rMtBxPoFVsoEtcv7QkC5jViUZjPTW8xOkzwsQ/NvtTS7oooKJRQQelL/doNg9KCHkYdvxbs
	xgLeYlxU4g1akmhTmjeMFQuoFfdWnBEVHH7TtmQvqH1kiCkP/XZ88qhowYI32xnFpeEKhmVWYph
	S7NZNh3hxMvkNJqNblY0i5osyFJz+MYjCVmnWSeDeJ0ag4DDjC2/1PzxL8PyTAuM7dcush2MQpH
	M/kZcd7EgXF3Io0ZJb7DJ14RaRbzsmLLQtbN5ghtNhZcyq1zpTpcJEZMqRWvpnyZeLTZrTu825Q
	EOMToixDc/prjz0eEIvj8uj9s/AcBtJdxdP906WD8Kt4s8BRbJ/s6YYw3LbzWaH/uN9ciucx9ru
	e1AqZPN4WUAocLd0CjMIYunqB85jyCIf3Ala3sQY/tIit6JXeSA51PEMos7BrJfFTxe5Nvjlv0b
	2XR6isNc8KLvt4uSBEi3i9Wd6DixAKZzIY9GX3bD4mlU5lyCaIKuNGk=
X-Received: by 2002:a05:6000:609:b0:4a5:33ad:8724 with SMTP id ffacd0b85a97d-4d1dd3af2eamr2756894f8f.0.1796375163980;
        Fri, 04 Dec 2026 01:06:03 -0800 (PST)
Received: from frobdeb.bytesatwork.ch ([213.55.198.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm4093852f8f.20.2026.12.04.01.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:06:03 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 capability
Date: Fri,  4 Dec 2026 10:05:36 +0100
Message-ID: <20261204090536.347095-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010610_153707_7B0907A7 
X-CRM114-Status: GOOD (  10.18  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without assigning the HS200 parent clock (<&scmi_clk 124>) to clk_xin
(<&scmi_clk 125>) via SCMI firmware, the eMMC controller on sdhci0 fails
to initialize the card with timeout error -110.

Set assigned-clock-parents for sdhci0 and enable mmc-hs200-1_8v to match
the existing ti,otap-del-sel-hs200 delay property.

Fixes: 5f016758b0ab ("arm64: dts: ti: k3-am62l: add initial infrastructure")
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
Changes in v2:
- Drop unverified DDR52 mode and TAP delay properties (tested with HS200).
- Clarify that clock reparenting is handled through SCMI firmware.

 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
index 5ee30565b3e3..5c4356a7b44d 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
@@ -286,7 +286,9 @@ sdhci0: mmc@fa10000 {
 		clocks = <&scmi_clk 122>, <&scmi_clk 125>;
 		clock-names = "clk_ahb", "clk_xin";
 		assigned-clocks = <&scmi_clk 125>;
+		assigned-clock-parents = <&scmi_clk 124>;
 		bus-width = <8>;
+		mmc-hs200-1_8v;
 		ti,clkbuf-sel = <0x7>;
 		ti,otap-del-sel-legacy = <0x0>;
 		ti,otap-del-sel-mmc-hs = <0x0>;
-- 
2.47.3


