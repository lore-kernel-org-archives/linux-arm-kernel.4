Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DC5606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tcQ2xYlF;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=tGkguOpt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KwrcD1EYDQnFYrdGiINX0sMLXTUy1fib0L5AaWNi+s8=; b=tcQ2xYlFArIVz2tUKD8O+P5lr/
	RSmcURfx53KScfFkXn66a6VA8d0hDm6noUxfF+QQwlWqao8Mkr8UnG9RFBbkY7jhgsu2a/QfTTlpD
	6gIJVzJA41NuJV4s2aNCdIv/iUxIh50fhY1c8ooHLSuHinVp5Lj6TAJcc6dSjt++ErwQH9QWBJ4Og
	8bxVLT2Ktv0NVruiK44IfgFWDq8eQbRq8yfQedoCxMWpcZ1slSvM4J+TgECGfJ5NryxnhWur8E6ly
	pfNQIyTt4Z7ynGngouoUGq5dUQu4bV8g3TI7NDv+CDWP1a3zIjaMpTtio2mFeOQGm7SP4JLYPoDNT
	1zPMmehw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HG-00000001QgQ-46ci;
	Fri, 11 Dec 2026 17:19:26 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HC-00000001QdC-1clV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:24 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 45E50234BB;
	Fri, 11 Dec 2026 18:19:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009556;
	bh=KwrcD1EYDQnFYrdGiINX0sMLXTUy1fib0L5AaWNi+s8=; h=From:To:Subject;
	b=tGkguOptUHI8ZiF7etF40qNWp9kH1AKCmIOLtnZu5ByS5PR4xv5oaTpARn3fhkf0c
	 S2Q0Q/Qv36AnvcDHsOC07pi9gmaeKQcq1Ehr2v6FctuCpbyH7SU29HG4CIjFsK4+Pn
	 L1/Flj2Lnz7GGGhmMW2y7YvqtyG9KT9+wmkgnqWMgRrYMC6CpG9C7/c7ljK1LBbLtd
	 Guyj6jSrq8Mhz9bYocO/hWUEz4PGgnjQG11c0zJy6lF4CtApAYTuehgFol4BYPD8TD
	 xLpKc25Q3ZJW5jDtdzjpLNpvL1ObQx/r1zv07OOSPaonF2y8GjmvTI+/Vb+Xn7o/Cu
	 Oe/tLltgecAXA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/8] arm64: dts: k3-am62*-verdin: Assorted collections of small fixes
Date: Fri, 11 Dec 2026 18:17:35 +0100
Message-ID: <20261211171745.213077-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091922_595719_5F35A414 
X-CRM114-Status: UNSURE (   6.49  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Assorted collections of small fixes and cleanup for Toradex Verdin TI
AM62/AM62P based boards.

Francesco Dolcini (8):
  arm64: dts: ti: k3-am62-verdin-ivy: Use the TI pinmux format for the
    LED pins
  arm64: dts: ti: k3-am62-verdin: Fix carrier board pin comments
  arm64: dts: ti: k3-am62p-verdin: Fix pin comments
  arm64: dts: ti: k3-am62p-verdin: Fix pin group name typos
  arm64: dts: ti: k3-am62/am62p-verdin-ivy: Drop unused mux.h include
  arm64: dts: ti: k3-am62-verdin: Fix pin group node names
  arm64: dts: ti: k3-am62-verdin: Add SODIMM_202 gpio-line-name
  arm64: dts: ti: k3-am62p-verdin: Add SODIMM_202 gpio-line-name

 .../arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi | 20 +++++++++----------
 .../boot/dts/ti/k3-am62-verdin-zinnia.dtsi    | 12 +++++------
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi    |  6 +++---
 .../boot/dts/ti/k3-am62p-verdin-ivy.dtsi      |  1 -
 .../boot/dts/ti/k3-am62p-verdin-zinnia.dtsi   |  2 +-
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi   | 10 +++++-----
 6 files changed, 25 insertions(+), 26 deletions(-)

-- 
2.47.3


