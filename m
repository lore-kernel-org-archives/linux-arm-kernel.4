Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19236606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4F5lw11;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iN10Rcy8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=; b=f4F5lw11mKI570
	kfdVf3DwrPMV9RVS5eA2LG6Io3a+c72ZrundC4URoW6AgS53+N0Wuvw0kdB4XF+XKvJZUuzSjZcKy
	5FyE5uosEpB8H/lhuTIPufIvfdHTB3E+4Vc0K2AgGB9whNDHujMjKmIFMQ2DXmr/D/HpRQ/jbdBmU
	sQ0RtHGHGeQDS0m+thV2N0XvmdXN5vZ3cigku7l5hpzcGGGd6OUFhYlmr+pXKZlcXEKtnBqIdPjsU
	VVo7oOs5xmvqDHUso69Kc5yeCbHracoNjOEU/vwhQE5I9tfcn6L7cTE3Kmg0I8O9Fvn54c6YFFiLb
	WPmucUUJKuyupHIT+/IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVhQ-00000000qpM-0LjV;
	Fri, 04 Dec 2026 15:59:58 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVhM-00000000qoY-07sN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:59:50 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f07a960666so11147355ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399987; x=1797004787; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=iN10Rcy8WLMh3+chehks74oyXuppspmf3Q/hLY4zR3ZdfaWwt/NcqJCZGpfvDzCnIr
         M77eTPeqXponhavCaYt8BtuuKPL/hK8d/H0IsZndQdWM7RM1pEkoqvdO3FEINwVcfgNG
         WrVKl/tB7DRzx6yZa7+Lult7n2K6UlkPnWPXxMpb7kemBq47K70Z92PIhbSr8pKE1+qB
         LhX65ZkMvwMAvQd3fZOv3VIRQl2BXdiJzJwFY6XdpLcuEqq/ojzqcLHCLasLh6bJiSLR
         mVfAva96XzUkPSZb7CqolbH3IxKEWmcCalDx5STKXQk8rKvZP43MB1dgSNUsxUW5dTkw
         iubQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399987; x=1797004787;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8uySvOujxHRqbMuS/XE26/YEZ0rIphncB8y2333cv4=;
        b=iMj9gaddPn4gAy39tpfV91OiZip3RmhCdE/dhdhk/UkZuDG0GubI5tU2Nx6PpfU6ib
         FanYXWEk4C4Lfr+crbfOEuYqjNmD1i0O60TRsYuVQzKlEjukfZR2QoS0fQGi4Q2BiwWG
         e9GA2fMCYrPKR7rLWufAiCEMiUiUbVX0r232oBz1LndwZFfKcmfyCriLmbA/KAbap9Qp
         6o5pj4ixVtT3NMbFIzGV52RyJ3eNEc7XgwbpSldrAMHiX+ZoCiEtbGn/8MBGPzTFFs5p
         Ir84HSUv0/a10YkitpW/cQHi0fkSkMDYdJq9larR+phaHu9g8/uqH9qAV/4G4CyXtuw+
         zDWA==
X-Forwarded-Encrypted: i=1; AL+hErHiUn8W6mIOZwHcaLmZ/rQLAsEgKvd0Zs7JXYYrT7EZHMZSp3DnA2elFMAr2mMQ8HzmNDh90QV8fyFMSM+6lbJ3@lists.infradead.org
X-Gm-Message-State: AB4q+uEOELzULEIfb4uN3aZ8YI8LsXc1LmimbeQ/Rf9zhI5O+1cDdR1S
	ulW4OwicMQ8tDt1aR7EPSbMeAA9WNrr9D30UNwRdnmClZTOFQRugUNlK
X-Gm-Gg: AZFdTZc1EdDDnD1z7xiOqfX7heTxdJmYQQj8Bitbk4QQaqDCm2cZ20MfzINtEesd/yZ
	C79ez62ASU+5ZdDUJvRzWJavcK9ydD+atSA+EaQGQpAhfkmoD4RA3ihlzInjOsDIGGyotX8nUYL
	dANKgW8RLAhTxh91lRXAI//dYZH8roxoq2VCqwZuzgNKIVZU2XO2Y9J+hF4uo4vaCok5x8WZNN5
	WAoN44dJ32Vah+BSk55NCGaKpH/fbnA+et9ByxPjzpxJmEUfaqaqxwRiQxzcsLT7jk93VBO5vBi
	sXJeKfGa0mOwGJ/7DPUfKDPG9/mfFzT2R/e1SK4H9sGLkT/FxlVPl+iqDpdIthBRKALjXl1ha6W
	0TX16EDxbQVXkuqGwZxO1iV6TRCG0+aQVjGa9MukZaZ4vdAPfjdQo2TEuJnA6GbS/irgqLJaZ41
	K61OnzSuFz4r+Exv9VAs86kga/0a43vwDSvzpPb5sS3MhZsHjsFtsR4rP3EXWC61yxJ/YTCJhf6
	GeHGeEKJd+Sq7isrRzIVyLcabD0anmjWnIAYsjttIancvWokS4D2uXB6HK82oUh8sBdBkcUK1h2
	ekAP3WP7StCKLSnOb7E0pEE=
X-Received: by 2002:a17:903:1104:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f1ba224d2dmr26660375ad.50.1796399986878;
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm15021975ad.48.2026.12.04.07.59.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:59:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Fri,  4 Dec 2026 23:59:38 +0800
Message-ID: <20261204155938.29156-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_075948_097707_DF4E3794 
X-CRM114-Status: GOOD (  16.90  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arnd,

Thank you for reviewing the series and for raising these concerns
directly. I completely understand why you want to verify who is behind a
new SoC submission before accepting it.

On Fri, 04 Dec 2026 14:09:29 +0100, Arnd Bergmann wrote:
> Can you tell us a bit about yourself, what your interest in this
> platform is and what you plan to do for the remaining device drivers?

I am an independent developer working on hardware tools, embedded Linux,
and application software. My GitHub account is:
https://github.com/LHX369963

My email address was previously kept private on GitHub (and some older
repositories were committed under a different address), which is why my
name and email did not show up in web searches. My public repositories
include STM32 firmware and PCB design (custom-psu-firmware), Linux
USBTMC lab instrument CLIs (such as sds824-cli), PCB review tooling, and
application software (BIT101-dev/BIT101-iOS).

I am expanding into upstream Linux kernel development. I started working
with the Phytium Pi V2.1 (PE2204) for a performance-oriented embedded
development competition, forward-ported the vendor BSP to mainline Linux
(v7.4-rc5), and test directly on my own V2.1 board with serial console
and cold power-cycle boots. I also recently had my first upstream kernel
fix applied to broonie/sound.git for-7.5 (commit e09a197917f5, "ASoC:
es8316: fix MCLK_DIV clearing and 20dB mic boost routing").

I intend to keep maintaining this platform long-term and submit the
remaining device support incrementally by subsystem:
1. Minimal bootable SoC and board support (this v3 series)
2. Core platform infrastructure (pinctrl, GPIO, reset, I2C/MIO)
3. Storage and connectivity (MMC/SDIO, Ethernet/MACB, USB)
4. Audio, display, and multimedia drivers once cleaned up to upstream
   standards

> Do you have a git tree with a complete port that you maintain
> somewhere?

Yes. I maintain my current full v7.4-rc5 out-of-tree BSP patch queue
(86 ordered patches with build/check tooling) here:
https://github.com/LHX369963/phytiumpi-kernel-bsp

It is a working development queue verified on my Phytium Pi V2.1 board,
from which I am cleaning up and extracting drivers piece by piece for
upstream submission.

> Are any distros using that kernel?

No. I run a standard Debian arm64 userspace on top of it on my
Phytium Pi V2.1 board for testing, while Phytium provides older
LTS-based Debian/Ubuntu vendor images.

> Are you coordinating this with the maintainers of the
> https://gitee.com/phytium_embedded/phytium-linux-kernel tree?

Not yet. This has been an independent community effort based on their
public GPL-2.0 tree (linux-6.6 branch). I would be glad to reach out to
the Phytium kernel maintainers and CC them on future series if that
helps coordinate upstreaming.

Best regards,
Harry Bit

