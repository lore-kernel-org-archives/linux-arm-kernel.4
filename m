Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F29606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 18:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3hc80AJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqAd6TBn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=; b=l3hc80AJDrPQN8FNoxuU3dfFEo
	RhkeVp0VA3N2mBjIp/qKWiV2hQESK6ZM6WB2t/WUx10WOpRNGiw3Hga9j/1mevppWO2EGz5+lR6/E
	biZYUftMdWQDCqANLhCGAKw0GdhbwSpjRd+SiOaiaVe6/U9NVZhgZk/UIYOPSNVELUZldRcLLF2zL
	DVen60u0p49nSVMyaAe43Fsm0ud/hqbTK7GxDaDeV0y9Nh+WCYuvUEZVCN1HE5Bdp/SbUnnPKVwzz
	j3B51Bj32ZpoBEA8Wuxw2GnKFC3m2sEwtfFBDUPgCRHRBSqncD5hghp1nG7SUtpjUJcbzVwR7JtZJ
	0W+xfKHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyhe-00000006F85-2Uh8;
	Wed, 30 Dec 2026 18:47:14 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyhc-00000006F6q-1ypA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 18:47:13 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-49d05d51553so53037825e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 10:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656430; x=1799261230; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=CqAd6TBnXa4+z9OG0XEY3jK0SO4RH8K2m4hDbgNsAJXBrjitZR2hDSQz2GugPrsl6F
         6i3LCL9D69pa1p9GF07sINvNQmKH4AFdp1uGEXFR+F65tpdANSWW0ltQivahuVABwtG7
         Y0MXirlEwf7XKKm6sfCmc3K+FeQG8lcvzRXimFEo8Mq7QZk6Ipt81JNDD7oYrRlvLS79
         6HkaeLKJLME/q+v/fDe1foTvwU19GHd1HFAceYPArQgoWwNwpkX54zy/i8rDfNKqbw1O
         ipq5tCtGIWtg7OptYsOEtNG9Eu+vMzAzfNBmjxVLoztCPLQutnC5UUTH539sSw1cwvj9
         PHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656430; x=1799261230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tc3bKeVuDzD4Wx6j1ygVcQBXmk/VjoLIocbM4l8c9AI=;
        b=V6YlG+paRHYJAkMmQ0/Fb2AGX6fZYTIza4Tl5CcCPO2aBHqLKbpZs5st+6BT2xpLZO
         VMY8iCQeewC+G3YPd6FJxkhTmcZu8uxKZKafWgB/axIPVEUu2AYiRB+wvXKISU+dS+Pg
         voXFe/kyIDlXSUzwvz69iPb0nNWXl+nUAT7Nr1tC1Kdt4x457gJvuAf8+MBiPOlpkxv1
         hQEoOyKuKxHG7ZHgCY2W96c1JF1Boq4zamZ7FMMxsOmxngwSzFkYVQR6Pqh437DWWVCl
         sK3L8TTQj94bjLteTp9+HaIMCk6LOOKSM6YdaHgjvr0zwdj1jB+QG/JhBp2zLjeCkz9w
         h2dg==
X-Forwarded-Encrypted: i=1; AL+hErH21ttS+NSZBEiOyZUMdwmL+MHxPVoPekpylcAihr+xdHzrAmSpAm3iExAfxjjpsOL2F0TZtAaUlkyL7Rq3nw0s@lists.infradead.org
X-Gm-Message-State: AB4q+uHE65okhDYNx9d87/4FaQX2R4J+KIxdQWYJylD0F7EVzsdHNpmQ
	s/us+qk9JzzFKT1O3kPQyrP5mSN7flGdJzkUaClXhIYhRhhHYShZhS2qTPM/zquA
X-Gm-Gg: AZFdTZdmIlnJ2R5UzCQxJ+61Uzov83ay9BhgGQbJ4XetDd6HLa0cG7kXv8mq3fXgr/v
	lPazIFb1eslpUNFvgA1dbB2Y2Cu3zpbtBfXsphLqoDLkkJyVpWTFyDuyADxk602RonQt3OUbI46
	09iYw4nHkfjpDlsOeyVTKlP2jNKm8jINj64TZ0Cp6E1Re06inXPT87vbe5Aa1PXqmi94dCH6U6W
	C8e6uFL31Jcg6YwmxIx1JMIyTSPWAPkkgWwJCCQL6gy+8gj1YFO+hrK30VEzbDz/d+E6o/PhzZi
	y9gsZ2y491JsSvU0t0/x/o9MfKMQ9W/wJZ1RukNKHZ974haGTFBxSiXdnINg871LMPqVv9ghHAP
	jPSMYrqbF8DLuZPJ6oGCBrR1kG2QW9I35wSIy97TnwMpsKx5cqpWgEkruzJEdRj4V3ztG/qqZ2F
	TH5bIg15y9eTusMoe+ImvWeLtG0aoIgVRymy65zg2wHIMm9Mhwlx2BK4NluU+CBS2QlKUEB9DeD
	h7i24jTu1LyybTWAGt+9HYqT49yNUPPR6WfY88JR/YXWnMjv66SoSTKGBO/A1TqTxnb7VJPQOMM
	r6m8Ch0N8+OMPGaIKoQzKK7+cZBSZwztdu2akxugcELoEJnHFNalYiI8nathJoQCmVQyRTJ7Opk
	xDitUpgaczEvcavghJgXlvGukKbPpbSvHkYHh1v+Y4zTctgKnuVGt/B4u+w==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr396553085e9.31.1798656430269;
        Wed, 30 Dec 2026 10:47:10 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm890199385e9.9.2026.12.30.10.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:47:09 -0800 (PST)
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
Subject: [PATCH v3] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 19:47:04 +0100
Message-ID: <20261230184704.226384-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_104712_534133_316A2B29 
X-CRM114-Status: GOOD (  22.98  )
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
 - The next start in oneshot mode has no effect, the timer does not count.
 - The interrupt handler acknowledges the interrupt and programs the next
   event. This start works, unless the interval of the start before it was
   1. In that case the timer stays dead, with no interrupt left to recover
   from it.

An interval of 1 is what sun4i_clkevt_next_event() programs for the
shortest event since commit d21808328225 ("clocksource/drivers/timer-sun4i:
Advertise a real minimum delta"). The core asks for that event since commit
d6e152d905bd ("clockevents: Prevent timer interrupt starvation"), which
uses min_delta_ticks directly.

In periodic mode the start after a stop at 1 usually works, but in rare
cases the timer stays at its interval. Nothing starts it again then, as the
handler does not program a periodic device.

So the hang in oneshot mode needs both commits. The periodic case does not:
it is possible since the stop and start sequence was added.

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: 96651a0732d1 ("clocksource: sun4i: Factor out some timer code")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---

Notes:
    v3:
     - Change Fixes to the commit that added the stop and start sequence, and
       drop the version from Cc: stable, as the Sashiko review of v2 suggested.
       Explain in the changelog which case depends on which commit.
     - No code change.
    v2:
     - Recover in sun4i_clkevt_time_stop() instead of raising the minimum delta.
       The Sashiko review of v1 pointed out that no handler starts the timer
       again in periodic mode. Tests confirm it, but it is rare there.
     - Add results for periodic mode.
    v1: "clocksource/drivers/timer-sun4i: Never program an interval of 1 tick"
    
    This was found and written with an AI assistant: it read the
    timer registers of the hung board, wrote the register test, and wrote the
    patch and this changelog.
    Tested the register sequence, on an R8 (PocketCHIP), timer 2, through /dev/mem.
    Other SoCs that use this driver (A10, A23, V3s, F1C100s, D1) were
    not tested.
    
    "Wait for pending reload before CTRL write" by Ondrej Jirman reports the same
    symptom on an A13. Waiting for TMR0_RELOAD does not help in the oneshot
    sequence above: 10496 of 10496 stops at 1 ended dead.
    https://ratatoskr.run/linux-sunxi/2026/07/17318628/t

 drivers/clocksource/timer-sun4i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clocksource/timer-sun4i.c b/drivers/clocksource/timer-sun4i.c
index c2d04ab7c..5a477bcf2 100644
--- a/drivers/clocksource/timer-sun4i.c
+++ b/drivers/clocksource/timer-sun4i.c
@@ -58,6 +58,20 @@ static void sun4i_clkevt_time_stop(void __iomem *base, u8 timer)
 	u32 val = readl(base + TIMER_CTL_REG(timer));
 	writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
 	sun4i_clkevt_sync(base);
+
+	/*
+	 * If the counter is at 1 now, the next start in oneshot mode has no
+	 * effect, and in periodic mode it rarely fails too. The start after
+	 * that one works, so use up the bad one here.
+	 */
+	if (readl(base + TIMER_CNTVAL_REG(timer)) == 1) {
+		writel(~0, base + TIMER_INTVAL_REG(timer));
+		writel(val | TIMER_CTL_ENABLE | TIMER_CTL_RELOAD,
+		       base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+		writel(val & ~TIMER_CTL_ENABLE, base + TIMER_CTL_REG(timer));
+		sun4i_clkevt_sync(base);
+	}
 }
 
 static void sun4i_clkevt_time_setup(void __iomem *base, u8 timer,

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0


