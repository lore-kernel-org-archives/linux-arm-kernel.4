Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA04606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yG7RArmw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EWZ4LrTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=; b=yG7RArmwa737j9iaAt2Wkyf53l
	D6Be3QassBX/NhaW2V6CLB7kCRICi4nO0dBygmKU9WJ06lTPhf7VHFmvi3DoY1IuqZWfbjllaNM5Z
	5K9pxtTZFe99aQHd4XQnIghGJhiolFUmJS14Y01/z/ZhEz5rYVsXUZ/oKL8CPuA9gTO128NQLalbm
	/2TbYxJe9G87gQmD1zu4qVUy62Du85pCXm+58kc2JKeQU1SglK3D0+udzJ+6bwQdaT/LwCBgQYybf
	Iy4Tzf4GXYDP8H1BdoQ79G/+QEgPvNoiRWFp2f3yhTLQOisRjJcd+xHcNKfEUgPnQgloozo7cWoMx
	/zAhgsbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2DD-00000006W1j-08j0;
	Wed, 30 Dec 2026 22:32:03 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C7-00000006Uox-0gh2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:30:57 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4507760f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669853; x=1799274653; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=EWZ4LrTvDb+39H2XpV+FyuIyACUII8XKACF9VIb1sBNcpKM8wnr7PAx5KXqsOfzkHP
         TobQyxbGR4tdmpPSD5r7lGZQpd6KsTSVMqSTw4OsqEagqlIyY0bpuYW54eQZJ8Vy38KY
         KfyMni6shCWT+u2n8dULnpu9z2x1Cx/KKiGuxOI02cx/IBAHQYB97fTN9aRF+ZGZmyLT
         Wh4kSDPnVFlFTXB5ZwtX+zziPo+LH65EmzPz7ve8e4U8qqvYcv/JOC+vuCjP6QQ513EO
         5qo24nlFQnPtGH70uMFHbhrphJ7ttNnWNI1iXk0ZmDsPPxmYH7rRrBsEbK6O/8BS5rhU
         m4CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669853; x=1799274653;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=aIcnd3aAWLuRBpMzcP0OOvVaIpqz5uBNewk2V9F9NG+Oa+ASrM2qvdYDOGKSGBf0E9
         XEes6+OMiv4MSlvj44k2OtphgZhOutgKrWMl63qJfYHQu64Dgxvg1J56HbczbgndjWvG
         fAcfnqOloaT/ML5bA8dCk9ut+LHPIxKi7spmlv0yki2W4Rg6fW5mpQu9feXtSDBUxk/+
         6aOBYSkXT9/6CpUeDSBLxxwJPde0/ZE+k3KuO+LX3SANA/fOtYV3lO2hkDLMRtzXXGGT
         1Ussg/3gMJkArZAMAclUG7y/3+1BWKCPIXIpq0ASUFZpWyQmpyIz5D413vLFcr938wwE
         QjZg==
X-Forwarded-Encrypted: i=1; AL+hErFZKtfU4Juj30zXfx5tT9DR2DLL6o06lWgw2QjCgIqFZNd6WAHS7GsPBQo6A5ciYnenik6leinRCh9xLoo1mcec@lists.infradead.org
X-Gm-Message-State: AB4q+uGECXVvJHhLqRWRlfYi9de36+aIKYfvgevIXnMSkCz065w1oDSw
	lUsfySsD1z/wgm4mPpq9+a2XG/iwAo4qgdPs9zWpKJFCX3/oB0SvRw3HtWD1Zkhrs8w=
X-Gm-Gg: AZFdTZeavCyViWA+SEtaDzayklYfswf6Fy56XW2Gay0vfNa9WcCDe4fhLYWa9RBFuu1
	WjKR2lrpPkgWxDpDe3GLJQVEaWSCF0BF4HxO7tcDV1HnpvUWYvRXGvGB5+ThzimjOO3y2VF5IwL
	gmaDFbV37sTeCXeMTfk0WApX6T5aWm1pGiuWjigMLizELdA8F3buxK2JxxFEJb43kstxdmc/JlU
	Wca+GDphtOGBPSy6cp+bidPXfrMjgHgNXOobj8lLSxmreraUM4eqmPW4g2A+oeVZ4uEHyOFxeS5
	Hjjmp4UGJ2z1AZEdm2+hyZlLtbM586ggllEXFEHMSnFKdk6wwR40mt9gg3xUFu7sR/TxKaqppyd
	vei9qy74SSZxP7IcdeBBulijsSvKGiulfrjcWb8KCAGIJMErsEbRbSz0yW4SWLbF9Nx51lmB+yL
	hGr76MWfOal8V/ReaOinPOzI/q1PwXLRmlmGd/hj1tVM7U32nl3HQET4vufJPtmigj8g18NpU5q
	11uoDFU8z7ce0kgvPn9teTSTzMjxkrAMeZhKydqM3HmSEgqDCEO207uKeT4T1QnkTJBrgt/iHxq
	1tePISOF2n75Za6FW+USpUSoZSxVawGSLqr1a2YlJfKrNMe8QFRz28ESbGLDTf7CnePtqQ==
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id ffacd0b85a97d-4f00e1d50eamr43582226f8f.46.1798669853103;
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm53498252f8f.10.2026.12.30.14.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:51 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH v2 00/15] clk: core rate propagation fixes
Date: Wed, 30 Dec 2026 23:30:35 +0100
Message-Id: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6toYOoODKexgW7TiVUaSkBSIh3
 N2CB3D58r6fRQTyTEFckkV4mjiw6yLAIRHY6O5Bku+RBaRwUqBKie1LIlrpd2n5M/ZBVgSlrTI
 wCChitfcUzT57q38cRvMkHLatLdFwGJyf999Jbbk/F5OSqcywUIVOc322+dXouWXj6YjuLep1X
 b/8wu7szQAAAA==
X-Change-ID: 20261218-clk-ccf-range-fixups-9e28f932bc2c
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4343; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=XOAAbL3mjCQwoXDBiVOLlHnbfCTvwTW5hUp0WN1ALFE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLtUvpeWtER88U/Tn1YeevBYYMpXwSn/2pfeGrNg
 fZlpkFGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIXDXDX/HZpx4uLPvS+87m
 sKP0mXKp+8Jb3CQ6vvHoyb5SzLYxkmdkOHZjNdeX6rms8dKHahznvMt11vheLcl3OPzj2eAw1W0
 72QE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143055_278377_A5CECE72 
X-CRM114-Status: GOOD (  23.08  )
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes problems in the clk core that I found while working on
the rate propagation topic discussed in [1], [2] and [3], or that the
review of v1 brought up. It does not change how rates propagate. The goal
is to have a core that behaves correctly before more is built on it.

The core assumes that a clock with CLK_SET_RATE_PARENT and no
determine_rate() runs at the rate of its parent. This series relies on it
more than before, but a few drivers did not respect it. They are fixed
here, and the core now gives a warning for such clocks. I only searched
the sources for them, so other platforms may still show the warning.

Things to be aware of:
- clk_set_rate() and clk_set_rate_range() can now return errors that were
  silent: a range that cannot be respected, a rate that cannot be rounded,
  or a parent switch that the hardware refuses. In the last case, the rest
  of the rate change is still applied.
- clk_get_rate() can now return 0, for unknown, when a clock cannot be
  resumed to read its rate. Before, it was a guess based on the parent.
- A clock can still keep a parent that is unregistered, for example if the
  clock is protected. This only gets a warning for now. How to handle it
  properly is a separate topic.

Tests:
- KUnits.
- Runs on Libre Computer AML-S905X-CC V2 and Khadas VIM3.
- The mtmips and Rockchip changes are compile tested only. Tests on
  these platforms are welcome.

[1]: https://lore.kernel.org/r/20260327-clk-scaling-v8-0-86cd0aba3c5f@redhat.com
[2]: https://lore.kernel.org/r/20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com
[3]: https://lore.kernel.org/r/1jtsmch5id.fsf@starbuckisacylon.baylibre.com

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Changes in v2:
- New patches 1, 2, 3, 7 and 15 reviewing sashiko feedback.
- Patch 4: add Fixes tag. Check the clk pointers in the tests.
- Patches 5 and 6: split from a single patch.
- Patch 5: clarify the req_rate description (Miquel).
- Patch 6: do not record a request on a clock that another consumer
  protects. Fix a use-after-free in a test.
- Patch 9: correct a Fixes tag, document a limit of ABORT_RATE_CHANGE.
- Patch 12: report the real rate when the PLL does not change.
- Patch 13: add Fixes tags.
- Patch 14: correct the recalc_rate() description (Miquel).
- Add stable or noautosel tags to the fixes (Miquel).
- Collect Reviewed-by tags.
- Link to v1: https://patch.msgid.link/20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com

---
Jerome Brunet (15):
      clk: unlink the registered clk from the consumers in clk_unregister()
      clk: report a rate of 0 when a clock cannot be resumed
      clk: return the rounding error from clk_set_rate()
      clk: apply the range of pass-through clocks in clk_set_rate()
      clk: do not take the current rate as a request
      clk: only record the rate requests of the consumers
      clk: do not follow a reparented clock in clk_change_rate()
      clk: use __clk_set_parent() to switch parents in clk_change_rate()
      clk: report a refused parent switch from clk_set_rate()
      clk: move the protection a clock carries when it is reparented
      clk: ralink: mtmips: drop the recalc_rate() of peripheral clocks
      clk: rockchip: cpu: add determine_rate() to the cpu clock
      clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
      clk: warn about pass-through clocks with recalc_rate()
      clk: warn when a child keeps its unregistered parent

 Documentation/driver-api/clk.rst   |   7 +
 drivers/clk/clk.c                  | 313 ++++++++++++++++++++++------------
 drivers/clk/clk_test.c             | 340 +++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/g12a.c           |   2 +-
 drivers/clk/meson/gxbb.c           |   2 +-
 drivers/clk/meson/s4-peripherals.c |   1 -
 drivers/clk/ralink/clk-mtmips.c    |  10 +-
 drivers/clk/rockchip/clk-cpu.c     |  21 +++
 include/linux/clk-provider.h       |   5 +-
 include/linux/clk.h                |   4 +-
 10 files changed, 584 insertions(+), 121 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261218-clk-ccf-range-fixups-9e28f932bc2c

Best regards,
--  
Jerome


