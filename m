Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81584606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G+kx7NR2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7s5CuSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=; b=G+kx7NR2uS4P+N
	v7rwLSgptAe+NncqnUH+OvoxG7Iohj4G/tneTRMwGMfJoZ/9fvZQvUI0VOgunucrMPMB+q6edX5z7
	V3rn0dDgwGi+lHP2wd0dBRZsJuKOmIvAtQWj50cZxRtJ54OLwQ24OnMPcwgtY4R6w2nMobjzDr/xr
	nk6pCbyG89yZc26Ha/g+Jjht3Trwy7S0+Vfc+xbSHk3NhjngENt9emOXyfihz6W5ayIdagodhofgQ
	gvxJRX+FkqKrqWcDFtz5SHK8G3EUwQAGcTFe+kVZIp72/PcWzg2AmDBFHNhGDbxUYwwSL6PoQCXaD
	4BACzy9abOXph68eLskw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwv-00000003oMk-13ak;
	Sun, 13 Dec 2026 01:00:25 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXwt-00000003oLN-06Ee
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:00:24 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-847ac7ccd85so1852452a34.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123622; x=1797728422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=;
        b=D7s5CuScJelHahnHqXxhM0wHomvR7LVxCDFxMV/Oljh1wxinKnO+NzS8M4gzWHDn5T
         kUROj/D0wIDhW/PBmEHIfFwrQ49HVrnWAAGrJch2sCj2Xk9dzXsubQiQRNC3Gt2FWhEA
         noPklnAeQZcJd6MX31mUVxqTzqW8EicaSZCHVun0foyg6BK2UkQy3HKDhpL+w5haNS5v
         oBt3KjBoihNocdJeykvTbMwG920SFgbXvCupHmVn7U2znAxoOCHzxpLsDp2AKV6DVKa4
         7dQ4O5k4q2WawCkmLL2LG2al9rkyEZPM5YKp47wCtAhS+dcnHlFXVJ1lcPO72+iPwtag
         a7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123622; x=1797728422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=;
        b=b2uUUty7qxNjPUiDcJG1EyTRgxZWSmwO2Rl9MqxpF9jqhL2v3uqNmrTxd04ei9FwVs
         OT0fAJFzcA+12LJY6pR1Qv+YHsg7/zDPRbh0BHw7nE1QUaWe+KjML1djNSMktMc1YgQl
         h2OWTSlDNT5YkWr17siR4EGPvV+OI2OdOREQIOh6Y/nzQELow0DWQrHx395amq72YZ/v
         Xcc5L5YoEoEadWo1lt2bwH6e0MKJinq6bb3zIEGlem3uAvfvYh0J6y9qvTEqTObFQ5P5
         d/1X4QPk9g+T49v/yBS6E4xuOuZis+twqEu1/ZYyREnGdkFhLQ7F+oDn9/qHetU+c2iv
         rPLA==
X-Forwarded-Encrypted: i=1; AL+hErE4JN0mGbsbWBeXO6icEgRL22fYo+QeAVOf/Hd5AgP8ntK9aYz9XlOPrVOf8Oo/aWAM75UX/tQ3thQ1e1ar5OmO@lists.infradead.org
X-Gm-Message-State: APuU4Z+tXM2vjTt5EbHeOqD5NDj4s2e1Z4JswlOTbswHrIZFLfdYcB9v
	a/0Oj13qPP4iq2fTew/LlFISQtn2uDvzQMQSmsGXqM4K3+KvKBEU1B2h
X-Gm-Gg: AZFdTZdyidTHDyifI5a7BRu+HB8hjayOEog9204WZ3AoYXaV6XA7O2S9SzW1+YD3BgQ
	O1UWkghwmyeLRulqsbjAxCX+CltWJt28y+ONM+Rivkp9G1twnygjKRgiMLaCa5W5IHM/jUTbawX
	7na74b5m52oceX9cTZGwtnY69IUTa4zLCkX7HFqYJXFFYbcKUvl6l2wmQEeSWdne7fIMeit36b6
	UeulWm0HPG7eVS1g2gZdCz4/6KOKHKNN8US9dLHsr6R/q0uLIhNMNDGE52JQ4a3brisplB6N8tL
	Wq4aiJZ4phwpmpTDTSPSOpxMv18WRcnqJQxT+8ZhPQX4BIwRcR7SxPOpt4S+RndcORlJnF0dJKA
	Mo+o6J9kJYgIWiX3XasFzh/Xg4lM/3firPej8h2vpYIAZDbYM9ie06yVJ1wKvzftmufuoLpIOn0
	wt60YzVLCAg0O+4K/0sb7Hll3t4u3eQOyYqZ1omRss1m80wTyQX4jH/Ymo8S+8qJOFufbOIhQEJ
	drroqWu2M7c+tHf31SoVkkAtJJg+hn9RvIW9GBK0fj4Nbr9fyu4k3eIwv/knZtYZaQkoE9pyqi1
	YK5oj4L/LXW58VCubq+lW2LkrffOE4++juBYvlvA3fbsxzJazq+S6E23wtV0omOTh1CzOpwFV8v
	t6uC3zZuOpjpvxDXzVApV9eJm222deqJdERwjz0jll4o+WNZThcQMJkeWLiSHlY6s0is=
X-Received: by 2002:a05:6830:2685:b0:862:e9e6:6297 with SMTP id 46e09a7af769-8646f72f92dmr3610855a34.18.1797123621958;
        Sat, 12 Dec 2026 17:00:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:21 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] clocksource/drivers/cadence-ttc: Keep clocksource resources on clockevent failure
Date: Sun, 13 Dec 2026 00:59:26 +0000
Message-ID: <20261213010008.1256808-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213010008.1256808-4-oss.patchbox@gmail.com>
References: <20261213010008.1256808-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170023_096265_645CC2CA 
X-CRM114-Status: GOOD (  12.79  )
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

When ttc_setup_clockevent() fails, ttc_timer_probe() puts clk_cs and
fails the probe, so devres also unmaps the registers. The clocksource
and sched_clock registered just before keep using both: the clocksource
rate change notifier still points to clk_cs, and reading the TTC
clocksource faults on the unmapped registers.

sched_clock cannot be unregistered, so keep the device bound instead:
put only clk_ce, log the error and return 0.

Fixes: 8b5bf64c89c7 ("clocksource/drivers/cadence-ttc: Fix memory leak in ttc_timer_probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 7353b8372619..094095c8538d 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -537,8 +537,12 @@ static int __init ttc_timer_probe(struct platform_device *pdev)
 		goto put_clk_ce;
 
 	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + 4, irq);
-	if (ret)
-		goto put_clk_ce;
+	if (ret) {
+		/* The clocksource keeps using clk_cs and the registers */
+		pr_err("ERROR: clockevent setup failed: %d\n", ret);
+		clk_put(clk_ce);
+		return 0;
+	}
 
 	pr_info("%pOFn #0 at %p, irq=%d\n", timer, timer_baseaddr, irq);
 
-- 
2.56.1


