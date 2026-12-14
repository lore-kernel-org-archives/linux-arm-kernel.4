Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBB2606A690
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YjKiciY2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDTfk4Ze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=; b=YjKiciY2rrNQP1DWp6SqfD7EMM
	FL5kvFkf+MqglUT2rnHsNMhnMhvdv8Q1efVs9WhXS7HNIXf+DBfKjVGd5BCcy9nlITd16HZuwK4pN
	beDiaCeUNQS9fDqElBb9YtjrTpFvpgcb3Xv2J1TZC9tmw0o3aYRVDbscO7IWM/I+yptAZCu/v5YId
	UlrK6ooOhpYORIlbDk7WXVczb95VTOclc8VW6zzSFDyapk9LT9bxKtfdOzToem/yilW+ozQZ3yrcN
	sCVAUv6ckuN5EHl6ufU1DpZycxL2bWpEFngWu4GS1g7pzKlKa+GKjL2q4UxU4AFA8Tb7UJR8HJj16
	I9J2yFwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8vU-00000008BsA-2jSg;
	Mon, 14 Dec 2026 16:29:24 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8vS-00000008Br8-0Thm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:29:23 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso3587882a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797265759; x=1797870559; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=;
        b=NDTfk4ZezUV3wLBWNWuWFsva6pE+7aQIMgfuq5GtzTcGyYZNUYPfQIOlgO/GK3yA34
         K57nEi2t20Vb15Kdq9gH8Sy7ACobv2DRFKE9YolYz2m50ZszqgaI4kigdg0519gSksU1
         gnTBRiqDEj8ewySAV0uT5P73yP+g8ZnFhOfW5S97a1oOvZ9uny4Sd+2aAGH0zcVAZ+aC
         518aKSJ1SNBxqr2314rFhJHiHay8gUfT63KA09CqasBibmWFpVMf1aDeXLeV3t8UXn7R
         /LXuq51oaEkB6+Ou/XXoAb8xe5cwKChiSxQ9DSxk8q0jWpGvgo5Jl51AdiP0BzDJTEl+
         NIgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265759; x=1797870559;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=;
        b=qSk13pUrre6TrzR2ZrO87SFRACO3q5dKqgWIeXHtPegoEeGB+0GW7poAa5NYW0YcQB
         810SqOgzc5wi47j3GaM+0YEDgzK0bAGi9Oydpk7KHhfaFWGiPxCycTyxLsL3eNLoa5r8
         B2xQiPr64IdRkTKDsxV3pcQ6BbmNX6qzCjMr5yD0aJTQT+CM7XaHrUEqoIUFfbdcE4b+
         1PM1zx9LLqTaWlKN6Iah3SO9nMK8rghOGxGc270V9Ht1c39fQQUsXay0K9d0FfmYPkJ1
         iPTXnxlB723GerB/wh9nRxa6sEELmSa32+EotKW9sXGJEc3EG7Ohl3oWEMjBQ8jkdjeh
         Ao+w==
X-Forwarded-Encrypted: i=1; AL+hErEUsts7Wwct8+TG/XCp2pHjiNBwezEZfgBmfrxcTYLReNlMGuVRs2bfGWmu7QC4qu5LWzuMJXc+KJiY/FFGnni3@lists.infradead.org
X-Gm-Message-State: AB4q+uEqY66XJNZQY+g4IczFuOb8gS5kxcmoDY9Oo8QsXBPpPdKykQ3F
	XmeDbr7IwESQaY+ZN8o6u59skSnpv6Imj8g7rT4+lNVfLR8rbY/91hp3dXKObDieqdo=
X-Gm-Gg: AZFdTZfu9u1mMxxVqw9djS8HfZOX5hsM+/ypqZDPExXKkXe9aYoYc3Kv7HnaL2UK3Cm
	wN0hslM6+fxFMUBStWn+gZmaDOfL3y+qfN1p8byg53W2ZbHpVTcOopNQeMPVAGJlYEwAHEmfjDs
	09jZAjR9Y0ewGIwVgcN+2CIBLh6RGUdmahnaES7F3DufIZhXaCpMOE2IUd8DqJ8l6SAhKOUP/tr
	ziAA/acNB3pu+gLbqoraJ4tguzIxAxTAJq1Y7enF60A8nqc1R38zbCbSu9mP8eFNJgl1KzGg9aS
	724L37MxFigb62e7ijbWDFdwo3eE2zTxjFx3DmvuNLuNSRblWLFQQbyZG9vSqQfr56eiOqUJCf6
	QOAhCpkZz8T6F0/cPNUzW10u5edQ5rI0rkEbpmlZPZikElh6LxFQ8/LUorN67zd7y4OXpr6oAoY
	4XRMlxznW+4hsfGcaaPk6fEUUOseNv5QQFrMWyjdIz4iu0aObIimwaVCJaiDhAXhDhHvASkqfJY
	p88HL27ZPcOdBmOPBkKSiBiMxLFHqke1/YV/0sdo0wutAlHLtOVoqffcknNgo9gKaAtTcElihDy
	/SWwBraqIkNZ29tgQhX0yyzrpyi1Bcymwp2wwk9AUZ4FO3ZMiNC1ZqD9dUmIiqidIFYJeyIuLB4
	zQS6xPwqxc2gILTS+8w==
X-Received: by 2002:a05:6402:e99:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6c36d5efaf7mr4458980a12.43.1797265757289;
        Mon, 14 Dec 2026 08:29:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm2281110a12.4.2026.12.14.08.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:29:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 14 Dec 2026 16:29:14 +0000
Subject: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
X-B4-Tracking: v=1; b=H4sIAFkZIGsC/0WNyw7CIBBFf8XMWhKGUlr8FeMC6FAnsQ8BjUnTf
 xd14fLc5J6zQabElOF02CDRkzMvcwV9PEC4unkkwUNlUFIZVNIKr8WYUaIIiQsHdxMl8ZqFDT0
 6Tco3KKG+10SRX1/z+fLjRPdHDZT/6F0mEZZp4vKJeEuGWqVNG6zp0EcpTYNaanQ29nFoVddF6
 xH2/Q3ZDRxbuQAAAA==
X-Change-ID: 20261209-b4-gs101-critical-trips-9c81a4e2b310
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_082922_200253_90A8C009 
X-CRM114-Status: GOOD (  15.55  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Now that "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling"
has landed in linux-next, Pixel 6 can reach the 105 °C critical trip and
trigger a thermal emergency shutdown shortly after boot. Please
prioritize merging this patch.

Changes in v4:
- Split out of the ACPM TMU IRQ storm series as a standalone patch and
  rebased onto next-20261211 (which now includes
  "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling").
  No changes to the patch itself.
- Link to v3: https://lore.kernel.org/r/20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org

Changes in v3:
- Start the commit message with the two thermal shutdowns that led to
  this patch.
- Link to v2: https://lore.kernel.org/r/20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org

Changes in v2:
- Rebase onto next-20261202.
- Link to v1: https://lore.kernel.org/r/20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261209-b4-gs101-critical-trips-9c81a4e2b310

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>


