Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B97C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zmed9NkO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGFjfToK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=; b=Zmed9NkO44qAMtJSKogXBZU6Mo
	CUibF7YTRcScoWgrjT/gT9sG2+x1I3Y+QlEh2V0KH9tUZ9leM/iJwqcQWJl8GWrFPnnj2fopcly5N
	zb7/DqYnS10VxlIXXoChmRlEx+cSYQiq3rPdosf2XKfsoHBGvKp21IE/NKKWVtig5QXF7D49HMCUT
	H8NeMXBrjtpvYuL4ASfjZuxIMcXzLw8LYndv9SeQYtxURUakHvXnfTfl7Ir5lccBDvgkjP6737K6Z
	mEY6rOZiIll25qs1umua//BU3+q3QR7tXWZmWDjrD8j9CdbkWb1rt//sub2M8Cb+uejQ77rpJtzcC
	1eZ8dA9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQP-0000000HENQ-0esm;
	Sat, 26 Dec 2026 08:46:49 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQM-0000000HEMH-0Toa
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:46:47 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1444964f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274803; x=1798879603; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=CGFjfToKv7sX7V5ch0QPEAmoBFWeSu5SLysA1oQ+s+Ms6R5QUP5lH8hdouk9Vf3nf9
         3CPGZx82tt76NTAetXQGckfKj/r5+YBHg01R7IaoPMiVUDu/F8PFQ+lEkWVaX+WwHW7O
         wk5dG3/J2RuYZaeAQdIOwTAxsBqfTtTWhynSqSWiARfv6moBROqpH/2ZtsarvQmsrzF6
         aj99wEHFLphrj/AZYyys+8l5pGG+1hF8Ju5422urFFLhokkOi7wHgYgnOXojzd6zs/NQ
         VDMeEWwtaJ7UlHTtTnMGCMVLUS+QYh02wdF7nLXEJ4lWyJlF6LVO3lsUQMb+ppBmNnFf
         o0Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274803; x=1798879603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vlh0FxonJ9NC1KxVBdm0r3FtTYlJgYJSsvSEmzgIcfM=;
        b=fCRycXzfqaqy5xQYKtNv6ZL6NBllLN2bVFtKrNWKNqJ2G+oZ91An7G7xIfLqYDalAe
         joRUhLl1nR/nr3n/gj7yUM0n7atNr1cKpvV5BvrRWdA8f6M3r8EUJqZj70ptx39ln5Ft
         1WwNBM4GKty5dcQWbsrXK50SUmgWKUBnRGgJne2EK7gVpyoKu9TgeVS8ypnhmYrUVmmN
         Uc7zd0Ld9vwldV/dOYWl8o3D5wOeYhr0LqMM3bwRhd4LWWZ1SDijI5nnszxRlTYSKCW9
         Bc3yvlS2x4g/XUqCMsLNFliiAQ00VTea/bBjzsoHLOoxgZD4F37Pmq+ENWlMT25osKT9
         SrbQ==
X-Forwarded-Encrypted: i=1; AL+hErEv5iYcLbEAC2+LK/VifU5tP2hCd0usXhO8ReiaYhdH1kyHZr/QZF5ZPxZm+wVsGy5wseb58z4WMmQC/pi1/Fyi@lists.infradead.org
X-Gm-Message-State: AB4q+uH+AS786uaC1vu65ouJbOW7SVgp8fIMgwj51iTu+5l/aP6+HX2M
	LX640hbrwNgMgC5l7yyDlc5ZxVcbW4gxyOTQ8EwOV4IKM5OpuvuVyaY3
X-Gm-Gg: AZFdTZfM2IwBrei3rNvQHWfjg7pmfj0NPDg7rljpQoBw55tt//YdcbMjeSULTirOmo/
	11J4RCrjB+VPtc2rujP2/lOQFg2tF5atQtkn2o7DaXNJJL+ePWi4zAK3pfFqDbN2VSveFCN0ctr
	6P+Nl/86Qz8o8ac7ZRUfHxMCLKtcSOPEhLjIi9M/RlIy5Db8aQ7n/NJR/lSqlqDM4D+8rLaVPfe
	rAG4zAew7k9YO7C5f1BqGqlRYrItnVZ1+yhVKhryoRnf8xjqI0C/EOKeHwm8zm80Uk/2Ubkstpx
	0v4S7oDpGt6wvjWJtQcyh5Pz63K8KibpxPRzQjAHKpLUN8FAKhEw06V5VqMysh5I7RPgQDqTZGj
	4zJRh4f0SnWQDBMFYwZuSKfio9oK51EX33rpJGdP0Ncs8+2b+GgOPYG2FLc8PCqwF13sJoqgASl
	cOJVMRwlBwUDuc4rG3MsrBAcQ1rLKVRVEQe/fhx6ulwGefkNJiL1AjlXxaXgQrh2DEfUGc4I8CU
	WaGzbv18QRZQvsQVXupRl7M1/qZt/OyzgmBqh6ZSYK8cMYjvaLxbnQd1ax90ar+u9gGmmMi8JJj
	7DNi96AbRtZA7Gk7L3DbmBimz448Gcfv9J4YKBRL4sZ53aE5waGNGScCe5FEfwqQEJZxEkaP
X-Received: by 2002:a05:6000:3104:b0:4f1:44bf:fa8e with SMTP id ffacd0b85a97d-4f144bffce3mr15470451f8f.18.1798274803073;
        Sat, 26 Dec 2026 00:46:43 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 26 Dec 2026 09:46:37 +0100
Message-ID: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_004646_531825_D039CD2F 
X-CRM114-Status: GOOD (  14.41  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch prepares the clock driver. It has no notifiers for the
Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the CPUs run
from it. The patch moves cpux to PLL_PERI(1X) during the change and
locks the PLL again, as the T113 user manual asks. The OPP table must
not be applied without it.

Changes in v3:
- clk: the D1 and D1s already change PLL_CPUX today. Fix the commit
  message and add the Fixes tag [Sashiko]
- dts: the T113-S3 boards in mainline all use 0.88 V, fix the commit
  message
- No code changes.

The Sashiko review of v2 had two more remarks on the first patch. I
left both as they are, because all the sunxi-ng drivers with these
notifiers work the same way:
- the return value of the notifier registration is not checked.
- the clocks are available before the notifiers are registered.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors. Not tested on a D1.

Link to v2: https://lore.kernel.org/all/20261219171015.1332043-1-angelo.compagnucci@gmail.com/
Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0


