Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD02606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PGsYO4yC;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=u2SX5j+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Message-Id:Date:Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:To:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IN5oX0cDWCH3S7V5E3zkoJXEGmhbTbd+IaJ1IZew/AY=; b=PGsYO4yC8FOIsV
	Yz+BbGmbV8wZ8BoTjvOnD6Ki89XfABeXFROvr5Yk11OCaHHacpND+2RcWWSw6vymQ+a0SbqoPwpct
	s0KUTWI6jJnZJoC7h0uzRdHovigc2OFipw/8yvo8nJuGSpKUmki+KZZbUA4fosIZ2xu90X9p9PIbE
	isNcREkx9wadgj7txFvioCENJBQ35Rxbw2IUM8ihdzKPnjP4ApBoTp5W70G/SRZd7tgkTX43xzIEk
	9sSqtON6xL6Ueuxvwm39diIQUlOpDBzWSqDsdFqgYdraucaZuIlBmPydnp5OE00ndcixK+I9d1u0f
	pw11RNl6gunT1yYfp+6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH0b-0000000GEyt-0kiv;
	Fri, 04 Dec 2026 00:18:41 +0000
Received: from out-65.mta1.migadu.com ([2001:41d0:203:375::41] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH04-0000000GEc0-1Frc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:18:12 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=4nnbaKxQaTLgvYoCPNe6XbdCFGSlfEhNBKtagRMP1ls=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343486; v=1; x=1796948286;
 b=u2SX5j+layczrAT33Ahii5m7oMGK0Gp588e6uh810Zo7kIvcPcxYvC3CKWIVfnjueCfCV9Br
 hbFcXRicCVvDHW9kr5JlukOKUR69u+OgbOSY0m7O3SBzOtaISSOkZYMCPbjKTbUJHedCm1gyIom
 VAQBYOTJTM16wdmRf0J9kDGOg5qbIMgR0rTctjyoW/1tIazsvcKiTPGjc2HEqO9d97+QLRwPhn2
 5eOCDuDa2Ha+pPiv6Mtf2VYM0doEuIwXMvCN9GVTYr4ndOKGpymZrDNtjUQux3Z2LE/cwlySBXM
 UOnqF5ZwRJ3/rBjt4Qad/CeE0oJvoHbdIfjVog03gEIwQ==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b78d2cd71d4e1bf4;
	Fri, 04 Dec 2026 00:18:05 +0000
X-Mizu-Trace-ID: b78d2cd71d4e1bf4
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 11/11] clk: zynqmp: Assign .num before accessing .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:49 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-11-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161811_016074_7BE2BA13 
X-CRM114-Status: GOOD (  10.41  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hws[] is annotated with __counted_by(num), but zynqmp_register_clocks()
fills it before zynqmp_clk_setup() sets num. The count is still zero
with Clang 20 and 21, where kzalloc_flex() does not set it, and on v6.6
to v6.19, which use kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/zynqmp/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index d62f1901d0ab5..88d1281c284b8 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -762,6 +762,7 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_data = kzalloc_flex(*zynqmp_data, hws, clock_max_idx);
 	if (!zynqmp_data)
 		return -ENOMEM;
+	zynqmp_data->num = clock_max_idx;
 
 	clock = kzalloc_objs(*clock, clock_max_idx);
 	if (!clock) {
@@ -772,7 +773,6 @@ static int zynqmp_clk_setup(struct device_node *np)
 	zynqmp_get_clock_info();
 	zynqmp_register_clocks(np);
 
-	zynqmp_data->num = clock_max_idx;
 	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, zynqmp_data);
 }
 

-- 
2.56.0


