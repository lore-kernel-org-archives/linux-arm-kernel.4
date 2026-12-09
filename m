Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C19606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0g8A3lQb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aq9agcnp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=; b=0g8A3lQbmawiQRyKRXKqkqLfT7
	GsZT42qsU+za6BgomBmLoToOnYw4Oib1CRGF9ZGRmbGbvXqPvCfqkjdpflY7qWVN9lUKPnhUrLd8E
	lWzr+CYBkgTRwDtHCtc28tTDxaHwX+E/PbyMUraj3tST5iW6vi7pEcEiCZCaZ5rdEh7a2CjLbQNOJ
	unOVTOTXVhK5Xm0brpsMrP6nswI+aELtm8MvmMkY+mWCScnC9am57G6C0re3WcnEjOPEH3YsUne/G
	JumTIkel8b8nF5K4cwHntSVR3PXm2vu9Wobil5hph83Q1rKCEW+pS3qBLFY1Zms6Zqce9z+iuC+hr
	vSklE2DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq6-0000000BodH-1pxh;
	Wed, 09 Dec 2026 11:28:02 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq4-0000000Boak-2DWe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:01 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1030880a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815677; x=1797420477; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=aq9agcnpfrTOUnkv01JKQZdzSA+PEGL50UBVizYWPktNhceXH6nl+njUrU659Q4ZHW
         vLJS0pI+ukNK8qFZHzhhKlZr2cnBZzdpctUm+uFDy+oUZDdxdcWzNO6S0clspQphZ1Ka
         hSUpjlWNK1yObjwsHneB0YjVrzMSLXTt7gVi6q5ghj92X94haYhtX+geMK2qxWNwlJmq
         pC8vjCy21IgY5T5Qfxl8rEc0gPtR6Lw+6ALzVJ/E6xSbgI6x6ndnQCpDNmJ+QjxnI6/7
         hQ6mwFkhd8qONIFfRTtqxvRSwc7wnBDqMwxV6HXBKTizLh+GIwPGLwOwThzJghyf6yvs
         M5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815677; x=1797420477;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=sJnq+KUqejiD3IoiM6b0XMrEwfi4pPmze24SfcP42sRzeYKLbhSOG2QHtik1iRsv7v
         b+u/iKP6QxZFkVZxby9BPuLPUg3rvscxnMqm2iZtOulrFuOnhpGxm4qSpMtENHdcXQpl
         aQHNDafnwHilbY4dPqa/L9swqI9Kjr/B0W5BJR2WojBa1KWuwu/YBhDl/xgBVqbJkZ3h
         ZLGy8BvO/ENZrKjl7dB5n9J+h+W+MVDm8grDQ0JT6QSiPrOn+GXeZx/vi2taUbbrnUG5
         nO8Kd0mQf03M9aGFdXmF3Q2acnLUrOlLIRGtPotlB+rZr5xv0k6saL8Tre7uWwc7aLq/
         5AKA==
X-Forwarded-Encrypted: i=1; AL+hErEdu7AsZ+Cn5XwoXtQk1vRdjuvUg56jAiEpntNJApgR0KGZc7xXB+vwxj8PluQvTlgX1FqrDghMWDqRyhEqOmik@lists.infradead.org
X-Gm-Message-State: AB4q+uGhKb/p9gct0PPwn6tdW+N7wJEUSJhHMae8BrC4bb0RUKegVHF8
	Jgl1E7JVTWcuxulE6YfMqHtEKYFk/v2z7MdqBl8CvKTEQkOJ9n4GTaEG3Bv8U7pz6co=
X-Gm-Gg: AZFdTZfCr8ItSX5NEeMYSvTcQpHc7h+Sqq1Wk3Jw1QbCpl+YxSnzB/ZRwDutukWPa49
	5raj/a/SsVHYVa/oX1NVkTkzOZ5ItS4DazV+5ZmDdjhEGDb1FeYdgVSEwIz+z4bsU1/1jzmBFF1
	hagqd0EZkmFC+0DZShtyXDoAXwtLx88VvqwlhRhj5MG0g27aO7nuGHfdt8MtoyxwjMeANmAu8F1
	Kdeh5LpxowiodxtCxELcaUt12ep+xQwlJKB/Sa7wx6q/33geUYAFsLPJn6K/vmTn0Pxy/u+pImp
	3on/2o/J7zWyWAIw9uByafZgU1IbEuVsLAmLGV5qtMdRNqkgCgGsrSlymgLO0q0h21HHAHJYj/g
	XDHeHQcWB98ha1yLbbzHG45oaF6lfCPumrPEMM7zJU71jrPKJEmc3jzfITPdDVrh+BmMM7tveow
	4kA0UXrsSSTtYzbiLUwDc0YEnu+hMGXINu5pBzJmiSwM/fG+P3pTe82J5RSkCh9gZeByq8ZUHyD
	fcK01BQDNFem2q5HngH1xhiuTz2J6Bjqtr2jkQH/dCGsaCbtUa+KVfsclRtuOb2t9tcBHyLXtTa
	m/QOqhJu1HOckkB1RvsvWG8jO5gZuoOiR+mwWVP3ddfAcPXLoED/KTL0oMexNp8aI/L9JHDmdF2
	LkJstutGVU4KxzXFtLLNrJ3PpKd0VjOjcNDdPlQo=
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1415924a12.43.1796815677478;
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Wed, 09 Dec 2026 11:27:51 +0000
Message-Id: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADc7GWsC/22NQQqDMBBFryKz7pSZJFrpynsUF9FGHShGklYqk
 rs3Fbrr8j347+8QXRAX4VrsENwqUfycQZ0K6Cc7jw7lnhkUqYpZlThGJsbXEHGZNvS+w5o0aVu
 VPJgO8m4JbpD30by1mSeJTx+242Llr/3VLn9qKyMhG9ORI9NrWzcPmW3wZx9GaFNKH3yIyIWzA
 AAA
X-Change-ID: 20261125-gs101-ufs-phy-oob-80303a651f4b
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032800_601391_EC0BF735 
X-CRM114-Status: UNSURE (   9.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Booting a gs101 platform with generic KASAN enabled triggers a
global-out-of-bounds read during UFS PHY calibration because
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel.

This series starts with the minimal fix suitable for backporting to
stable kernels, followed by two hardening patches to prevent missing
sentinels and out-of-bounds config table accesses in the future:

- Fix the global-out-of-bounds read on gs101 by adding the missing
  END_UFS_PHY_CFG terminator (tagged for stable).
- Embed the per-SoC config pointer arrays in struct
  samsung_ufs_phy_drvdata with fixed bounds and move them to .rodata.
- Replace END_UFS_PHY_CFG sentinel iteration with ARRAY_SIZE()-counted
  tables annotated with __counted_by_ptr().

On arm64 (non-debug build), the two refactor patches shrink
phy-exynos-ufs.o by 144 bytes overall (.text -160, .data -176,
.rodata +192).

Note that exynosautov9_ufs_phy.wait_for_cdr is never called (before or
after this series), because exynosautov9 defines neither a
CFG_POST_PWR_HS table nor hibern8 tables - this series preserves the
existing wait_for_cdr behaviour.

Tested on Pixel 6 (gs101) with generic KASAN and UBSAN_BOUNDS enabled,
including UFS hibern8 enter/exit cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- commit message typo in patch 3/3
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org

---
André Draszik (3):
      phy: samsung: gs101-ufs: terminate pre_pwr_hs config
      phy: samsung-ufs: embed cfgs arrays in drvdata
      phy: samsung-ufs: use counted config tables

 drivers/phy/samsung/phy-exynos7-ufs.c        | 17 ++++------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 14 +++-----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 25 +++++++--------
 drivers/phy/samsung/phy-fsd-ufs.c            | 23 ++++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 26 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.c        | 48 ++++++++++++++--------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 26 ++++++++++++---
 7 files changed, 87 insertions(+), 92 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261125-gs101-ufs-phy-oob-80303a651f4b

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


