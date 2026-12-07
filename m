Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF96606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yD2XrCP3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSV3HKEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=; b=yD2XrCP3NIp35Ts7UZZAJDyur9
	BNIBmUGljx7ctRrncOjTc1VICDsDvvVXpynHBo4U4X/mCI6d7HQ8c6658E25/NhJqoOZ9GLiZ7c/j
	HK+QzByugvYbanAcOtIV7XZOFKK0S4m5JieLFgSUw+P4CPPTEc5ddDtC26TOIlssLETdpaJmtH9ne
	ayfnbiL/yaIHJuTjrzVtxeuY3ThlMQNoPD1tuXKRnIZJtI9vSTYlcOJghV5ZxpS/pQ5o1cLEvwXxt
	vnSKJnubpmz+1RHcYQUXYXLcYd7Nr0od+QDyQE8YF7eIwoARq4jAtsw/7+iPcPMtf5t79CilZqMCu
	7mThayNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiTC-00000007m3g-42qr;
	Mon, 07 Dec 2026 23:50:10 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiTA-00000007m2l-1rnb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:50:09 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-716b58a4365so2011666eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 15:50:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796687408; cv=none;
        d=google.com; s=arc-20260327;
        b=AZgEOiTHmQYXUVm4+a2U+VD+LicjT4sSZ1Padg26zr0/aE1wiKIJpTw5VH0Kf5LLiG
         folvzYpOmycRNh7W8WQUxCRetBPJpOOtf/+ej8fmqgkRi54Z9M3dnvrJ7MqeZPWOESYC
         GH2+/iaEzDQlk+HPNkmcE20CnIm08L2kMGJnE1BdRRPkZQPU3fxmWnkbeCOWKlauCSvC
         Bc6DDjsUr95WYvZfZs+ugXZVemq8QU+wCi+h5hmFjNryQ57pvJ3hM7IvuHKIIpUJmK1Z
         6Sf1Lgn4BVmq9kfW0lUu69NeqVxIdspqgMeGPxhpWXufGH0j6378kbY/HX6ENRkw5i3Z
         zJkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        fh=BVj2+4UDqBUfycczGHeEsJiYBKWSLdVaPg176btWPks=;
        b=B6GsC/lFw9frT8FpSxAEW9a58AngximyWnrHZhk2+mfIB3YxtJhsshXd1Ev4Ri33Q+
         7D3ILssUyDNKjCjoOkbjc5oAam1MLlZXh6KPei7cf2xE8U4BWI98zMgrQQqe5gFYGZGt
         QVUp5CtiXyJ3DpaTu+uI+VZ9o2XUfDAkc94LxXqbBDQbCIdd6MrzB9197n3+H7/horj2
         yk3GUpht7rYxuayVJ9j+6vJEsZe/o0QukwGHtJ7wYsAtTbG+HDhJfnmHqVUnLu8zmyTF
         WVvNBIKGr64hunkibOOi9znys1nFLAnP6FgUxsXhIa8ekmk6nO7pDW/ckHx4aY1zCspH
         9hjw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687408; x=1797292208; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=mSV3HKEbLq14LM4ZYkRwuXS1+KMIS1X843ibqUWIMPgxoJqsgF/hmUOqPqg4cF6Q8l
         HCKEGoV5z3qatqZVDfzU5DtXizoVxNj479+p4pueki7E/AyLVckSmQBRBGu2SAU2f6Ew
         18b56k8u3eA3oJnPZOAoMxUYCSDITHiJunWI/V7TVyiFz2KNmh8IpnT4X+UDX1WZ3t1V
         NzIQKBRGPVPWjU3IbdDXuCqBGm4d+Y4v/ETM79cD3ZOkY8XSSr2LGX9cuvvI715QqP6I
         YjYcGwSOO1FvbNWwau1h+/0pDcHiKeDEYQMdRta4oBo+qx9CW5W4L2zxGTShDNQp83S9
         ZBRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687408; x=1797292208;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RV+IX5SiXe42J8c1Tmg7CroG25BulPpk9g3dY9fpClI=;
        b=SENalUdSH6UQ9WG9T+JQI1sntsVOxH3hw/GUNpPXPrKIoraxVOkTH4T8a99ILqQZKs
         FBM82KOa+a2QxBVMUgT5QHGzWuA7tTtCYqdRNsv1f0JLsy2mVOzE6OAOXT1VE29KHpMe
         senCZ+MUxS0xYfAZDQHegLgGcTlmQeowUYUs3eBmAKZCFxpnDn4If936zDbwJ5zxS/aW
         Ihdl2ak43OUtgmAHtjRikYguD8BGQRFHJVujMVM6+PGRxWxqeeQeB2kEpxFzRh5WzUK8
         itMO004Kjy0VRaT830UKfRTOEQNYSsjfBiCsjUoNYlB9eJyEHHql+KrvaHh/AJuMOALL
         dEEA==
X-Forwarded-Encrypted: i=1; AL+hErHpyLkQrxCAxEzTUIMuoUSC67FrfPVbmnqgejxpdMeFQTVdlPol7lC5LDRuR06DYYoOu3oy9PU9WXBzt4MP8hua@lists.infradead.org
X-Gm-Message-State: APuU4Z+Zxp4rLj0XTBudNISim/OpdOfBNzZN+wTexNAVBLmJ7SSn4AkJ
	wXJiJfFG8wK+HWyra3KVMrAWPN+PZ18MlOXnbL9ny0ehPGpPQDxufx8hcYeBZx16yRKsjcCm/Ag
	zmAAQ1J7uQApNaus2Dacb2g01M7ruBg==
X-Gm-Gg: AZFdTZerCTP+BjhKMfTjhYYqQNNU2yK2xaZghrZat4SrNMKIhM1y/vUCxvgPlHKza1k
	9AZPqB/OUhb0mq8Mpuv/OIq5P8te+hyfHbqaYSVHZCOxWc+kx1dlaka+6DzJZUtNEoXg43cVipV
	8M2zIfHQxHCISD9oCkcJxJL4qNA13C6wgSM3fYC2EQS5DgUSihoCIj9WcIa4YEXseS+a0Zgtz54
	DxxLvLmXZUzmudJj2EPA9m5AEGwzhqS1yAicgsfdeYC62BBSgu7krKj+cKwP5vwu6c8WRXZHPG+
	qd96X7ZcfGv0IbZLOFD158PA/7sXUcH3IPiFlFXM3b9ix8PiESbRQ1r6VQQSRIxd0scV2+C1fFH
	ejzhIhLY4lnU5sJ0bf3f+/hvb+yoSThJ5mHo=
X-Received: by 2002:a05:6820:3416:20b0:71b:8345:c243 with SMTP id
 006d021491bc7-71bf2087e8bmr6425853eaf.41.1796687407591; Mon, 07 Dec 2026
 15:50:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: David Stringfellow <macg4dave@gmail.com>
Date: Mon, 7 Dec 2026 23:50:08 +0000
X-Gm-Features: Aa3M54qm1xdYMkA1LIeRxyeiIMRfjm04lGwKUIzEDozKWfXTXJZb2k02H3eAShs
Message-ID: <CAHgqfrUmoWBOMgo_V4mcDp7regeq=C7CWej-oDBcmzvpjN_pEA@mail.gmail.com>
Subject: [BUG] soc: mediatek: MT8186 SVS probe fails due to thermal-zone name mismatch
To: linux-mediatek@lists.infradead.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_155008_498594_5020E25B 
X-CRM114-Status: UNSURE (   7.93  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

While testing TillyOS (Debian-based) on a Lenovo Magneton Chromebook
with an MT8186 SoC and Linux 7.3.4, we found that the stock mtk-svs
driver fails to probe with -ENODEV during thermal-zone lookup.

The driver constructs thermal-zone names by appending "-thermal" to
cpu-big, cpu-little and cci. The MT8186 device tree uses numbered CPU
thermal zones (cpu-big0-thermal, cpu-big1-thermal, etc.) and does not
define a CCI thermal zone.

Our downstream workaround maps the big bank to cpu-big0 and the
little and CCI banks to cpu-little0, following the equivalent mapping
in the ChromeOS 5.15 driver. With this change, the CPU and CCI banks
initialise on Magneton.

The downstream build also disables the GPU SVS bank due to a separate
calibration problem, which is not proposed as part of this fix. After
a clean boot with both downstream changes, 13 of 16 big-core OPPs
were reduced by a mean of 19.1 mV (as recorded in our test notes),
the GPU OPP voltages were unchanged, and a 10-minute all-core stress
test completed.

The source mismatch was also identified by inspection of upstream
commit 292ac9b693fa0ccb541abb54c60a8507507ce364. We have not
independently confirmed reproduction on a clean build of that commit.

Tracking issue:
https://github.com/macg4dave/TillyOS/issues/31

Driver:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/drivers/soc/mediatek/mtk-svs.c

Device tree:
https://github.com/torvalds/linux/blob/292ac9b693fa0ccb541abb54c60a8507507ce364/arch/arm64/boot/dts/mediatek/mt8186.dtsi

Downstream test notes:
https://github.com/macg4dave/TillyOS/blob/0e29cf15362bee536fdcbe3d5310f75f66d33014/docs/MAGNETON-FIRST-BOOT.md#prioritised-findings

Downstream patches:
https://github.com/macg4dave/TillyOS/tree/960f59fa/systems/chromebook_corsola/installer/overlay/usr/share/tillyos/dkms/tillyos-mtk-svs-7.3.4%2Bcpu1/patches

Would this thermal-zone mapping be appropriate for an upstream fix?
We can provide further hardware testing if needed.

Thanks,
Dave
TillyOS

