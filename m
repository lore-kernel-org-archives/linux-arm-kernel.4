Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B73606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zmSyvAeI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=; b=zmSyvAeINftZGxpBBfI/KJp7js
	RIy6GYSEYEVuRli+YXvClOz8WA9y9bCtrBzQoHlH0+kslbw7PoA4zCrPbCqlIlggcojuSR4XcwWVr
	BavSMYbTF3kg+wYTPrJazlKvRuV0ghAMc8Y9JYJ5W/l8ArQH4B8f13JuOKHjQMLBQRdwMyRmHE97H
	Ag9DXdODzdImcq1eT17873/nzOEPmgNDJdn16BlhqyH+T/jQiojiF6AUuUE7iCY699aXUv7RF8ENh
	Xqz8WVG5vQQAlp+z557u/2nWKMcG4SaG7gEk7rxzyaAn70jKLEh3qaecMC6f+vGCpYGuzJt0kDlY1
	XnxJ93Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCM-0000000BjJy-20bz;
	Tue, 15 Dec 2026 22:40:42 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCJ-0000000BjIB-1J1V
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:41 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso944349f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374437; x=1797979237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=;
        b=LtlWaY1MHgsi0/LJ+K6jhjDZCLF7x/I4GZQQD0SwUFbmYDhgNB/sk1ACzGZzMAiMix
         FbmDh0WGK35NNJG1WJldG9W/FpexTvcKjKfQlwiSGZU9FSkVLSBUdfSGb1jXj9L76P5m
         4kIq+M/26lLKF8dBPxkUFLo73rEFjtceYKvI1RprjwGULmlebFrGzkxEIg7Oqcfw0sdO
         abwzniaL+xvj7jfFu6fAVuhTDfpNTGl3lHSvxqgmQfovO/C+9j9GDY11bFnBVYJuyusd
         yW4lxmHGfHHNgDUJ1M+zBxsw8bZ8SBUOjO4ImcNtF/cVTSICZhqcu0a2cl3grucNZWH/
         wwMQ==
X-Forwarded-Encrypted: i=1; AL+hErF1ebb68mpn3qXgGfZOx9hJ1EDjb0PYmdwURzphS9LsaGC37cggx8HP3iY+7hhyWfaHqwOBJhj3COMdnLmnz5Ei@lists.infradead.org
X-Gm-Message-State: AB4q+uGzg48xUvO9qpJ8+v+Y7QxW8PqYsukYvNHlsW2T+QmxPJsMP4WM
	yOIgA6vx8NkkvGSx7V8esZnQ1lqTtK2Lz90kOf8RwuN0t78BJtNYrWbD
X-Gm-Gg: AZFdTZeUvRS0fFPfGyxt+o2hjctPT+d/X+ODlFurbLY2IlM8w5tp0Z1IkbAxduSNC4j
	/Bh+luSpCEC6bt2b1c9ku5VKY7rJLcFSmBSng+u8OprJjGIs8iZHpytTeLpkKr+djLzXIlCkKVZ
	9hc0UeVjIlizNaDsp2A/zeALj8Na0fFtABYks7rYw6KKiwDXKzqlpsfQ8WCKupkTf0jEi88UDV5
	A50v3GKfaaj7olxpszMRY9F7pry/bT50y6x7GCT/BrJeTbc2E8EiBX21G6JSZVzxXWsTc/l1T6w
	HY+RSrINE4e149aUm3sDNXm225kdM6Sx3sy+YOi+BSjzlzASDY2b+WlYCSuo3gO4771tiGz/hpW
	iB5Ja7Pb1PwUxzQtlH6dCNnkQktIAZLtknM0Cf0BoH8KPIeP36+6MVTyg5xPgV5FdDxjLLGJK/5
	zjsnlQ7FyeHu3xvSpGa4Sbd23Otz/cs5QgMlIjMHbXsWLk1/oxiSaZdd/gY6CsS5+VnLuZpjXDa
	7QPBU4WQVGIguPn7/tKD2tUGyapNot9ebT2Oe+VDkVhti6XJm67XMzoZCSFrAB6Djn/XoFMHnbr
	GHcBvY5Q6kwPh1UX/H5wuM9yIeFAVM3UMbtgcxAeyrtQqHnut01GklxzF0LgAvVSvFAu2bPPxYO
	EjEdQN/Xt3sNJLxZaAJJQdaxwqg==
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr1426975f8f.11.1797374437139;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:26 +0000
Message-ID: <20261215224031.292008-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144039_364921_AA9AA02D 
X-CRM114-Status: GOOD (  14.96  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The meson-gx driver turns HS400 off on every Amlogic SoC, so eMMC
cards stay at HS200. This series enables HS400 on the T7, following
the T7 vendor driver, and enables it on the Khadas VIM4, whose eMMC
(Samsung, eMMC 5.1) has its data strobe wired to the SoC.

 - Patch 1 describes the eMMC reset line of the VIM4. It does not
   depend on the rest.
 - Patch 2 sets up the data strobe and tunes the strobe shift after
   the switch to HS400: it reads EXT_CSD at each of the 64 shifts and
   takes the middle of the longest working range, as mtk-sd does.
   The good range depends on the board.
 - Patch 3 tunes the CMD input delay, which a 200 MHz bus needs.
 - Patch 4 runs the first clock input at 800 MHz in HS400 only, so
   the bus reaches 200 MHz instead of 166 MHz. Other modes keep the
   crystal, as their tuning needs a divider above one.
 - Patch 5 enables HS400 on the VIM4. Without patch 2 the driver
   still clears the HS400 capability, so this patch is safe to apply
   on its own.

Enhanced strobe is not used; the vendor driver does not use it either.

Tested on the Khadas VIM4: sequential reads go from 146 MB/s (HS200)
to 172 MB/s (HS400 at 166 MHz) and 184 MB/s (HS400 at 200 MHz), with
no I/O errors, also after warm reboots. Only this board was tested;
tests on other T7 boards are welcome.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches 2, 3 and 4 are for the mmc tree, 1 and 5 for the Amlogic tree.

Lucas Tanure (5):
  arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
  mmc: meson-gx: support HS400 on the T7
  mmc: meson-gx: tune the CMD delay for HS400 on the T7
  mmc: meson-gx: run HS400 at 200 MHz on the T7
  arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC

 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   7 +
 drivers/mmc/host/meson-gx-mmc.c               | 173 +++++++++++++++++-
 2 files changed, 174 insertions(+), 6 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


