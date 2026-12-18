Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341EF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f6RnTZej;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Th2WlJA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=; b=f6RnTZej1qKw1mH4x/UBIVWGR0
	aZu6AEkBh0/WSMRK2GZ0Jun0dC8spxM1oeFU3Bv7Nik2RWp8cYf17J72fTgZLMY/ISClBnKksMiJY
	y0eF8qyS7l/Dl6bqgozrlIZPP/ieAqPBIxikUmX/YTMX02dUn0JyGv3n81/9mjXgDtZff9h6Ivd3X
	URaJpSyDvY7nl9C2NKxZrc0p/yercpoPSQtFcs+uhsEacKq/Wlq0oLVbinvGz+aAYLk4GLTAs71K5
	51zQIIWqXZVUKSEu2WVbLmVPenvZ82Z4Fld+x8jNWZwqYL9XKdt+nPU8B4aZsQOuxA1egTnB5OxX/
	9hPZmvpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwL-00000001zWl-2mms;
	Fri, 18 Dec 2026 10:11:53 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwF-00000001zSd-2LNO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:52 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2425222a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=Th2WlJA2B8Ydw0/DUq3jfupBKj/vO8nuREbpgPfQ+wPvAUuvqOdYfIcu6upKGInno0
         zWNO2eH5LsSPZudPAbT5D/+AaaHpoGIm7QysXjoFcWHJ8qkB1fMFSXJ8J0pr3/V7ci0z
         TEkhJe52IRJjYe5v4rKCGVy0r/S43Yy1kaieAREcM6IC4/DsDkqGdU5YD06Ek7kl1bHL
         fHtlwqmtkdgBW3zm5WRT+xP+aq5SWPvIen2YTkSZGmJ6nShzG1Qp+A5rZw0S336tLySi
         oOC2EBiE6THfwL28t4xA9J7/WZaMIjZbUuXGN6g+mBE16NjV3mURO4caUtFiAiEybhPv
         8+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=jwMntH32ZHEpmy5Z7MPH6rxz9r6v/eYTQCZwYMYFLZyYXkbkoqqeWPRN871APERQdT
         TSgD4+uAVrSLirdDcrgvwnxomJGQ3bH1TiSJKkh7MK/Eli4JP5X77T3Dh4XpnMx75pBb
         qJqewEqIu7IQ36xZgTrTLFAklKtBWrTIDSivWTb9nPC2E5tjLCLGkLTWufMidhsGRsIu
         DfATqskwS6WkoxErkyfFnhdon+IxaDQmcz1YnrK3H+eoqJPQ19prYrAe1uB70Pe9kbuU
         8PgYhQkL62H8GAlRBvBV1Lb/DrreNmcbxy8ijO9FUAKOqncwwh6JZVk/TmI4MN6zGnsA
         dKFQ==
X-Forwarded-Encrypted: i=1; AL+hErGY7jx/ThqoTeJMNLtgAZPoWXgDKevfE65kv04PU6hwsB9++BsdmoF+NcaekeehdYIZy4SBkVp18lw2Q4SZVohr@lists.infradead.org
X-Gm-Message-State: AB4q+uER4LnA/agvioZMSgtL4ZJobUX8c8VX7qNMG3DP/huZGySisNZX
	68ujnkm9+u8vDOOhMtRLSm6t8bU7JqOhRqHlmeCbh79jUUZ0UMlVpqiLeraecoMiUeg=
X-Gm-Gg: AZFdTZdtO6OwfMuLmVWrynnhGjhFVkwPqWiIFc3be4hs/h/GqKJ9ns9QEgQgcWH9BeF
	UGTaA5rNGWaix0m7q2dFUcX8gQC9Ua6f+/jlOzSnEYcheUQiB1jAFtS0IfohQIqfhBJ8nL2FXEt
	lIichmacYwv8j2b0vSWPBUv1O209pooR2sZdb7SZUzrDGz8CsrBtOsPlmjzoOcm7LQzPoG8pAAM
	FlyP/NjBXfUgaHcwoUnvrJ6ejHZIfc8zr5eCwWdb4Goq4+XJtIuArGPC2yt10c07X4zY+zBdhIp
	9HyQ4TkiAT6Cv3Q2zp3gAmM3eCfh7TEk14pSSarCJxl57Q0fQBBr0LHeL4Rkv88Lv6J58sODPbM
	B/sxpgre3vwUrF9ImVQ5m7pY9Njnp+v/MxUD/Y7DowAmg2DfihoVgwg0TurIXRSzPJMB3Uv95lD
	QFFukEcxiE8XWmpDhz+MZT9fNnJ8EJW5MBwSXkbn5DMIIs5VIF0JCXdWcF9n/e3ugEkDtJ9REfo
	Ri5tkTWBENQlnTGDs+yUDH54nHQMG5omcO9CeHKXgvxdvY8346fZ8+kh7Wi6Ct/E7h2/DNPCg29
	1PV31Daj9QWA1F1csuSsbs35t63ooSqwToX+kP0N+mmWHVsJ6DvGAFuFze6K1nIcgVr4/P5Fg9S
	Ch0AhPfMF3lVWRQR3LLe+otq/MmxdnHCyjrw7Fks=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021147_621598_14CF0554 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


