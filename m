Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4OqPYTXD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZrvfGZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=; b=4OqPYTXD1XYUtBSd3JK2UTbAYB
	dxHbom9B054y91PRP1wD687YD/bl9K8o7RQs8tDajUFHBhjqYM2gjSkEfmTG37GHjuAhjr9zMwIi9
	IswcVjIUIUwFkt+e0mTozSfK6Wk5dCyL3WPo/4z4Tkk6cYN0iIvt9KlMeq35TOA6C6DG920F+OxoO
	LTRrvF1HyzpjZenvp0zfWW3yc0S2CvRFkLYUutaD+fF9YSOm8FuJ9X2zHPAFCYDWfEOHrjwLV6RK7
	WFIH3dMGZrg0OTbFIxPMjlFq8xhJV2FYPckuu9iW/J+hBpYWmz8d3YBQBa9NeBT0dqefmM55dgQof
	gikyMK/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQh-000000004fp-0uRS;
	Sat, 26 Dec 2026 18:23:43 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQe-000000004f6-0uSH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 18:23:42 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso29971915e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 10:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309418; x=1798914218; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=lZrvfGZCMxC7k3IKslRGvq7EMA1u4H3i41rhUbzVycvwU5lCuyvqYVI7Fks+XNOqoG
         vHeWR6Wjk29ufsIEPh0lIvlxt1SvqLGETGXVedPwpc9jnaPp0+njfKZ2m0KJRLjnvW/c
         kbUcoabTes88oJ9UU7bBeu6AlMukAcmJQUqmaGpOhH8ULUDYrSR1AEPTaTYH9tzKq1Mt
         3uYf+MvW3rAVVA2jzoaZNBmUnXzN4hGwIfwyVeLskFFk2luX7S44G6gP28ONYKhDzi5s
         UmCXNgGk8IcHf+O25ZF2J6/hWVmkMhdb+ij/7UYMvw7fF9PPCRClJPfrFjp3naQQ5IYN
         7HYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309418; x=1798914218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=KNUkSim71HzRR8J58mgVhKT8wusZu73x5mnmWsKkN2N3b/ReXw0nsNeEvzGDDgffXh
         kexWTrlfd8Qc58FWqLk3SUU7PYGIWPhMqe0N/VM3FFtLyPQ1/4AFK5ggOz6TKo06Yspq
         UaGEGYOe6ZtKf3LEH5rR+c6LW4rJ5hvb9gNcXyYMOJEZTgtOd0qSbKu+BJm2WxaoIEhp
         xA4PMBWis2/WfU1jOVNE/h5VXp+Oj06rnV/sNLnk7qB1EDhr38/KVPQfncXcLrIIj05c
         6fae/GdinKgIAHbiT1aiUgh1IZmaLlAueay4I0u3izZQcSdAMDL1pW0Gb/JqURwyLr61
         01MQ==
X-Forwarded-Encrypted: i=1; AL+hErEyNg0TXfJn/+CBovqSiU0uu3tJaR7ZP8jTu0xo0uJmyD9Q41JSlgs6fMwJeP/ejybiapP+aFKWTP9RzmdIs+JJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEWLz5YILcb9tlOkp5Zj3ai3IEVOFpPLqDnL8IWqR0NP8TrqwCq
	As46/WXFlxN0DI72EFfGXQGiK2w5t+NZmpq7HBJ2uGDsJeS8n6VGhcTq
X-Gm-Gg: AZFdTZeW0cZvSoGs2gDEdZo445fDF9N/lLzPi9SewYTh1K3PPi3rTz+hIoln32Ryz7K
	pVczDwoN2HrCGlMrAxYRBKPM/4BNOXi24CCdJ4I/ET+tigRafs26Cj7Zi4pY0OhyBu85d1O6sII
	08WxTx+lxFsDqoUyKy8TeZfef5nAAIZriuKIVLaAClqhG5jhX0+9UY8nf6c8flmZJfGFkJHDR5u
	GoNiNhRZgtsY1EySV8D/2WqGGw2/bC29vLJw3ZwvhtW1tGXKjO4vMuuxQKrZlrAvnfZE2QGSkyD
	TTXlA6JvAIbGbOO3ghMNurL9CqdxUqwJG9JhC/dHiQTD433hk57CF4do92R4kabpthwBzZpBVvG
	JWVJ8NM9KADbDWigMgD8oIbvcuPmDHzF2FgPizahsWi5bRs4zMk+1nQMFpPG68rRwkYiBLRFshU
	ONfeFZGez0I2NIbilu+IAFcfMKGh+bLfN2imcOmSXormXVly8n5sRXCd1yNQTwtsgc9qhWbHQqT
	MeHP/9MwWwUWHxrc2pTZgSUu95oX/tNpK3tYgt0jdvr9pOuEPTxsbN7cSKZLXNUIlNQpFmk43Yj
	QJcZkxonjCgG2oAFZKzHhsWllKxHCryVlEwwIY5zO7IkAJ+S5/Gy9ReI62OHVa7TBA6O9WEJIeB
	dKipn9qRxBPU9XZePOGjEBLtA/CcxPfXtcFIkwn2ZlbE5/hAb/4qZJBaO0t7jF5ILIel0IrKxff
	PKz6fa4LrcipeubeFTLCnmv4YNo4uuLsIw9MySE9pabQeac+Idby4g6EpGxEv3GGOn1uR0Zg37X
	CY=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr255840435e9.24.1798309417811;
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz. [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm18048651f8f.3.2026.12.26.10.23.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sat, 26 Dec 2026 19:23:36 +0100
Message-ID: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_102340_416214_3CE77327 
X-CRM114-Status: GOOD (  14.87  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 28187dc8ebd9 ("ARM: 9025/1: Kconfig: CPU_BIG_ENDIAN depends on
!LD_IS_LLD") disabled big-endian kernels with LLD, because LLD could not
link them at that time. ixp4xx_defconfig asks for a big-endian kernel,
but a build with LLVM=1 silently turns it into a little-endian one.

LLD supports big-endian Arm since version 17 [1], and commit
ce3267a39a92 ("kbuild: Bump minimum version of LLVM for building the
kernel to 17.0.1") made that version the oldest supported one. Remove
the dependency.

ixp4xx_defconfig was only built, with LLVM 17.0.1 and 23.1.8. The boot
test was done in QEMU with a big-endian kernel for the Versatile PB,
which needed local changes.

Link: https://releases.llvm.org/17.0.1/tools/lld/docs/ReleaseNotes.html [1]
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
I have no IXP4xx board and QEMU does not emulate one. Mainline does not
allow a big-endian Versatile PB either, so I changed its Kconfig and the
register accessors in asm/io.h for the test. That kernel boots the
OpenWrt root filesystem for IXP4xx in QEMU 10.0, and KUnit gives the same
results with LLVM 17.0.1, with LLVM 23.1.8 and with GCC and GNU ld.

BE8 stays behind BROKEN. When I allow it, an ARMv7 kernel linked with LLD
23.1.8 boots in QEMU too, with the same KUnit results as from GCC and
GNU ld.

A test on a real board would be welcome.

 arch/arm/mm/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/mm/Kconfig b/arch/arm/mm/Kconfig
index ae4ae680e..856c16d4c 100644
--- a/arch/arm/mm/Kconfig
+++ b/arch/arm/mm/Kconfig
@@ -773,7 +773,6 @@ config CPU_LITTLE_ENDIAN
 config CPU_BIG_ENDIAN
 	bool "Build big-endian kernel (DEPRECATED)"
 	depends on ARCH_MULTI_V5 || BROKEN
-	depends on !LD_IS_LLD
 	help
 	  Say Y if you plan on running a kernel in big-endian mode.
 	  This works on many machines using ARMv6 or newer processors

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)


