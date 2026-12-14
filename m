Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F28C60A380C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ST/dcOba;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Y9g9rf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=; b=ST/dcObaGzoX9Rcucq9dYm/NlZ
	25/wjfW1wJ8YDzSWNTSHvwypLgPdXNtrcNdQrOl76j0BuNGIh/8rXwb9g1SuutsB8rwV14aadS7s6
	spl6K6iueNnluWM7Auesgi7+19q+GtNtOSpLxxKcyMC/FpVZF9Uq9VwlmdFvDJvVYpP7xFswalQmN
	WOE3U+VV/qc1Het5g7IYvM1I3LyzUTnLK2sRZ9c4Mj6yB3IZq/W9zCvWczxvXd/iy67qoailhfvu9
	13tcnCFoBEle7JrhOXRmiDXfkRN/G3/XQTId/n6JLu5EEnPaNKRPZXg4+JMs5ElAhk8g+fZCk5SSK
	SUYqsaug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvd7-000000060ix-3PNZ;
	Mon, 14 Dec 2026 02:17:33 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvd2-000000060gH-0TuW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:31 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4a77761ff8aso1864133fac.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214646; x=1797819446; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=h6Y9g9rfw4IOSlmKCPYVTv+WZSJ81q5R79NxhYqJDsDeejVc5/ITXb4qPcqcQN4WTI
         Z9FFr6fieX7at8YpdDLryeg4MlPrHy0AYFuped79/0AZyhkLe9zHsb1/LjTNuWHJZCsG
         V8mCg2sQsq2ySZY9/M670XIWxoGglK50/Wkp4kZo15Hk3kXd7PDpzG0sAEtE/ReXjmv7
         BP5Scp+cOzKYttXo3zdF5gcMamgQIe8v0ER+OGFWxMcsyci8UaRm6w13m7LqQfCIpnvu
         S8Nlq/52Tyjl7GCu3W2TuYaj5j0HWVhi8Z0Me1wi/ZhFp3dEiEVjkxtPQ34rIr7nOh+4
         BrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214646; x=1797819446;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=QwTV15DZXoCHM+uidZ2CKr6D9UvgBRTm2YaLXpCltkaHYIw5cI79wrFpl82lhET6t/
         I5BQ6ac09/brvxUxbTGK3BBugOqRrG+s4k51JCeMgQyDEgXJ0kKl2FIn5zLI8tMduDkt
         ijG22e5j7JYbNHbsAjhQYUPFzUk4+WaFFCQxs3CJZmE/3FOrpOowxzaTu/94Yxvm6coS
         jQj8h+LRyfgzAho94Dw7jjfadqEP2MKfKT791uQ/UJRon4PJ8ZWBpOOBU0rOPbz5RYO8
         SpYaA8LyPiOgU2scmCEWVXiK5EbIOk/R5oqO7hV9zX/c0Z67WXppAVE6yH5w7LIZaPZS
         mb3g==
X-Forwarded-Encrypted: i=1; AL+hErFOlTeMxl16e1EcEiHs7c2Ry+Aib43iQ3OV+7rQPupYddJTvVEdVamhla3rCIXuja1CSxPxtwW1sHkdFm9Fw0Iv@lists.infradead.org
X-Gm-Message-State: APuU4Z+k6jKIOEJSoy3XdEBLWFCp+7P9XsG7fiIRZQPEec2Rf0+bcUyK
	U/UkBgyJ/uIWi1dx5wbqcG+1uGqlxRjKUjs85IHMF8e0DzS3t98oljHk
X-Gm-Gg: AZFdTZef3mvN2TCslpvpeYSIKHIpA07Xe2KiU+JWKm0L0+4RISgYnRiKowEKVOxNb4J
	btoMtwJDdwcEU8AxpIIWe5Vrq8PM2VaMqSGCrjQBuaL39bTkb07weYlxJl4sfCbMKBQ/ZBDvCJh
	ou5qK4fZlvaqOwl6qpjRKy1iPHLcV26BmalOKDEdPx8yUVEjtnsLpz4taWLNwNNsmK7acU3ee9p
	nzfWSIJlcvmOOFb1fKN6QerWKLxcUmPgLa4jyX2VjLQHb64bwccLUatPrkbGjD4AXma7RAIr3uk
	xXCP79OJKHrFX4YVbvYmTwqKgvIJwx0wkLe+Xzipq5sMmQtQ2WR1DMhcFt5Zqn/QFINX2PJWArw
	IhVYEro++OVlIcKcjEizRc/2Ol60DC8x7u09l0NBCXtj/CAgajvf7SDVQjjQInAh9uz5fEddH6l
	2/83EcN4+7XCkzRqiVbIzOmCrMQw+sq3dmwME2UVQtEA7rXGtknItXtVvJbJTbVSuUvUUfNxPM4
	hDF8HbjswHyBa5Wnd/3vMtH8Wh4n038I801fyhNZ2GxekrxNGYsZS3/UVK4CaK0A7PsBI4xb5iC
	hQHgWz9t3Pcz8Hk9uA9KGBYPDnz1vKE18PEj1vm6TQi6vp7FwT8B3hJm4dxZnUjTChkPLStIbZR
	Byb+afg3MuwRVuq5o/a//tlDAtiGLrQKGUog2hYpWUD1BxAjrpEzwvl1cgH4f7z8mlfIhhfroT8
	mXEMuxItxM+mtWAb/1LH2XbiKmmQ4N6M1MQR/j+znIfKmuPERtA1Ak8XxHruyERrSwFBVEr/Rlh
	/k=
X-Received: by 2002:a05:6870:c0e:b0:4ad:6c6d:ce63 with SMTP id 586e51a60fabf-4fef2f62153mr5050780fac.31.1797214646423;
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 00/19] clk: send abort notifications when a parent
 change is vetoed
Date: Sun, 13 Dec 2026 19:16:59 -0700
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwQ7CIAwG4FcxnK3STpfNk+9hPADrHOqYAVw0Z
 u8u6EFPxoTLT9sv/0ME9paD2MwewvNogx1cCsV8Jkyn3IHBNikLklSiJIRw1b2NYM4nuCjPLoL
 Sg48wIuiaClKmKpoGRQIunlt7e+G7/Tun6yObmMW8oVVg0F450+WvhC4z7PgW87izIQ7+/io3Y
 mb+6pEeAtVFiRVWRK3ZHnplzwsz9CL3GOlDEcqfFIGEdUtcyRJX9Qq/qWmanlwo1UVAAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Peter De Schrijver <pdeschrijver@nvidia.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181728_166538_727FC61F 
X-CRM114-Status: GOOD (  20.73  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (19):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                       | 322 ++++++++++++++-----
 drivers/clk/clk_test.c                  | 539 ++++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c          |  23 +-
 drivers/clk/mediatek/clk-mux.h          |   2 +
 drivers/clk/tegra/clk-device.c          |  28 +-
 drivers/clocksource/arm_global_timer.c  |  12 +-
 drivers/clocksource/timer-cadence-ttc.c |  36 +--
 drivers/hsi/controllers/omap_ssi.h      |   3 +
 drivers/hsi/controllers/omap_ssi_core.c |  32 +-
 drivers/i2c/busses/i2c-cadence.c        |  38 ++-
 drivers/i2c/busses/i2c-rk3x.c           |  17 +-
 drivers/memory/tegra/tegra20-emc.c      |  21 +-
 drivers/memory/tegra/tegra30-emc.c      |  20 +-
 drivers/soc/tegra/pmc.c                 |  14 +-
 drivers/tty/serial/xilinx_uartps.c      |  16 +
 include/linux/clk.h                     |  81 ++++-
 include/linux/notifier.h                |   2 +
 kernel/notifier.c                       |  38 ++-
 18 files changed, 999 insertions(+), 245 deletions(-)
---
base-commit: c36cf83b2e77757f40d2d15a37f93629c0c61971
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


