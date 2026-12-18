Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23576606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FKULeGvt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VvkKwaTP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=; b=FKULeGvthsXhbCJGT+piq+ZGy9
	mbm6/NfWKoX90w/DIFPupBLWnAoUvhBoptvrLg2rrF3EZC6NyVamWoCuPQkXD91SJxzh2ug/waUsp
	045pNe8X0BngZDWzMBFYQ5EGeId1J7h9qxmpZWNF/BcCFFVr5visBdPJ13ENoXxIGN6h22OTbTVcv
	YDEklqv3MXCgYvlEF1Ze1fzBFpHRnzR0DmNGG/q17oDoAAEauq3tuLoeXZGs5QoDoazgO2jjo/V+2
	bu1ovn6xuGUkN5NDDXVXVj8rlOmGHhpWsR+TGBlJVT2Da/OXrIgYMZccPV4HF6o9r77aH6GL8srRA
	A9VyuJLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGj-00000003TBj-07fY;
	Fri, 18 Dec 2026 19:05:29 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGc-00000003T7b-1RlY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:28 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so555120f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620720; x=1798225520; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=;
        b=VvkKwaTP8wcjvkD/KLaxouovb8+U1Q6yuIoWRsaMaLBZJDOf4r/OMcpT5+WaMEIB97
         kbpunW6sf2KRBz6FGnnvfJnBOp/zBzf6rZjg3L69L0vM9ZnCEYsC1t6gFcJZRcQN1ckn
         kCF8IPqBdmyBpvKP0aWZZ6Y1WZEvt2BEcCLtiYczxsPCvV0SfbUZehfco2qFUhvFXFVr
         ZVL4KZO1uQ/EUpRAgRXO6OYH3Ds52nAriYT/NuBDv1/s9L2bz5BF9yitzfUV5i7gVlxb
         9SiO7Kb0dZmh8lPk3O3EqTq+VOq2jHryHoogUG+4ljQmNPxZmPR6devQ8CSM/zHyhQ2z
         SQCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620720; x=1798225520;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sw7Ziz8fmnW0g5UeguqvyP4mY42QTDcvuBdRthaLO98=;
        b=lj/A8xF1PP8732TWc/tlrbplAPksRFcwelE6Da54v5b3qPxyHbQ0Z44CJBzkDlBKQH
         aGiUkiryi3cRF6N1dzQ3TzhacM9orJqGR0eRnybahnGVsGZQDyASnM0yhkmxWoev7Ulr
         jmhh0k5kCEqdg06cSKd2UHwQkhYFNUsDEViYPM1wZIvkzGwoGZnZPTTkvTqwmZuAYIXL
         H9eLlLB/lXyxs/Yn7T7xmoeO9wAaxZ+yv6GsgHPj9DQmqum4lcSmYva+EB/9ESZXVgpq
         mOFc7OZ0x65E4/dLyPqrcgjNDkNVYI4yx2A5cR3fdo6mt8Aglc+jH3kl/TcIT5Nc9bSd
         g8AQ==
X-Forwarded-Encrypted: i=1; AL+hErHHriWSt2+OfxNolpHUgqSmaokxNOOwZni1qb9uG7bdn10Ac4mreyNV0jPKqi8In9sbHRes0TX+pElZOPdwSShh@lists.infradead.org
X-Gm-Message-State: AB4q+uEE/bDDcWAwiRxi0SmfoQL81sRGep0XGmKvWi/qgFW5KGUDuC8t
	lseC8bJEWHs0nsLh0O3QaMc1r/d5HfI4B4U860dX7DlaEbEna5k4dYzx1rMjrtugBgg=
X-Gm-Gg: AZFdTZdtMTjr+vC+2Wmv6BwEnG+UuEbiP+QO3SeDIzBYRJCKMoFQGKRHFcf5MeXJ3AH
	bLjmV/VZzRNPH8yQf50usjmHFSMT43EFDbKiJKPhjGujyjlcqdS/JlfrOK3SuiGdyG49ka1wIL/
	gB0q3u69flFxV6/s+7xZMpd/K4V9hbw/bOViSgHOviamsQ+Aw8AE/nu1og9bTriJ/Id7g86pPtH
	KEqYM5Zr+MjlvEu7mnRGV4F+Keg98UNfaxxPks0P2wBAL1fm3RAwdffULNksIzY/Vk+/H9gdnup
	fwoUSPGE0ZJFO4mJPSuUzLySdYfIWnD/YLOZMHmDatV2ZagJ/gJ+PgyOAp5ovBT/K1aQH8jD+rq
	Xh68JleFBwa9dW8ShaUBUdXg4DsGny+a7NL56uL2iiD2b94Oc11gHXI4RrckHNYj7Q2OddiBvVX
	LwgCx8erkVdGcB65HuYS2C/tgDvTjj3LRlYTR9m/GAixiQ4Gz46iVf8ksEaEBYKlI1stMe1qMW6
	xCbyjVL1djM9iFoi+RuhvHzID3iRjN0R/BrpgoksY73IlgN+1qELt8nTyKOxrwtKe3bI1PodqjH
	TTI/d5cXYT6np1ytvLXvP2FIZbsFFmEVh3c9MW8wLfvFKjLR+vNlbrUMIdydcrGsejfxQA==
X-Received: by 2002:a05:6000:1ac5:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4ec1d6a63cfmr12195897f8f.43.1797620719628;
        Fri, 18 Dec 2026 11:05:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm11135025f8f.6.2026.12.18.11.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:18 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/9] clk: core rate propagation fixes
Date: Fri, 18 Dec 2026 20:05:06 +0100
Message-Id: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAwAvyI5G+hGEPUrpQc3ZjW1WNmoCOLf3
 drjMMwcYBJVDJrsgCibmn6nBC7PgId26gW1Swz0oNKRq5A/IzIHjLcMuq+zYS1Uhbogz8SQ0jl
 KMvf2+fqzrf4tvPxecJ4X71r6sngAAAA=
X-Change-ID: 20261218-clk-ccf-range-fixups-9e28f932bc2c
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3771; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gqJv9fddY4wNsooxOtdOthuK2Htf1XC/QcTVlGwANE8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqzc8kHpuxeXXOEMpZufGNGGc/U+zTDkYGof2l0/yiK
 rLbU8o6SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJEWLUaGaR/WrNvRGLDsn94b
 jeCC5Pze+WWO7wT5Gc8p3osJmla6h+F/+Urj/3d4Wl74Mz4Wt1nw8PfXR4b9gvPyjl/X335/mdl
 tJgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110522_428848_B9D4BF85 
X-CRM114-Status: GOOD (  19.98  )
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
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes problems in the clk core that I found while working
on the rate propagation topic discussed in [1], [2] and [3]. It does not
change how rates propagate. The fixes stand on their own, and the core
has to behave correctly here before more can be built on it.

Patches 1 to 5 are the core fixes:
- The range of a pass-through clock is ignored by clk_set_rate(), while
  clk_round_rate() applies it.
- req_rate does not always hold a rate that a consumer requested, so a
  range change can move a clock to a stale rate.
- clk_change_rate() has its own copy of the parent switch, with no
  error handling.
- A parent switch that the hardware refuses during a rate change is not
  reported, and the notifiers get POST_RATE_CHANGE for it.
- The rate protection of a clock does not follow it when
  clk_hw_reparent() or orphan adoption moves it.

Patch 1 relies on the framework handling a clock without
determine_rate() as one that runs at the rate of its parent. A clock
with recalc_rate() does not guarantee this. Patch 9 adds a warning for
such a clock when it also has CLK_SET_RATE_PARENT, and documents the
rule. Patches 6 to 8 first fix the clocks I found in that situation:
mtmips, the Rockchip cpu clock and the Amlogic vid_pll_div.

Behaviour changes to be aware of:
- clk_set_rate() and clk_set_rate_range() can now return -EINVAL on a
  pass-through clock when the clock that rounds the rate cannot stay in
  the range. Before, the range was silently violated.
- clk_set_rate() now returns the error of a refused parent switch. The
  rest of the rate change is still applied.
- The search for clocks that trigger the new warning was done on the
  sources. Other platforms may still show it.

Patches 3, 4 and 5 have a Fixes tag. Patches 1 and 2 have none: the
problems come from several changes over time, and the fixes depend on
recent code, so a backport would be difficult.

Tests:
- KUnits and actual run on Libre Computer AML-S905X-CC V2 and Khadas VIM3.
- The mtmips and Rockchip patches are compile tested only. Tests on
  these platforms are welcome.

[1]: https://lore.kernel.org/r/20260327-clk-scaling-v8-0-86cd0aba3c5f@redhat.com
[2]: https://lore.kernel.org/r/20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com
[3]: https://lore.kernel.org/r/1jtsmch5id.fsf@starbuckisacylon.baylibre.com

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (9):
      clk: apply the range of pass-through clocks in clk_set_rate()
      clk: only set req_rate when a consumer asks for a rate
      clk: use __clk_set_parent() to switch parents in clk_change_rate()
      clk: report a refused parent switch from clk_set_rate()
      clk: move the protection a clock carries when it is reparented
      clk: ralink: mtmips: drop the recalc_rate() of peripheral clocks
      clk: rockchip: cpu: add determine_rate() to the cpu clock
      clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
      clk: warn about pass-through clocks with recalc_rate()

 Documentation/driver-api/clk.rst   |   7 +
 drivers/clk/clk.c                  | 256 ++++++++++++++++++++------------
 drivers/clk/clk_test.c             | 289 +++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/g12a.c           |   2 +-
 drivers/clk/meson/gxbb.c           |   2 +-
 drivers/clk/meson/s4-peripherals.c |   1 -
 drivers/clk/ralink/clk-mtmips.c    |  10 +-
 drivers/clk/rockchip/clk-cpu.c     |   6 +
 8 files changed, 471 insertions(+), 102 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261218-clk-ccf-range-fixups-9e28f932bc2c

Best regards,
--  
Jerome


