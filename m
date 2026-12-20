Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D01606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=la2QIKAT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U6wbBb2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=; b=la2QIKATvRng9z
	/OTnijluSsVat0DMzsMhppQvZSmujxWR9F358z6S20K+KAA6SEkelSm22+tBnjrADavNQedOMcHxQ
	/jnTCkffkm4M6DK3oTgsLJvaOTQT1E8py6La0cGm8sxZBJ97JW+lOxx/l4xbuD2qtMTV8LTossnVN
	oV0spfb9c7jlPUeQrCxBpx9b5XOjTU/WWquxbaLGYkRJwA7bvOJhXn3lnJaPeNsurdIq4eLLDZmF4
	igr1z6MUI9rRyv7+diZh/zU3FZO9kKXs5EoNRmA911HffHjQy4tPA5HZlp5JqiUa1QKYgLWR0NsFx
	pFh8FA/Ysdo3KjCJyjNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPro-00000006raL-2XaK;
	Sun, 20 Dec 2026 22:59:00 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPrl-00000006rZJ-3GB9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:58:58 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1682183a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807537; x=1798412337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=;
        b=U6wbBb2AVx6uMQ1N2m+Y3/+Cu2u48KIlLaYwwsXTySAz05psgB6yx+lltaiPrkXyfk
         +upcj2pcxxq1b6J47FfuP5R/DvbdSujyQcQ/8ob8uBGm6ScWStXpBJUrV9HbJCeXMGhI
         jwKlWOAOth/W7/rxwe8K8R9pXJiyUDAWUfTDEXseb50m5D7CLqn0LZCJcivYXqT9n6pZ
         ZawalSdCcIQ1CHpX1GiAPuDkVdGKg3Zsq0wj8Ow2LvoLUcaCiwQkrvGrbNG8/91nIyca
         yz7LTEsXyS3DKsKNY0J1XA/KxqYdaRFAn1vx8rdb0AoCfPSN+3SjubYuRhw4Ps/kNJgI
         jQtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807537; x=1798412337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nkOxLzvPpJ/XXo3AvupI6bSG2EmPRllhkUdmJTCPFUo=;
        b=Y82WUelaw84VtgiKUiiuFRGLLg3k5upgKbB7qv3lNLsr709OPRbkL1OUkF7z/Mk5XE
         cKwBaqGBl4MpQGfdMGEaV4Q0NGZfg2LgSzW5lMw9nMTdrMw726STEOq90wnzVye3w7LN
         aSY7+S3xvwyfvN/ePumSv6uIUS3zD+Se43hCMeHGEKAYnHFxdC4p+Ue9CljLbrrnAB5V
         Y57PTlhtk4/hUzwCCN0ITgMNigd9yU24VuUtRThjfViDE47eoUCE4JC1e5W75jGM2Tzl
         RuZoz31m73/B2lVx8VPE1nM6lZsqfETLg6RzVWpsiZQJWprJ2yP+2f+mS/m8LTs0ibxk
         7H/A==
X-Gm-Message-State: AB4q+uHhxeM+/VY2GrHtqC2tOWupLwwMXaqz6wFAMZcnXe7GeaBslo+R
	RQVEflk0bV+ufw6I8MGEHXTKvmYtvTeA6FPow4YEQ/W1koWBv4reLcMV
X-Gm-Gg: AZFdTZej5413Pt0r3W3ej37NVaiuqgYeq9Rywh5CqcPuufUgCBglVzMxb4+DNkhT2yC
	JrQIE1S06xZ1cjtFBUlys6DdMzqFqlhue9gZ/ZuvIwRpEIw2hVexJqSQyHyTRkl/8doAZxG4bcS
	G9xY3uGgBCfYNe5Uc4oIa3xfEWm9Evt+I6V7I4udCaZ76ikoEymxrWeEViOB85QH0nneLurSNvC
	ZxYMpnyQjgPNb/lB4JNiTPtV8MLL20M6Y7VAD0hXYXMjIXbou7WWIfB0npLuxGSyfrBzEsbGYbC
	GzTveThZcesHO0Hhb78H8R2KFYGqxbhAAi0H4ySHrtn0PVyQ+4rsh8BHV57LwzG/0Qq1K9eJRG1
	Sele5TqtMxTeKSnAca3S3PtQDiPJak8/6YF2q7dbtZOwDf1R44XrYZLIkXp7wVvYnqKk1CfWUAh
	mWhoxSL5pfsTYoTVAES3PUUGfJU4cDlupDdJQ6u96d1STN1aW+c4paWXB8NXM/KyXRyTqDUp4xq
	VoCyKoCPV+HBatEeCyorU2k3ZCEY5NslUH1zKMS1CVzXPISIUaHbMHfxpmMg8WFHiOMcDX+Ry3W
	Ptm36pQzOvJ/TKA4SnfXAXq6gC/nf6dKAyLEDCXAnpN++iZIYR6EFdhCke5i3pHfwg2QLC6pEga
	7Kr/bUzfP9/BSDqlkW399pAG7xlrl6xvq5a4BJ11BlqqheG3UmtlEMqN/qZg/aZt341gFB52zY7
	CyXi+sqJeIEphGu8G9+vB5uNJzVeuSIOOpp+RSN6kklxyLgR896chDAYDlBV8=
X-Received: by 2002:a17:90b:180a:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3b9c1666316mr3480802a91.44.1797807536849;
        Sun, 20 Dec 2026 14:58:56 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:55 -0800 (PST)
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
Subject: [PATCH 4/4] clk: mvebu: don't divide by a zero ratio in recalc_rate
Date: Sun, 20 Dec 2026 14:58:39 -0800
Message-ID: <20261220225839.275525-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_145857_822957_D1F48FD7 
X-CRM114-Status: GOOD (  11.97  )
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

The core divider and CPU clock .recalc_rate() callbacks divide the
parent rate by a ratio field read straight from the hardware. A zero
field, which is not a valid ratio, would oops on a division by zero.

Report the parent rate instead. Returning 0 would only move the
problem: the NAND controller driver divides by the rate of its core
divider clock, and a rate that is too high errs on the side of slower
NAND timings.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-corediv.c | 5 +++++
 drivers/clk/mvebu/clk-cpu.c     | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/mvebu/clk-corediv.c b/drivers/clk/mvebu/clk-corediv.c
index e26ada3c29ae..7d66498a25ce 100644
--- a/drivers/clk/mvebu/clk-corediv.c
+++ b/drivers/clk/mvebu/clk-corediv.c
@@ -132,6 +132,11 @@ static unsigned long clk_corediv_recalc_rate(struct clk_hw *hwclk,
 
 	reg = readl(corediv->reg + soc_desc->ratio_offset);
 	div = (reg >> desc->offset) & desc->mask;
+
+	/* 0 is not a valid ratio: report the undivided rate, don't divide */
+	if (!div)
+		return parent_rate;
+
 	return parent_rate / div;
 }
 
diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index 0565a7a419ba..660b85878e6a 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -53,6 +53,11 @@ static unsigned long clk_cpu_recalc_rate(struct clk_hw *hwclk,
 
 	reg = readl(cpuclk->reg_base + SYS_CTRL_CLK_DIVIDER_VALUE_OFFSET);
 	div = (reg >> (cpuclk->cpu * 8)) & SYS_CTRL_CLK_DIVIDER_MASK;
+
+	/* 0 is not a valid ratio: report the undivided rate, don't divide */
+	if (!div)
+		return parent_rate;
+
 	return parent_rate / div;
 }
 
-- 
2.56.1


