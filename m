Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CBD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 01:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B/5qGcoN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQUmDT5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=; b=B/5qGcoNu5xqqzlI/eMqLRZpiD
	ldNyHRX5sm7rlVGsYBndrh5GrxvbsQ47S3+2kNmAA9L++Dd5hyaZ05r3z2JcdKBK7LVh0MyCvNO8e
	jjopFeAZAkJbHOsEvKfTFtihfnXFhgyIPyIQSHwZjnJoLIxNWZNpq+fV34j9WOdCbKawIy+lrkRjA
	OcUXq6mznZ5qLTcoZeGp1+aCyv7G51LUJStTVgzTIaUSKXJzZqSPJXJI31mekqhTeHADNrTRDcEqU
	RL3EcnD/y1LtLRNibPsK6nv3gCaLiL6VPEg3Tr4XGv/o4Sfmr6N1rDFrOD94JKuZMqTXwRTt4WMZ2
	xwg6r+GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgArz-0000000BuUj-2u4r;
	Wed, 23 Dec 2026 01:10:19 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgArv-0000000BuTL-4C3w
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 01:10:18 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-86667bee4d4so803476a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797988214; x=1798593014; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=;
        b=GQUmDT5k2OB21wyuvIXmicFjZMO7zA4cud5ek8mVgHUOHw9o7+5WtNYW3PnPinVemw
         REkJesvwCjp+/PA4Y8z9Jqph9uqalYQjxJZ4PsXtX1krHTumnaRZsXNzhWHdgAr7Jy02
         kqbD9VxZCO5n4iRu3li4hP48vyuup2jbC6/sVzwdYGk0/cBZ41RNC8Rnhn3PVPKyb5kI
         kxlbgEWCUUpyusUse5F1h2J7ZONws2jNjB4Iu0UAtx5cFKRvkv9XS8yKmukXfDiPRQ8K
         OQcSq/ILkSJ6GL+iFf9nqbbequsDbnWpmECgPGVrsjJ0YXFFw+w4/6n6F1EWHoOwjr4Q
         eqLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988214; x=1798593014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=;
        b=zkJn3VbdDbht+hgWlxAMhAjG38N3YAKklNwO7nEfhXoNf6CzQ8d6PmPgblFk7iy9Qy
         7Ttbyjuc/cZkKuexPd3C5EKzIDzJ6i5U+getYZs7VXP/25LkkPSd2D7S8REoAn0ZHd13
         KV17NJPPJpVDHtrzZzLYnuxhZaFKbIBu1c7WCsGKz4c/Y2xq+rOwPqgWIhok6dj7pMzw
         dedvijeQq+Fk+UZf1VS0SoKA1vcJtkoHXFKChurcNz6A7p9a/M34amJ8PgjcY3QAWpA0
         Ew0Yl7Xs0F+cT2Mkdn5Urx9/2nlxUiL7LFo25r3ZA/ElPMJcnDiBVTGIOKmYLRWp2nWQ
         PFkA==
X-Forwarded-Encrypted: i=1; AL+hErHnW07bXQMWP+abKAGgBfRgQnNX21c2RqY8TlcFvK+h0/jCHt02I8NpG0aXgTKKx42+L7pbMZipePcwpKKKACcF@lists.infradead.org
X-Gm-Message-State: AB4q+uEV5t1B8PsxZFg3V+oH7irY3b39wQT62aX1fwgrq5qbU3S2E1/q
	EPTxbtkGiPAT2LaA9yG/87UnWf/DHIf0w/kdqHanUlWL4XpFt+igf1Si
X-Gm-Gg: AZFdTZesbuxOG5IrQ/IEJfgZ7i5ps+m71WD/9C0dVQqhKb4yzQ50MRcQ7Gv35lRYXN4
	GNItAjNOxgfDD0G7GYbpYLn+oRuswKAOmapGLzgef0/o+StG1u/Yakv77h9x3rE52RR9wmmqk4A
	ZDxNBsciGXKvHh8lF+3T/JLl5EaKlUit1LYQ4BmY3fQDoYzbrqPvLsLw+lLNhvfm0L0ebnabbTS
	Ttzlgjs2amhMl2cJMKVyRaeUtnkcZAsmO8UCDjcLNNAvdX+ygxYD9AFWLXVLhp8vhfsZVj0TTay
	X25839BIn3AqlHrKuyyoHJMv24FAuURRAt9fpZ9Y9NUCQvTkrtxFdi2zTifGGPmcpc7s3hu16wl
	2zXhdoMImwmjPkXHH0wz+ffjSmOjSYXiSR++DZjA/6jX8cPxyBDhvQJiUWDHPnSSH8gDyk4s+jg
	TjA5xSAsLXUODDmy7I4ulM2pzpz8ARFHJNWJBeEvIDF/JguEkWYxd57GQLzjmc3PvaVvYHx4zA2
	ANK5nqpppJ/bpvCqCFDFXc+3+BEVlgDDLfQhNEbskqROMnRyHh6VwaznWaG/CyloynMqy2YmAIt
	SrDP8ZCGv0BdnfHXBZ127RblrNzllI45vQmCXgdtoD7PM3jOXsFPUpJC7/AxW4CCnWSV0Alw
X-Received: by 2002:a05:6830:4407:b0:866:67be:e167 with SMTP id 46e09a7af769-86683ff3995mr3185510a34.8.1797988214088;
        Tue, 22 Dec 2026 17:10:14 -0800 (PST)
Received: from blossom (97-117-2-174.slkc.qwest.net. [97.117.2.174])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm10299853a34.9.2026.12.22.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:10:13 -0800 (PST)
From: Michael Peterson <madmathmike@gmail.com>
X-Google-Original-From: Michael Peterson <MadMathMike@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Michael Peterson <MadMathMike@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: rockchip: inno-hdmi: add 82.58 and 93.24 MHz pre-pll configs
Date: Tue, 22 Dec 2026 17:52:21 -0700
Message-ID: <20261223010925.312258-1-MadMathMike@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_171016_037242_24D81ACC 
X-CRM114-Status: GOOD (  12.31  )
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

Some 12.3" 1920x720 bar displays advertise these preferred timings in
their EDID:

  1920x720@60: 93.24 MHz, htotal 2100, vtotal 740
  1680x720@60: 82.58 MHz, htotal 1860, vtotal 740

The RK3328 pre-pll only accepts pixel clocks listed in
pre_pll_cfg_table, so dw_hdmi_rockchip_mode_valid() rejects both modes
with MODE_NOCLOCK, and these displays fall back to a scaled 1920x1080.

Add 8-bit and 10-bit entries for both clocks. They reuse the divider
settings of the existing 94.5 MHz (8-bit) and 88.75 MHz (10-bit)
entries and use the fractional divider to reach the exact rate. That
puts the VCO at 1321.28, 1491.84, 2477.40 and 2797.20 MHz, inside the
range the existing entries already use. The resulting pixel and TMDS
clocks are within 0.1 Hz of the requested rates.

The RK3228 skips fractional entries, so it is not affected.

The table entries were derived with the help of an AI coding assistant:
it inferred the divider formula from
inno_hdmi_phy_rk3328_clk_recalc_rate(), verified it against the
existing table rows, and calculated the new fbdiv/fracdiv values. The
rows and resulting clocks were reviewed and tested by me.

Tested on a Libre Computer ROC-RK3328-CC with a 12.3" 1920x720 HDMI
display: 1920x720@60Hz and 1680x720@59.997Hz work at 8 bpc (TMDS clock
equal to the pixel clock). The 10-bit entries were calculated with the
same method but not tested on hardware.

If this is accepted, can this be marked for stable? I'd love to see 
this in 6.18 and 7.3, if possible.

Assisted-by: LLM
Signed-off-by: Michael Peterson <MadMathMike@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index c3d257a0f..9d51694a7 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -338,6 +338,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 78750000,  98437500,  1,  164, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{ 79500000,  79500000,  1,   53, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 79500000,  99375000,  1,  199, 2, 2, 2, 15, 0, 2,  2, 0,      0x0},
+	{ 82580000,  82580000,  1,   55, 0, 2, 2,  1, 0, 3,  4, 0,  0xda741},
+	{ 82580000, 103225000,  1,  103, 2, 1, 1, 15, 0, 1,  1, 0, 0x39999a},
 	{ 83500000,  83500000,  2,  167, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
 	{ 83500000, 104375000,  1,  104, 2, 1, 1, 15, 0, 1,  1, 0, 0x600000},
 	{ 85500000,  85500000,  1,   57, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
@@ -346,6 +348,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 85750000, 107187500,  1,  143, 0, 3, 3,  1, 3, 3,  4, 0,      0x0},
 	{ 88750000,  88750000,  3,  355, 0, 3, 3,  1, 2, 3,  4, 0,      0x0},
 	{ 88750000, 110937500,  1,  110, 2, 1, 1, 15, 0, 1,  1, 0, 0xf00000},
+	{ 93240000,  93240000,  1,   62, 0, 2, 2,  1, 0, 3,  4, 0, 0x28f5c3},
+	{ 93240000, 116550000,  1,  116, 2, 1, 1, 15, 0, 1,  1, 0, 0x8ccccd},
 	{ 94500000,  94500000,  1,   63, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 94500000, 118125000,  1,  197, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{101000000, 101000000,  1,  101, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
-- 
2.56.1


