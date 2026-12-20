Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943A4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tRdKD597;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0vrdGVnb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=; b=tRdKD597rVwSsX
	lyyXmSaXrWJfcqdf1nLoZfC0xwsmUs+ZJ44DVaDELOhD4TgutPeGWzbCQBk31knKYAXcQ1CULZa+Z
	JHH5EC/ORPIwrPvGkfV228wmErYdm8B9xPPhaerHJVsy1EPOOhoyDgDxchUWX9ukFij3Axu7NBvnF
	XTnUTf/lJ0k32jttvzVR3oKgw088bab9N9oDTLJbkzAxGGVA+Esc0Y87QMgyViZ0xZxPRAe0uzC2+
	1GE4ybPkE0x3HLpZlSDfShKO4OwYEM1DB6WhowMEFZOpFVdNExyX+axbjCMI4iXRwVJWCLgDCyL/m
	TFK40ZeaWaJtDBOtaBUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPro-00000006rZz-1f2l;
	Sun, 20 Dec 2026 22:59:00 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPrh-00000006rXv-0MAo
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:58:54 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f066274caeso20327915ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807532; x=1798412332; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=;
        b=0vrdGVnbbU/I9ee24sz5rMJ9bKDozHLjdaJnsiDRk/nm7HzvgN6cypwILeHBe3RknJ
         LOVYuGRWml3p493HG9npi8Wzuzef/KkzNep0AmFHv5lSpC8NZj5CRWpd4SYbS4DTdbFB
         0gRLFee3EWwjKRnXJAE2Gl75/oHDAUnrvuDn+5/z59F0lINjx0M5K5UeYQ5XPm8+5Wzh
         AlPR9Ui53+CkKKYmXu0O/Wb/RHsVFAy2k9WvgGbBP3pPIGqrD6typcBnAo+/e7DRRmbo
         5MbOYxu3fg1b/5BqeHa0iYlUYQZFWyugsO+WN+xanorw/L5vgjK9Yq8IXkdGkRV7dGEt
         ansg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807532; x=1798412332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJlmS8P7Y2Tyt0V1jX9gud4XfptnWgrmug0af1hOkEI=;
        b=Ujh0CFktHnnh3AOq97LfEIHEAJbsVLaMgrYEsYjhlFFPkI/utl+1JcPD3xbtS5h8Zx
         avu5Fc0KKAUelDknd9MPSMyDZHqKmyy1dyZwDcsRETCwxw6licwEG1lEPaykHXUEhQhs
         xz+u6q+yJJ9ad6kyDnj0t31tPyeG+tyQPkKnPJfgb32b9zDtAKuM22Dq2O+QZ4FiROi9
         bct8o8DSAme87/28mLoXgslJjqRedRdMKgWzBOrCsn6O7vNleFub7PhBZVXZ3YQjQeFe
         PV15/VJW0pvhkEkejtinZzazGrxz5mjlrAcQXV8U3P2NJC6MDh5cPc3pWBrmkByLcy6m
         RBOw==
X-Gm-Message-State: AB4q+uHjpuxOaw8J/WAbZ8eOjCVcnNaQlMGJ8cTb+ur2+VxlIb0R7Pru
	Pfek98UXogr37VNq0ZSzruFpOiu+romSdvXLEkzwVxXGGohrRq69T2d1
X-Gm-Gg: AZFdTZfyFJK6VoMinvFWIJzNP53vPd5TvY08IORk4OXHI7lXRug52UUB9jJwzZnEUDC
	OsKTQOwjqrKbzEdGjt133hIvNZonGRsdPEqh7EWOSIWh4vVxnuy32Y6rrVoDN41Z319Me2mmbuK
	N4jnsdK6LlVuDuYDPnKtyUIG4tMKHDoCiLoCvoErz+tTKhUjYeGJAhDPnK6GAuWftMCuyrE3BgP
	BTWtqoHEvTm0b1C7lqAMAiLdQ/w+9z09jbZmACyDcCIYtEZC430EGuzXhwzV+xRe4t+T149CpXJ
	nQJzOZQMCs59hbNgrRCdgLikBLVC+0HuWnBfUrDnARuWhYtpTN3jlyfYtt3rAAG0PnWRT6ZQEja
	2Pnb60zZCOJzv7XqiikIIQWzD/AifWNmKngvbS2B7NJN18/Xc0LcTsH3qvdf2ecr1kSnmX4GrFk
	QXn/QNRBWWGHxKLdp24lTC6WKf3z9xfi8+Zy2SAH32zKWDLSWDh9VneWK1eAsKuR4+Hlx0Jj1XQ
	XG4fToJ4eEeCCmkQetWkBbAESxHttwy1K018AJyFh8x4rkYW7eprU6Y9tMxTfoucKj8enBQlfW+
	iLgqwSJLVkvFxx0i3oLRvbHPclviArraNzh90SWY0kweqlidwdA5JfhLAnsnh/g9ExUC2o+FdbO
	yO/eO6tmJFer/1zeV1NxCtHz1N9CPcXNQyEnueA6WtU4GjMK4rAN2B+fAjA/it7aaYu7Qrr3KQy
	0N6AQ8qPXbd5/Zq7KHKYDr0Jta9yCVKFbtJyUKXS/tC7EWmnWeffWvrubdtyA=
X-Received: by 2002:a17:90b:1846:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3b9b693dfe2mr3907965a91.37.1797807531903;
        Sun, 20 Dec 2026 14:58:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/4] clk: mvebu: size the CPU clock provider by the possible CPUs
Date: Sun, 20 Dec 2026 14:58:37 -0800
Message-ID: <20261220225839.275525-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_145853_124072_F60DCF92 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

of_cpu_clk_setup() allocates one clock per possible CPU but registers
the provider with MAX_CPU clocks. When fewer CPUs are possible than the
device tree describes, for example on a four-core Armada XP booted with
nr_cpus=2, a lookup of one of the missing CPU clocks reads past the end
of the clks[] array.

Register the provider with the number of clocks actually allocated, so
of_clk_src_onecell_get() rejects the other indexes.

Fixes: ab8ba01b3fe5 ("clk: mvebu: add armada-370-xp CPU specific clocks")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-cpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index a7646a25726b..57e3768053d6 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -220,7 +220,7 @@ static void __init of_cpu_clk_setup(struct device_node *node)
 			goto bail_out;
 		clks[cpu] = clk;
 	}
-	clk_data.clk_num = MAX_CPU;
+	clk_data.clk_num = ncpus;
 	clk_data.clks = clks;
 	of_clk_add_provider(node, of_clk_src_onecell_get, &clk_data);
 
-- 
2.56.1


