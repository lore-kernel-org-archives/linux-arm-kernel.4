Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79822606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NqBXzPZR;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=L7ZF4xvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Message-Id:Date:Content-Transfer-Encoding:Content-Type:MIME-Version:Cc:To:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tHRKOwOYsNQTodhHdU8UOgOy/6aeoksZ6sM9W4PEnEE=; b=NqBXzPZRXBB46k
	XtjnYDUWxKsCU0NG7GI+tjbXCXXaWPl/4onwnjhNmQ8mFei0FhTWJydeA7O31+4ZpLbeMlFbQXWUf
	uXmixIiea1qpJoYYYstX5lJC5vLxLYPF+kbwWaGGwnOEByV8SM+1s395dIO3jYx06GNfa873O+hRt
	UQphI+nQRPsQSaW0rX4VV0py4fFb3Zg2NA0K99bE24yjFmcrST+aZXGbEW2P5q8+vl24ufSNpoE4n
	m9OaWIneT6MOSFR1bdiXutaCnV9+SJCs5wTS2jVI1hv4ewZ6ScNMJLwP3bM0oQO9r8CMyw+RIPMmk
	okqgTBAxBmHeinkuZQmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGzE-0000000GDsS-2VJ1;
	Fri, 04 Dec 2026 00:17:16 +0000
Received: from out-103.mta0.migadu.com ([2001:41d0:1004:224b::67] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGz6-0000000GDnx-0QGS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:17:14 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=+LWgtAsHgkf1wIETvdYxKLDuhZnxQ3jvTyeHXLPzqxg=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343426; v=1; x=1796948226;
 b=L7ZF4xviz8eg6R5DMOnlozduzqFR8LYSsp5fKGEdhVyUZ3xG9yzFR8K0j12K/4kHIau8/N5o
 M2lXFXL+PvxCEA7jZd0PjVTJk0XmrtBUE2V3CQuSmJzvMmpw1IvvMEK7llBZIXtZFhuP4hCuIQu
 FRoxjHrI4eDqRrm+0w9hiK/pq0BMCSOVBLep7g+UL99R5r7qU+2vxTRLucDhTAmqfDaK+6KNAOg
 hH/bQibJJHwiaFdKdESvK4EQPVfHTP6rhSDVLlC+rOaos8nPPNTrZGbexzx+I2QDdTXr/gCYScE
 Ds+w4enM4HHw6alW8ddq4XJURoQoaz4XyntRNfnOnUC+w==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 12716af458b5f7c5;
	Fri, 04 Dec 2026 00:17:05 +0000
X-Mizu-Trace-ID: 12716af458b5f7c5
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 02/11] clk: lmk04832: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:40 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161709_425346_584C748F 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hws[] is annotated with __counted_by(num), but
lmk04832_register_clkout() fills it before lmk04832_probe() sets num.
The count is still zero with Clang 20 and 21, where devm_kzalloc_flex()
does not set it, and on v6.6 to v7.3, which use devm_kzalloc(). With
__counted_by enabled, CONFIG_UBSAN_BOUNDS reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-lmk04832.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
index e6e771e8eb145..ad66cf097b9ba 100644
--- a/drivers/clk/clk-lmk04832.c
+++ b/drivers/clk/clk-lmk04832.c
@@ -1435,6 +1435,8 @@ static int lmk04832_probe(struct spi_device *spi)
 		return ret;
 	}
 
+	lmk->clk_data->num = info->num_channels;
+
 	device_property_read_u32(lmk->dev, "ti,vco-hz", &lmk->vco_rate);
 
 	lmk->sysref_ddly = 8;
@@ -1530,7 +1532,6 @@ static int lmk04832_probe(struct spi_device *spi)
 		}
 	}
 
-	lmk->clk_data->num = info->num_channels;
 	ret = devm_of_clk_add_hw_provider(lmk->dev, of_clk_hw_onecell_get,
 					  lmk->clk_data);
 	if (ret) {

-- 
2.56.0


