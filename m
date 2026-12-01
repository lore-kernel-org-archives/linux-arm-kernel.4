Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3801606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQY6EsqK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djhepAq6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=; b=kQY6EsqKSXYBgPRK1uxmmd1cwE
	Fw9UA+GiHLWA5u0Tq6cQIUyMI1CKX+BZohsrYwJMnQQb0K3Pkt7sWF16cyHoB2Q/E+lmb7ghfZiMD
	82wncj01bQS8NhE4mqtEvAEOahDA9w/oVDIudz8bfaViPjkdVdipppWBQdBQIS2FDBN4xYjl3oLlJ
	MiYBi6Wx0EOQxVGypaG1ikx7p6uF9uCCVKYop8Yjg4mAtJJBNGXTudDTDlcvK4xh4fSOQyPCBqrvm
	pK19rIAiMOGJuVCSknJwPK4JyR2T6ECuNJfhMeWA1skPDtc4nDhJYcYNs9WP2Kjhv14IbwNFB5IC8
	+Ap1vh0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHS-000000099g8-24AJ;
	Tue, 01 Dec 2026 19:12:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTHP-000000099dt-4Aud
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:12:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDE8341223;
	Tue,  1 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152363;
	b=Z3z/2pYc+nEdg8LFKrMVlzYtmI5Bm9MGgsVnB3eJG3iG76jQp2IpIMkmD+Pb+oB8IgWL
	 pZayhHlC7KYXLXyJLIEVg+/irlHOE/nIkA3GlZrXQEbDifl0INcbXiTd84WyJIG0fzVyc
	 c/mdtSV/fuwx+uwoogni510Zn53lvyu769hiXHZG9BRGOpOsz5uvUkBa7vHxBTYtQo6KK
	 dFTqe1AE+Dc66482+1MyPQMfd66eyKrJzo1ua7bN3mxuifNh1aYYg0keEI9NSRx+ej6Ps
	 d6nRMTuLK4JtHluoz9hyeMcz5sZm2X6WL4sc1/YHFgHGo90S5QVD8cX6SMAiuRXbDuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152363;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=k5qlmR9+JYiJ2Yrth3+TTC7N9Rd6cjRjlE3nFOpg3gvd83nDdJAnZfg23EHfrqhhG4ZC
	 BXWla4XFPGwohBHUp7WwNZ4bdzMu0f8A7AbEFMe3ef/JNNRfTfFmeKLqqIeACw6+THsge
	 kpv7KHvICpA6yvepU2nlCufHF2CRK2vq5qySH34rE3FDs2mDMVX3HODgXDkcbLYsQRJrN
	 dNlYBOIkK1eZ6b6t2AW0z1zRCPacbuJiibNvw03cKFzZvDBmIoJo6qufyjxB7V4F18Dfn
	 yOmXZEXzKtzpqwzd4vhEPkP6F5y+O7sQO9yUyTsNWtuTOtSERrHH2sQqUaYD2Rp2rEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBA9B1F0093B;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152363;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=djhepAq6rnNnuajIFE8uZbbQHexJVBkpSJaS+lexRYjmYZ7Z6+ZcWhAppxoGi/B6v
	 +QrUJurxUrL6DtkOX66vSYWwsQ5nj2MYrd/tFM/Hc/28I0l6kQjIZETQ2sem2XnbS+
	 zaa8Xwg+eQUbyvltpOneyXJmWi3vSg/2GPvl0EDEJ/JhInLm18nNvHIKR4jfvy7GLC
	 WXlAn3dpEU+yyGBt7IwT5vXpHtpGSM59C7N/sKepX4YiaREsIcMyoIY6Xp9J9m8QTm
	 /NhHuSVcrbffp8JExjtpboHeSOP5UXsEs9NvdDIncyomuzGNwnMNnjj8KLOsnkKZ8n
	 h0S0CPWGMnspA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69F994EF88;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 22:12:23 +0300
Subject: [PATCH v6 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-b4-cs7542-rtc-v6-3-6ada0a6f6e1b@gmail.com>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152341; l=866;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=I7qIYAh4s+zkg3kLOSP9Nag13EmnEMz0ZLmVGnNes8s=;
 b=puO8qfzZDAezuOFQRrAw8SukgizaS4Tu3q8puutdQsGrINPIflYrtHW45S9Xfiv7MTEqxKX/K
 lcQWEA7T6x6BZ/gf7IpmHj9u7/9xMF4l9C4LQGzRunLaVMFMnpp+MYE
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



