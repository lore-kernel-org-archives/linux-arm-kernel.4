Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8433B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 17:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wxW9M8VV;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Xiw0ixEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gVt03dSpfIvuhr3MmKZRjFJJFhyimniRoyjRUESvTdM=; b=wxW9M8VV+evDJjSRgSJNOB7o1N
	+G+Dkllcu2/uCMqp21MsSVfQ5LEFC1Bk5op1FSXWjTfwOPDNqXG0lilQjwjOB+tFxRTC5xGD1gez6
	pmwWrE7OD4UJTNqGIa40Lh8Y9be1JLB6vNY58pfsNt97CTNlklONaZggnRIt3GeYE/dgc7B8Q4/9C
	tN1PGdj0SNFxp3ix++5C6QE3T91ntkROsnEo/qv9yUO5P5ZgEJoVkbms/Chb1bUf2kAWNpPP8hgF+
	tzZAHT7d4TntOSTkrdKyZ5nqvHy4M9TJz46B6pVIkpBLIQoB/bKbgVQvVmBBseJhMHxjPQF9/sL1p
	KB1YP1kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ8B-0000000Dutu-1aYE;
	Wed, 23 Dec 2026 17:28:03 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ85-0000000Dupb-0AJ3;
	Wed, 23 Dec 2026 17:28:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046869;
	bh=gVt03dSpfIvuhr3MmKZRjFJJFhyimniRoyjRUESvTdM=;
	h=From:To:Cc:Subject:Date;
	b=Xiw0ixEpz9w252LFEZEINp5G8e9EMDIaV7cpMmIffkxYJolVaWmeqWYSAF1ScnjGb
	 YM1CV22aVclCm23+wlg7cigjCbOzhCmSTeEmc3L5eWOa88SIuxMI1L2hyhsbf7+gIh
	 TaeFhKwVKqkEuLapGGRVK1IdUsI6nXEyLJgGqA4E=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 6EF15A52; Thu, 24 Dec 2026 01:27:47 +0800
X-QQ-mid: xmsmtpt1798046867tm54hf3bu
Message-ID: <tencent_FCD6A53367FED165354B496CE9885D380D05@qq.com>
X-QQ-XMAILINFO: OD7sWu+CaVecwQhh5mqm9Lb1qBb13Bfw2Veim+LPvitytIQs+wkkjzrlpa1fEk
	 C9Ptye+uzu8JSw/m5wBHiqHjkrbZbd/1tvbVCqa/TKh+7sYWkB/91YiCc4cv5RusAhnIBr4Vn/k3
	 gCiIrVahO6O8vKhMe5AA1rSq1AT5ounfPNmOQ960a6ZHaDmrgtAeuUUWJfVu/OWCCF8fZhObn8Et
	 xzQcu5MlwQuJu8hItwYx+QHfTtEbcyfo8nNC3IKGgBUkufjqZGll/81xyLk5q+gfASDZV+wIn/oW
	 G1VfgkYkW/Junjz5ECiZFiqTtyOPVdggqjtMqCfe+Qz2fiKiPULCpzPQZ0WXu7FqTm6rx6MIG8uo
	 lQF1Szat8oykI7RDhGAJD9Db8yId788tO6JqZbbna/mpZrh7TwWFyqwHgiShsMDvEQJ+LtoAR7Gy
	 QLtjtAVKTJ8oSc52XSKsbATMcxmsQOtjw0Kh00ffJwZVlBjdnMerzT1QUgGj3HlWWtEWeYTQA4d+
	 EQHsJ3KG5dth6e/93s8MiQf1a2Gr76pCLWgfeSXRfRL7/F7QgXvq5gc4oPxm+vJP4LJljMmFL+8T
	 bK7l+yqhc5AkL9KrAEgIxClBT9cetrCBM+s7PzKgXDcNjcRFl9cwyyCqMUoIjOoKMtcThPat9hEx
	 kxyTmd/zBd3nR4ZB/0kaBKjxNfYiWVi2OPHWANaLzyOwk3IAbxhI6frTjeEZZfEFB6OgLlCLdTjb
	 f02J9znYnC+xu+bed+bXzBhDR69KC26ixIfki+GCQYZe6RaKDh1SUSZdJdvRUEfL6k7hDSI8cZgj
	 NmQVwq7VT6IIsATY839S6qC7ci63Lhb0dVj/aWneZBPeBMux8z7gXssQoYwvsA9UauEHBDQwQzPj
	 vtrn1DRAqWi9xJWkOfGkxHE9Wy07UNwLGwiwcpWSMSLRVsQ2h0Hq+0385s10NCh/VF9ogTbVOrsM
	 ghLRUadPXK9RLaxxWo+UpYd+1mqstdWO43Q+KzuIfokVSJ57hELu8vlYbibP73+5BnuUwZ/o/a19
	 U0hbDq4fObeGInp7Ldsn6xOI8BbZDj3Rvtz4xUXQiz0xWZIWAC1PMt03qOhHHlH2VpMMeBxJGA+p
	 loqZ6NwNlvZl4dtY8q3R/qmbxc3bnG6peSTWWELQsOqRdenKmJ+jK6JMeSOw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>,
	Ruiqi Liu <Pnut@vip.qq.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 1/5] arm64: dts: rockchip: Mark RK806 as system-power-controller on Cool Pi CM5
Date: Thu, 24 Dec 2026 01:27:43 +0800
X-OQ-MSGID: <20261223172747.41301-1-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092757_654133_ACF9D203 
X-CRM114-Status: UNSURE (   8.86  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing system-power-controller property to the RK806 PMIC
node on the Cool Pi CM5 SoM.

Without this property, drivers/mfd/rk8xx-core.c does not register the
rk808_power_off handler (RK806_SYS_CFG3 DEV_OFF).  As a result,
invoking software poweroff on Cool Pi CM5 boards falls back to PSCI
and immediately reboots the board instead of powering it off, even
when running solely on battery power with DC and USB-C disconnected.

Testing:
- Static checks: make ARCH=arm64 W=1 CHECK_DTBS=y passes with zero
  new warnings on rk3588-coolpi-cm5-genbook.dtb and
  rk3588-coolpi-cm5-evb.dtb.
- Physical hardware (Cool Pi CM5 GenBook, Armbian
  7.3.10-edge-rockchip64, RED -> GREEN verification on 2026-12-23):
  * Baseline (without system-power-controller): running poweroff on
    battery (dc-charger online=0, Type-C unplugged) consistently
    rebooted back into Linux.
  * With system-power-controller applied via equivalent DT overlay:
    running poweroff cleanly powered the laptop off and kept it off,
    even with a 5 V USB-C host connection attached.
- Untested scope: Cool Pi CM5 EVB hardware was statically checked
  only (both boards share the CM5 SoM RK806 PMIC in
  rk3588-coolpi-cm5.dtsi).

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Antigravity CLI (Gemini Neon): root-cause diagnosis, overlay
  RED->GREEN hardware verification, static DTB/checkpatch validation,
  and patch authoring.
- OpenAI Codex (gpt-6.3-astra, medium): independent cross-vendor static
  and privacy review (PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 48aeb22..1791de3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -352,6 +352,7 @@
 		pinctrl-0 = <&pmic_pins>, <&rk806_dvs1_null>,
 			    <&rk806_dvs2_null>, <&rk806_dvs3_null>;
 		spi-max-frequency = <1000000>;
+		system-power-controller;
 		vcc1-supply = <&vcc5v0_sys>;
 		vcc2-supply = <&vcc5v0_sys>;
 		vcc3-supply = <&vcc5v0_sys>;

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0


