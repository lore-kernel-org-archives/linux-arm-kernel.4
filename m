Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3723606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 21:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S4sZnbsF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPGPk2S5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=; b=S4sZnbsFYpJLnWSvDrBZ6waqcv
	Dqf9Jcu8QlxD7Oqt3G5GXny0m3KaRKaYPz8N2yqkfqilmTNxN62jzxEozX9bsJA+r0mVS+pZBo6PO
	CpMj/vWXBibTN3lpQ5koPPStBkFxacVN4123uTc2FvzCr260sZmeHN0YgjZtbet6zNQdMO9OF2YH9
	5Hb/DU5hiD/dxDtOEy6uSkzf3ttYU8UsZiOhP1cI7+YF8v0ulg6tXU7gPSLOKCAkZnAsS6WHCcrDa
	/LVBy+9dAw5rxjBpyQBCAC176XA4io9pmcOoXuwIxZuaiTazv7H3pQuV/9ACrl0xYsDyOhS1JgHXh
	xgMpsYvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xieQg-00000004c6I-1KjH;
	Tue, 29 Dec 2026 21:08:22 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xieQc-00000004c5k-3VIG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 21:08:20 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efce145bdbso3932551f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 13:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578496; x=1799183296; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=VPGPk2S5Hi/D0T2uYD8s+PkPuh9kwHLZWi2cuCYiUMywQ6AQ6OxHSEv97wvwVL0kk6
         a//bRa1DO4qxnxC+dRKmJK1kDtRLA0fO0AOVIK4YJvwUZFvCsYSvmXfmMGSgQdOJcpjC
         Li4YlfDVhH4juq9HBAjfm/xDI5scefSO3gknzEYufi2mblfCNp1WXTE3jlc8uJ+LWBKN
         7YZuknZWVwQLMUNLy9PkzU6vpchjR0zVWIayk8sNibS3AMekYkDITzMHetcxRKAYR57W
         RbmvFEUzvyzeIlB+BzROD+BtbkArnRLuvJLN7QuD56AG5tl08HUwbBQWdsMh4zMOSoSY
         X3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578496; x=1799183296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6S/lLexdJiwV0PsXzIT1hL4FqIeZR/EYncslQ/TZpeY=;
        b=uCABI90eGO0DwiEuWDKftfjh/ExcSTEPcgyuoGOpjdEApTj7KVGwQr+m392aCj5VF9
         WLaWr7oXmDMXu3uOgL+EO7T5f3sJ4eUa5iZbvsT4feYjJuQ0iCNuttCYPxzLxlru3GC9
         /VQHzMy/+Wj2f0gsWmVjVd2U8pLmLmGb4L3xSMCg1xb8HtC7sYnr6jgFvVoNkiAaYm+R
         8Rz93CXKKIPacUxPNpO+uLw+eAO7u274thZPJi8hC/YNTSaPCXl9zFvBCeOKw0MTgOq1
         5qj5xAkt03FZ9emA9P8wY+O1WxAQgjWtar58xRb/n+wpC8iSafupCS5umYSmWCitSKFs
         CNyA==
X-Forwarded-Encrypted: i=1; AL+hErFw+K9X1Pg9ct4nDsIDs3ghPBgqAItRC3SfoKS7VE4oaO1zhRpS09/qY2IPpqaBBwdFAqhL3oWkCAlaISbfFnov@lists.infradead.org
X-Gm-Message-State: AB4q+uGm7uqtSOgF3aOqoHBqL2yavPzVEjNH4nUnDcEf7HFKd71nPDtV
	dfyCHvVe1AuKon4AfFrHpBQeN83NdO+4Ze3xZ2prT6lmqhY2UuOqin5Q
X-Gm-Gg: AZFdTZftKPfCdQHwXnAJHJZovHQp3V7CruamFmc8DRY+jXVDKVWtcOpcYdF3CZBJIGG
	on3fuXks5D0Vn5kN6ogWghTyLZVYQ2qJAF3NPMj1X30O2jYlWheQrVOd4+PhHmZc6kz0Zq+HgIH
	B7JIHRZ2lb4zFzjY0nASjA+mQGoFIhRq6gzBWjQg02iPjAJtCLE1WdpcPuaLXDY1e6PSJkQkGOC
	JqPzQWHbzrs4UHj5izWth2ozzBaQiF3b0aRpmVPn+K6gM5mzOY8e8ffrLqh86nRkK7GePsq5Mfp
	TSeofU8XKIfnGFuSZN4DzMk+9ffhN+BLPhorbopqGGS0hvwPPsk9INFj8XwWIaJLcNgHyOg7CDl
	e0SaVQEgWRl/PxPeZPVP2BprWmOSQ17VlLU+7CicrbMkzhBYY/ogak4gLinkMCAdMWPxhGdVNjn
	P46j8WX+Bk/1V1VooUkDoprLlqLDpRiGDFNrEYApsvcLH+lL2dqyB1Z45W/mpxJeoMo4nWK0ece
	uhyKfqr6OOY8U1SlwTP/TXDwhBDM5XP3wHZncdsNy0bq0lIFY4K/p+OZuJUUCs4TqmpfVczJulo
	/De2PH2vcf7SvOU8jGTzu14XW0h3fRLgMfJKCT+nkFZYmLCQuVvnzjqBikEtxLbXF1bs/oJgxnq
	LFdXoR6YUnd/YJIN5NwWbto0GPOt3kYdG+uQMA2rEhDYTe5AP4BUbgRWb9Q==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr98633905e9.11.1798578496119;
        Tue, 29 Dec 2026 13:08:16 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm66180665f8f.23.2026.12.29.13.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:08:14 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	megi@xff.cz,
	felixonmars@archlinux.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Igor Klochko <igor.klochko@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] clocksource/drivers/timer-sun4i: Never program an interval of 1 tick
Date: Tue, 29 Dec 2026 22:08:05 +0100
Message-ID: <20261229210805.189766-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_130818_952919_94B4210C 
X-CRM114-Status: GOOD (  20.80  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A sun5i board (PocketCHIP) stopped scheduling during a long write to NAND. It
still answered pings, but every sleep and timeout lasted forever. The tick
was overdue and no timer interrupt was pending:

  TMR0_CTRL 0x85, TMR0_INTV_VALUE 238271, TMR0_CUR_VALUE 1

Tests on the unused timer 2 of the same SoC, with the register accesses of
this driver, show how it gets there:

 - The timer is stopped when its counter is at 1. Its interrupt is already
   pending at this point.
 - The next start has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly. Before that, min_delta_ns kept every event
at 1 us or more, which is far above the limit at 24 MHz.

Raise the minimum delta by one more tick, so that the shortest interval is
2. The start after a stop at 1 still has no effect then, but the pending
interrupt always recovers from it.

Results for the sequence above, about 780000 runs each:

  shortest interval 1: stopped at 1 in 31841 runs, dead in 31841
  shortest interval 2: stopped at 1 in 32379 runs, dead in 0

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
Validation and text for this patch was AI assisted.

    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the sequence
    above: 15393 of 15393 stops at 1 ended dead. The bit was never set when the
    timer was stopped in my tests. So this may be a second problem, or the same
    one.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t
    
    An alternative is one more start and stop in sun4i_clkevt_time_stop() when
    the counter is at 1. It also gives 0 dead timers and avoids the start without
    effect, but needs one more register read for every event.
    
    Kernels before 7.1, and the longterm branches up to 6.18.y as of today, do not
    have d6e152d905bd and should not need this.

 drivers/clocksource/timer-sun4i.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..9624b9ab3 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -207,8 +207,13 @@ static int __init sun4i_timer_init(struct device_node *node)
 	/* clear timer0 interrupt */
 	sun4i_timer_clear_interrupt(timer_of_base(&to));
 
+	/*
+	 * A timer that is stopped when its counter is at 1 does not count
+	 * after the next start. The pending interrupt gets it going again, but
+	 * not if that start had an interval of 1. So never program less than 2.
+	 */
 	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
-					TIMER_SYNC_TICKS + 1, 0xffffffff);
+					TIMER_SYNC_TICKS + 2, 0xffffffff);
 
 	/* Enable timer0 interrupt */
 	val = readl(timer_of_base(&to) + TIMER_IRQ_EN_REG);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0


