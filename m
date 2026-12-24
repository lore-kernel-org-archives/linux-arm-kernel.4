Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F710606A6B7
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 06:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rzF69nKS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7WS/AAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hnp/y+y9KEw0F4P65jLQbVtua2VR/ildLtuGBPGxf04=; b=rzF69nKStiFXmtmjjfajlEe88Z
	FOEH5Ns82m1jnMDYms7N2t0tE9PioQQ+IDkndk4Xj/Fsq1XJhjGjS7bGkL37ZIQ/M9vEa8tMBprZx
	Enib8lKNuauM5ne2AThJ80FPwhl+YuTi2PnigqVo68+zXxUD9D/7BMzNdIhMtZkgf1S+LdzWm755P
	YOC4DaetPsdS9Lw/xowTGd3FvWkbBu1dbnyaVlp7VDDD1JJy61LOI99ihb6iDFwWQbnNIQn7kBbIr
	MeL2asVyhaGDSNm64L2tJzewhpIOFtasO7Izpo7tEasMpLKOlcdkNuuZIbsGXoLwmcArLa2fmbNb3
	FkHkiTHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgchd-0000000EaM3-03sy;
	Thu, 24 Dec 2026 06:53:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgchb-0000000EaLx-1ySe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 06:53:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D21246021C;
	Thu, 24 Dec 2026 06:53:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3419A1F000D9;
	Thu, 24 Dec 2026 06:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095206;
	bh=hnp/y+y9KEw0F4P65jLQbVtua2VR/ildLtuGBPGxf04=;
	h=From:Subject:Date:To:Cc;
	b=e7WS/AAxoP4E2RFzCHaygExjLRGlfWICBJOUmTzh7yyQf1a7HWD5/gl5tUZUhomRF
	 5yWnfykz8Aa01DxFUWaCF8rnA6MUWt2tLnyA0DxZ0TSq8ZTJhdRS4p/ztl8DBYnze3
	 yIDUi+QLNXoPmuYtA0yG5+u+lM23wk5JtxPH+1EQ9eILFt8OhH/rJkREAmu002V/tk
	 UeDarfFYtDQ5RHydxb3O3kkTKHWAP3SGdN6IaL6um0Wz5fZwaRx91f/nhe7xzZ5k6A
	 ZE4V7vwIx9PmVUVGjU/Gl18rhNEMrh4JGuuLsImAiBmAeWwatn2BKacCLNYBaTy+Zs
	 PkLqdqS2N7p9g==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH v2 0/3] clocksource/drivers: Start timers early on three
 Renesas ARM SoCs
Date: Thu, 24 Dec 2026 07:53:13 +0100
Message-Id: <20261224-arm-lazy-preempt-v2-0-7bb3620396e0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NSwqDMBCA4auEWTvFPDDoqvcoLgY7aqgvJhJqJ
 Xcv9QDd/ovvPyGyBI7QqBOEU4hhXaBRplDQjbQMjOEJjQJTmkob45Bkxok+B27CPG87auet83X
 fOVtBoWAT7sP7Ih9toWAMcV/luA5J/+ofLGnUWPuaqKSSPNv7i2Xh6bbKAG3O+Qtt+dAbsQAAA
 A==
X-Change-ID: 20261224-arm-lazy-preempt-1473479fc436
To: Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Merry Christmas!

Geert discovered the R-Mobile A1 boot hang in linux-next after commit
f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY"). As of this writing,
the commit is not yet upstream but is queued for mainline in
arm/for-next.

The boot hangs exposed by this change appear to be confined to
32-bit ARM platforms from Renesas.

Geert, could you test patch 1 on R-Mobile A1 with PROVE_LOCKING
enabled? CMT1 is in the always-on C5 domain and can provide the
tick before the TMU platform driver probes.

Bock-W and KZM9D also rely on timers that probe after the RCU
Tasks self-test. Patches 2 and 3 start those timers early. Tests
on both boards would be welcome.

Assisted by an LLM.

---
Changes in v2:
- Keep the R-Mobile A1 CMT1 fix unchanged.
- Start TMU0 early on R-Car M1A (Bock-W).
- Start the STI early on EMMA Mobile EV2 (KZM9D).
- Link to v1: https://patch.msgid.link/20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org

---
Linus Walleij (3):
      clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
      clocksource/drivers/sh_tmu: Start TMU0 early on R-Car M1A
      clocksource/drivers/em_sti: Start the system timer early on EMMA Mobile EV2

 drivers/clocksource/Kconfig  |   3 +-
 drivers/clocksource/em_sti.c | 140 ++++++++++++++------------------------
 drivers/clocksource/sh_cmt.c | 157 ++++++++++++++++++++++++++++++++-----------
 drivers/clocksource/sh_tmu.c | 151 ++++++++++++++++++++++++++++++++---------
 4 files changed, 288 insertions(+), 163 deletions(-)
---
base-commit: f9cff208a8a7337d5627f14b907f30e76a845aef
change-id: 20261224-arm-lazy-preempt-1473479fc436

Best regards,
--  
Linus Walleij <linusw@kernel.org>


