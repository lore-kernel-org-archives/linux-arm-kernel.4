Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0F7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Acd3vCyB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffz9smpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i+9hg7QRI/7f+PZte1hKAAM1DAbZwqmOGtUIznlVJQY=; b=Acd3vCyBHPPM8JkHk+uGVu2Nm5
	x5yjk04ULMsAugMK66v3lxagij7D6c/gXrwikxPi+N/9xU9e3lmRQT186kEoBHf/sFML2GwAtSOPo
	wcWBb6YSFEfmoFnpCe2LyE7EB+o9bRTQjqQk9F/Cl3UDaVVqJi5Syfj3XYm3mu+/WNJianffDIPLM
	CpHY1iO3OeJCEXIJ2TEXyCr04zzftpZmrh8ALZuI/hkmawm9jJscGNSaPrgwUryQqRFyFBxYq43hk
	o9KyUw2W/MeoMJARuzZfbNtRdF1WykZxyacPyiOaR1/lNllEcEJxG6r7OKcS3g1aU70qZ4JETnSYQ
	IusimpQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgu-00000009A0n-2YJS;
	Mon, 21 Dec 2026 20:09:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgs-00000009A08-3SRB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:09:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8327543884;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883742;
	b=ok0/w4mFuXrFL3fGOIGKxftfW7Y3zpTxkuJCrzHNTLGKH3lfSiErw7kI4OFrYHDBKsbE
	 CIffeGUK1mq8ckNXn3+Y5VFQlMRutQCyDtWHS7I4DN48CuzawNKZgvrbky7jBngef5q9V
	 srW/lvO0M7ILKWK5kF9TdXyrOnN10tooRJCSauE1Y+0YzgUyQ3FchvTzmhVyCaKH6Jq3j
	 Oqx6S/RGU1dxz7Lbu8LXaP++/GBxGXp4nqa1VCIi51cVT8GYO45CEldPfiMzKCYeNbais
	 sO7UqeNW3JoFIb0T5xZYlQpnI0I/Opud5iGf5sVYpe+5hscXwwhpOD9pVdA9Lp79zEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883742;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=i+9hg7QRI/7f+PZte1hKAAM1DAbZwqmOGtUIznlVJQY=;
	b=TC9tnuU2U3lNJvopen2K6nKDwJNBHmzmOwp2+z4pGTKbx4fEZ3yhGz93nKqe6jOJ1X8/
	 KEtND9xiJS8an/KwZF9m0GdRtZWdOVZc6JEzyUoRlt4pdIbuIyXTAcBBWARbxXTz0PScr
	 nNNw40Bi8kNcHb3dF2sv9XTGSReE8i7EBD746Rqwx46MC74fx4WyqKe7q5HQ9gLlPmOYw
	 nnmmu0gxe7vSZM0vs1kMtgKLga6DoS9MQ3WE9TYI0xS6PKaKaeG2CjpR5mTniM0f2z8i1
	 tr75jhxxi5XMlfUNt1GASdMpa7k91vPIVyFsbpPVY63UfoRPplHaRB2XoGW1qAd4lqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D36C1F000D9;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=i+9hg7QRI/7f+PZte1hKAAM1DAbZwqmOGtUIznlVJQY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ffz9smpA/DG6P+0YH+VhZkD3Dw/ZT28MvMGjv57NhY8pRoMNCJrcDkZjFOLhyKmH0
	 C1SJdjoPNVRm566di6bLL74ldofGlnVZGPitxauoWD06lqc1K9o3z31VZ/0ptN11nA
	 Pb/ljtYtszwCzC+DOL7KyY8Q7D/3AaG5DhcGeDBYaLR767DlkRUADDRLzoE5heb1hf
	 9k49MTLyydxSWAymsNIHQhGlO3PwIpbMy7uXMYN05GeFIr5Pv4jcLZxIPspiRZdNxs
	 QDduRUnsBRCURxX1FCsNHbcahkRZUN/xUiBwMpPLfwTii0RZrlxGjOhQKEt9jmph0o
	 MdRWQlFgIdQ8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 618FB56433;
	Mon, 21 Dec 2026 20:09:00 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Subject: [PATCH v4 0/5] arm64: dts: exynos: add initial support for Samsung
 Galaxy Watch FE
Date: Mon, 21 Dec 2026 20:08:54 +0000
Message-Id: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFaHKWsC/23NQQ6CMBQE0KuYrq1pPwXElfcwLvj1F6sCpgWiM
 dzdVqMxqctJZt48mCdnybPN4sEcTdbbvgtBLRdMH+uuIW4PITMQUIi1zLnpHe/oNvDLqM/3klO
 OJqtygQckFlZXR8beXuJu/85+xBPpITKxcbR+6N39dTnJ2PvoZaJPkguuwBgELCXWsG2pRXIr4
 82qdw2LFxN8ESlklSIQEK1I16hQaqX/ItkPkokUyQKyliQAStBUVAkyz/MT3B4uGU8BAAA=
X-Change-ID: 20260815-for-next-lucky7-e5bf3950bdbe
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3847;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=kAPgP0FYrqcgvsTuTUhvtAlXc+s9IHBREjsmOQ59cGc=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdXhAQyvTGCjTPYAX9tSEcXktThnbR93HPoy
 99gT5CzXLOJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHVxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+v39xAAoA0suEn7eq80ckeSefNoQbvvfi3rrSN
 HC61PKh+ogt8l2gQZeTBZ8XLKscgDgntMceHj3FDYwRekQXmF5ykdcGZO5823Z7cjmplVLekGme
 8n2n9ESZ31MZcfoV919zbKHzHbSbMOodz7NVFcI5FbzPGkB9dXCmovIW+FRccqx1lvOuhl6d3GI
 oU7+mS9tQyo5cJ42cjoIvodNt/FrQt2y0X8kP3fOzGzQgkHTUOJMkxB6foJATIuD7NBABERbqcN
 jCd2dkm2esagE0+es/vf7xfpfYzcjFYoLzWuuDOZPm8fybK+UbbPlbL9mBafusy5xRew+bXNTPA
 NG3nTV9DSmPxRcHAXquc2KFaMKdjU83LPiPv40QRU7aL9Rwxl83979xukpVeQ2EIx5FFNCw+3NR
 dQqBH96ewCC+p+olOBq405JRNf+4dNGBlDQW5KVV/79asOpK2YQGLgbgtC115/MYOt+J+yXNLz1
 yPZaRpR960fKQHWCYEHqW0C/zzCkSlVn2JjAnM29mg9PcIN8g5IuTBKXbYOKInF2Hk0GZPTh6eb
 i5GnpuIDd2uOAUtBmo6NEMUrcqMuMTM9MCctCkzCUR4G/VAHfO9lHBYkw6r5QKCeb49MqvlFw/o
 QaYcQ68PakDZAsQ0gSAC5kZMOk0lIy32/NKd2ijmNhsYU9J5+0aY=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aidenisik@member.fsf.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi there,

This patchset adds initial support for the Exynos5515 SoC, along with
support for the Samsung Galaxy Watch FE (codenamed lucky7), which uses
this SoC.

Support for the following is added:
- Bootloader framebuffer
- Both CPU cores
- Memory
- Generic timer
- CMU_TOP, CMU_FSYS, CMU_PERI clock management units
- ChipID

Currently, these device trees support booting the device to an initramfs.

There are quite a few regions of reserved memory, where usage of them
can crash the system and/or cause unexpected behaviour. Currently, most
of them are named "misc-rmem@addr". They will be given names as their
accompanying device drivers are added and their purpose becomes apparent.
If you would like them named differently, feel free to let me know.

The VGIC maintenance interrupt seems to be unavailable on this SoC.
I cannot find any reference to it, nor usage of it, anywhere.
It *could* very well still exist, but it is a mystery for now (and also
not a *huge* deal on a low-power SoC designed for smartwatches).

I am getting checkpatch warnings on this patchset advising to check
MAINTAINERS as new files were added, but I am ignoring them as the
entirety of arch/arm64/boot/dts/exynos is covered already.

Kind regards,
- Aiden Isik

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
Changes in v4:
- Correct ordering of Exynos5515 compatibles in samsung-boards.yaml
- Link to v3: https://patch.msgid.link/20261030-for-next-lucky7-v3-0-81e02272ce69@member.fsf.org

Changes in v3:
- Remove watchdog node
- Add required clock properties to sysreg_peri and sysreg_fsys
- Use arm,cortex-a55-pmu compatible instead of arm,armv8-pmuv3 for pmu node
- Fix missing Makefile entry
- Link to v2: https://patch.msgid.link/20261019-for-next-lucky7-v2-0-c4ecab4b1c4c@member.fsf.org

Changes in v2:
- Fix patchset title
- Fix DCO email
- Fix style issues reported by dt-check-style in strict mode
- Added patches which were accidentally dropped in v1
- Fix reserved memory and make all memory accessible in the memory node
- Remove redundant PSCI 1.0 cpu_* function IDs
- Extend GIC registers to correct size
- Correct GIC unit address
- Correct CPU unit address
- Document unavailable VGIC maintenance interrupt
- Remove references to dependencies which have since been merged to this tree
- Link to v1: https://patch.msgid.link/20260817-for-next-lucky7-v1-0-42ffb2b71ba2@member.fsf.org

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Aiden Isik (5):
      dt-bindings: soc: samsung: exynos-sysreg: Add compatibles for Exynos5515
      dt-bindings: soc: samsung: exynos-pmu: Add Exynos5515 compatible
      dt-bindings: arm: samsung: Add lucky7 board binding
      arm64: dts: exynos: Add initial support for Exynos5515 SoC
      arm64: dts: exynos: Add initial support for Samsung Galaxy Watch FE

 .../bindings/arm/samsung/samsung-boards.yaml       |   6 +
 .../bindings/soc/samsung/exynos-pmu.yaml           |   1 +
 .../soc/samsung/samsung,exynos-sysreg.yaml         |   5 +
 arch/arm64/boot/dts/exynos/Makefile                |   1 +
 arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts   | 215 +++++++++++++++++++++
 arch/arm64/boot/dts/exynos/exynos5515.dtsi         | 178 +++++++++++++++++
 6 files changed, 406 insertions(+)
---
base-commit: 993e1bec85faedf90c5d27480793084e54357c09
change-id: 20260815-for-next-lucky7-e5bf3950bdbe

Best regards,
--  
Aiden Isik <aidenisik@member.fsf.org>



