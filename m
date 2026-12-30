Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180E8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 07:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAZ+81VF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkobdHpx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=; b=YAZ+81VFTh5XewMQWgnZOugQeR
	NXXku6zUUn42x3T3zkNHhBHDMtuNkLzztEh4E2llblKxhQZxOG2cimg4035WZGhCSffdpDq0On1cN
	VWFkaiaHMJvNFv+KdDvNeLRdMVR6cj2ZRyiE9TjABwgCYBhcfmhqDj8BdBoC/ZvXzdI5miR2+9JvE
	lCeU2r7kARu2778GDX97vYg5wwuZar67wNgKCu9cV/LofwTfOOogOZEs2h49pvrbapXR1laVDya5C
	1Mt5tTrkHzSj6i3mmoiXshqMivnWZZckNBXnjL9Z3XrfoZzI/C5xJFvJv5pZJwf4bxekjiB7ZblbS
	FVoTApRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xio5e-000000059Iw-3ZjN;
	Wed, 30 Dec 2026 07:27:18 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xio5c-000000059Ic-0EOa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 07:27:17 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so36237685e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 23:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798615634; x=1799220434; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=CkobdHpxi8Vwi2sWqL5dWbi70HSFqK4IDtRt+iAYl9ESFG+cbAfzHmC4vbACXLZ0do
         8aaGncdxWlFbegrAaIIfbSkHfmWmwLCHaq1ZbNz8HBH6i0ijFrImHQ3vb/qk9G6tzpqY
         ggQJIpqdQQdxWMnSzIGc+7Fvtj4xqXALiO+/Agzs7R7u1Zrl5ezGn48kIfkJuUIaJYtB
         ggR2BYqd2WB52fu4YIoo3Us9FvUlujo+XELRlq8qfBKAPPjd2kSh3fHwbv8RqNUG6yOM
         NqomytOwD9HkGWw0UWH8xRiZoDjrHIv2+LgqtQUn1CptAnbZ4hpAzG+t723Q/PvM3nof
         R8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615634; x=1799220434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=126lBMxP0Z89UoGtv+5fvSPVkBtOtFvKxitWoqSJ6Xg=;
        b=unN5KLzMPy2RuEsRDQtAO8xtUU+Ka1QBD9PE6fBdermocVbGonx6GuPVaGkpzSXA7g
         TgyBxWLaKvfkLk/rq0kIyTkBMfTORGQvNUEfwsoIXWRjILTJlcUSnznfJVMBa198IE+r
         oQT/xv9k4z9G7ZFdo5R11mEh9brC8kBEZ50ZsAQKpMarTMsvyKdL5m+wtxZhUIrVEd5G
         ++Ut38k96gK9bEuTXNku3qyd2MIrBcuDUoZwtKsybsJkipFRui+b7ZTnFE16Ta3p3eRH
         g7h/V7pNVmC5a6l2uIOaHYEOlXXrj7lubM1DAWHguoiD/tcJP/lFJji7QpG5AOCUPicL
         6/Zw==
X-Forwarded-Encrypted: i=1; AL+hErE8btot+tWI+qpxqqj+FqS/ThFeNCaIikgeDY2EHv3GSRU3PfArcF6UnbTUXkdN5u8wBpbAywmPtj5AQXHAqP+y@lists.infradead.org
X-Gm-Message-State: AB4q+uF2pYtoyBgITMoH88PPNb+8yZRGMBQlt7+G4WU2hx2YcGELr+a/
	mivDumSkdND52l/OcJ222N7C827ury2h5drElM27l1NwGY6Pxa71ectY
X-Gm-Gg: AZFdTZfTUbysDdaro2W7OY9S/b73+jn2rSRPvQc1HxUug+6kIHnAm1RIRZNqk2USUKG
	n4cKIVGHvlLa3xipINYq+WyL8h4robcf1tO6QRTZeg971kn1DTfPspQOlz8/Fo0UsGexVinUG6K
	hycDBYayL62gu2zP8GBwY1f3SHaCeBvv0EjhiuOy2hHZNaz2JRBSSBo22d23z5cdua8R64jkRGk
	JDXCKwkgNSCpa+xbOJZcGcwb+jWtdHSWz21/e1lAwWk9jx5K2emmMoRryOhnjzKVuQQE6LbVvSI
	NjUMdEUxxhDCJr5uWaMMWo1xSqQg5widMArjAdGjOLJLKDuX/ZJU1g2l3iI3duDJeOmOriKi36o
	CgA3XTa7xhuiWNUhrTA0pZO/d4E/unjSRZxuFndsKoeh/NC3G+2/oTaa02V5tUldjz52+NCsdPU
	YJ8EZQvXeR1I8J6UXelk18ObUeDMvXzovcdyjk0NyhMHuc5iupWR57T0fOb/O5rNFvfi+C1jwYn
	Ay0zTND69L+AkgHuLmC6WaOuHD5OCE9HAARnjRlkk8ZJIKR1w9ae1kjomae/2TTkP4GwBpJupBR
	/W3OHdZDMAxwn0QSSyGCCON+lXFVDleoxIdmjcKdIXAJryl/hBlTJHZq9sYceHIrfMsH3E7VO7x
	RQobf2oYDtihB+ZLoF/JWZO0MddCrPU+CZxjZHn/fhy0zKRZ80YACMegIeE5PFBwcOeh6CzquDb
	WeP3g=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr375080565e9.31.1798615633721;
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm364913875e9.1.2026.12.29.23.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:27:13 -0800 (PST)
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
Subject: [PATCH v2] clocksource/drivers/timer-sun4i: Recover a timer stopped at a count of 1
Date: Wed, 30 Dec 2026 08:26:38 +0100
Message-ID: <20261230072638.197381-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_232716_140777_D893CFCD 
X-CRM114-Status: GOOD (  20.91  )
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

The start after the one without effect works. So if the counter is at 1
after a stop, start and stop the timer once more.

Results on timer 2, as "dead after stops at 1":

                                before          after
  oneshot, shortest event       20825 of 20825  0 of 19091
  switch to periodic mode          16 of 27668  0 of 25083

Fixes: d21808328225 ("clocksource/drivers/timer-sun4i: Advertise a real minimum delta")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>

---

Notes:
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


