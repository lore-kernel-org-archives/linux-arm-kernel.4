Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A792606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XVk+//Mq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCR0S1mA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=; b=XVk+//MqA2otN+KfOUKRyW5UxZ
	1nXKfwnWJ+lGsAGPm4Abc4V9mp8yhImvUDHnyT8IMn2XeVrWyC8eC7pADLntY8aJy4ZGTzEGhdLEZ
	nS/q50pw4DdG3ipt550Tf1vDdiXd+Km16AZY6w8v2eSkN4T8f4Ue8BaJOgQ+AZwNcXvg6c9Sc4TSg
	lI/OgCx1nFC2XFL7SwKuHSOJZ/7owTtqK6w9jyIqvwoWNm33e7khqDN7QFiaov63dUgZpH6A0PrqV
	KgXmE8Vzf156rdDeLhqQ/13ISXC5LmdWtdsp7TVwUn7KKRpf4mZTg9MXylrzrAp+clq8fxwbnfwzz
	VLM4ujjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgj-00000008ASK-1BjU;
	Mon, 21 Dec 2026 13:44:29 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdge-00000008AQe-1raA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:27 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38aa42d64daso2982499eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860663; x=1798465463; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=;
        b=eCR0S1mAl4mLgCdlai/8K7WahgPg9aHZIA8dCgcBh8dEI6Hq3tUPW419EJneUMIT6K
         iULC2P6zYvmg2BRyOmH965KjaozAYqHMz2mXqM6gEoC2503dqVhHG+ldrtVb4B5VudOr
         fjUxoJvYQKKivcjMNIjxv4qqoHK10wUK+Q8I7iLvVGijDWLX2n7YsAcpDETUTnEg2q9P
         bbEpteoZHG5hIzyf555/VvhhUovzkAesb9jyP90SfFNCKhgOZz6rH5uslZG0radlzdcK
         1kRHCKbDU4TbO2LtOY5E+UnYD1qus3SVT7p7iltDe9ulTslXgUW7YxrwUz6MIzfLhtBL
         ySlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860663; x=1798465463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2U3ALYqbRg/MzgGBT9j3KUQ1a2fAapBSFKrZB9nUPnQ=;
        b=e19GEFM8t72/25SyStQ5nc2PqNVuN7Sp4p8TZ/FJ5nEpZkS7PRBt/2xgP33CviFxJa
         l0B7VZSJGRMsp90evYiVZomO+V6WnjZjskTG1Q3ctCSfA0WhKddsd17svbaN7zdsFRUL
         WTtXozgtG3XnYQAZIj2oDs9PaDYnV8gat7d3DBydS8UVWqfvYQJl/ZXR7zlerziv4lJG
         ylEIMiwwwCq27H64z7uWof+u6bCO2tsSHJTJeMZWL7MCLv+wf6DANI5um3EiOk8C25xH
         EdcElok/4GM3o6HlvIV2K9lGm2CjvJ7f7Sdxask88s0KuSqpm4j91BULOjdzBYvPEJLs
         Kgwg==
X-Forwarded-Encrypted: i=1; AL+hErEgMsHZC01TMqaSQNQpg5b7vql7mnGg0Gfu+b7eTPrmtzwjP/lyJ0i0CzFjhk6u13tfkTSCdQ5xI9dnP0Vj6OMP@lists.infradead.org
X-Gm-Message-State: AB4q+uHNe0WlzG/FywlLhf5btErKBrDt8scRryqwSt5+qhCS6eB64PqX
	sLzQEXXVz3q9dy6nqdlpJ6Pk05xmumUZifUmCkCxn7VvWrCmM2t/26as
X-Gm-Gg: AZFdTZfeJ2Sq1E6vHZlqZm2d6ej6iiQc3Rw7D3VNfuWKau8LZxexDs5qo/Difu73nBV
	TF+dEt+odJQweHi2/T05POZETlwYmjcJzveKEfuVkqHarh6T2BpKbWKkedqocu2XC22RLwa5Z9R
	Y+9VbaKaD72EsKRT3dCjTyt79lMPgrtTWO3GRSaBMwGYmdNMxri/an72VGWL9uq/Ms+P/itTasx
	8hh9ROwXgxKTLtkUcrJoHdpURvSuSmO1ru9RMz5NazELhrujw7OqwM+8K78BJw7KAUBem6TwdRV
	6GBHwaUCevGaibhmMc1c5jvEyp6k11F0k+HI9BI2njMtOM2nOu+O7tvWKxq6N5JKMzG5dQv/i4J
	sWJlVfOhmDbL5IMRqTSHx6Dj0JTMTNqmCtHPQlKu2bNfxHNHDiwQqD+8z2QNQIA7mmaxk7d9HUQ
	h4lXLJ1ob8I4n4Rij47L8QNJJ2yFtiLJQ3WWzPlEdhDjO9kJVqiW0rmWYJeMH1E+FL9pOH4gp0X
	RHImeLNJgc7hxE6mTj8qoFi3AeyOmpwQ/WS1iKfAexXLhaIKXK2A9EhIWFkJIgAtihNSHAjNO23
	GO5v6uRcKEldlXCtVyFZblDTLlJfYJQE2o58T/r/OFgyKwkMXi7dNBvV+ssLM6Q=
X-Received: by 2002:a05:7300:372c:b0:389:f2a8:c1d0 with SMTP id 5a478bee46e88-38a9d048cedmr9108307eec.23.1797860663341;
        Mon, 21 Dec 2026 05:44:23 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:22 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 00/18] clk: mediatek: Fix regressions and pre-existing bugs
Date: Mon, 21 Dec 2026 22:43:44 +0900
Message-ID: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054424_687717_4578C50B 
X-CRM114-Status: GOOD (  15.59  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When converting from _NR macros to ARRAY_SIZE() in previous series [1],
my oversight caused clock ID mismatches (similar to [2]) and premature
descriptor frees in several drivers. In addition, sashiko-bot reported
pre-existing bugs in the common helpers and SoC drivers.
This series fixes both.

This series splits the work into bug fixes (PATCH 1-17) and cleanup of
now-unused _NR definitions (PATCH 18):

PATCH 1,4: Fix my mistakes in common helpers
PATCH 2,3,5: Fix pre-existing bugs in common helpers
PATCH 6-11: Fix descriptor lifetime bugs in SoC drivers
PATCH 12-17: Fix onecell ID bugs in SoC drivers
PATCH 18: Drop unused _NR macros from dt-bindings

PATCH 12 and PATCH 13 are separated to ease backporting:
PATCH 12 fixes pre-existing missing MT2701 audsys clock IDs OOB,
and PATCH 13 fixes the new regressions introduced by the migration.

Some patches add dummy gates to the pll-only apmixedsys drivers,
generating extra regmaps, but I don't have a good way to avoid this.

Based on linux-next 20261215.

Part of this series was assisted by LLM.

Changes in v2:
- Gave up adding support for populate_children for pdev probe
  There were more things to consider than I had imagined.
  The struct being passed is different, OF_DYNAMIC, etc...
- Added MT7981, MT7986, MT7988, MT8167 lifetime bug fixes
- Completed the fix for MT8516 descriptor lifetime bugs [3]
- Squashed dt-bindings patches
- Picked up Tested-by tag from Ryan Brue [4]
- Drop "linux-next" subject prefix

Link to v1:
https://lore.kernel.org/all/20261129014745.3375923-1-akkun11.open@gmail.com/

[1] [PATCH v2 00/35] clk: mediatek: Migrate to common probe/remove helpers and fix memory leaks
https://lore.kernel.org/all/20261013151734.3177690-1-akkun11.open@gmail.com/T/
[2] [PATCH 0/6] clk: mediatek: Fix descriptor clock ID allocation
https://lore.kernel.org/all/20260921102522.1640072-1-akkun11.open@gmail.com/T/
[3] Re: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive (kernel test robot)
https://lore.kernel.org/all/20261207051001.H1yP06Ol-lkp@intel.com/
[4] Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration (Ryan Brue)
https://lore.kernel.org/all/f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com/

Akari Tsuyukusa (18):
  clk: mediatek: Skip common MMIO mapping for PLL-only controllers
  clk: mediatek: Fix NULL pointer dereference in pdev remove
  clk: mediatek: Drop unused shared_io flag
  clk: mediatek: Document populate_children limitation with pdev probe
  clk: mediatek: Fix MFG mux notifier use-after-free
  clk: mediatek: mt2701: Keep CPU mux descriptors alive
  clk: mediatek: mt7981: Keep mux parent arrays alive
  clk: mediatek: mt7986: Keep mux parent arrays alive
  clk: mediatek: mt7988: Keep mux parent arrays alive
  clk: mediatek: mt8167: Keep muxes descriptors alive
  clk: mediatek: mt8516: Keep clock descriptors and mux parent arrays
    alive
  clk: mediatek: Reserve missing MT2701 audsys clock IDs
  clk: mediatek: Fix MT2701 onecell IDs after common probe migration
  clk: mediatek: Fix MT6779 onecell IDs after common probe migration
  clk: mediatek: Fix MT6797 onecell IDs after common probe migration
  clk: mediatek: Fix MT8135 onecell IDs after common probe migration
  clk: mediatek: Fix MT8173 onecell IDs after common probe migration
  dt-bindings: clock: Drop unused _NR macros from MediaTek headers

 drivers/clk/mediatek/clk-mt2701-aud.c         |   2 +
 drivers/clk/mediatek/clk-mt2701.c             |  11 +-
 drivers/clk/mediatek/clk-mt6779.c             |  10 ++
 drivers/clk/mediatek/clk-mt6797.c             |  14 ++
 drivers/clk/mediatek/clk-mt7981-infracfg.c    |  15 +--
 drivers/clk/mediatek/clk-mt7981-topckgen.c    |  58 ++++----
 drivers/clk/mediatek/clk-mt7986-infracfg.c    |  10 +-
 drivers/clk/mediatek/clk-mt7986-topckgen.c    | 124 ++++++++++--------
 drivers/clk/mediatek/clk-mt7988-infracfg.c    |  37 +++---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c  |   7 +
 drivers/clk/mediatek/clk-mt8167.c             |   2 +-
 drivers/clk/mediatek/clk-mt8173-infracfg.c    |   1 +
 drivers/clk/mediatek/clk-mt8516.c             |  70 +++++-----
 drivers/clk/mediatek/clk-mtk.c                |  73 +++++++----
 drivers/clk/mediatek/clk-mtk.h                |   3 +-
 .../dt-bindings/clock/mediatek,mt6795-clk.h   |   7 -
 .../dt-bindings/clock/mediatek,mt7988-clk.h   |   4 -
 .../dt-bindings/clock/mediatek,mt8188-clk.h   |  29 ----
 .../dt-bindings/clock/mediatek,mt8365-clk.h   |  18 ---
 include/dt-bindings/clock/mt2701-clk.h        |  13 --
 include/dt-bindings/clock/mt2712-clk.h        |  12 --
 include/dt-bindings/clock/mt6765-clk.h        |   6 -
 include/dt-bindings/clock/mt6779-clk.h        |  11 --
 include/dt-bindings/clock/mt6797-clk.h        |   7 -
 include/dt-bindings/clock/mt7622-clk.h        |   8 --
 include/dt-bindings/clock/mt7629-clk.h        |   2 -
 include/dt-bindings/clock/mt8135-clk.h        |   4 -
 include/dt-bindings/clock/mt8167-clk.h        |   6 -
 include/dt-bindings/clock/mt8173-clk.h        |   8 --
 include/dt-bindings/clock/mt8183-clk.h        |  16 ---
 include/dt-bindings/clock/mt8186-clk.h        |  16 ---
 include/dt-bindings/clock/mt8192-clk.h        |  26 ----
 include/dt-bindings/clock/mt8195-clk.h        |  30 -----
 include/dt-bindings/clock/mt8516-clk.h        |   2 -
 34 files changed, 257 insertions(+), 405 deletions(-)

-- 
2.56.1


