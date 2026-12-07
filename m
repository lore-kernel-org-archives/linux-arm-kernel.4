Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCD4606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8TePMIV;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=; b=Z8TePMIVBxIr1Z77QOfBwlSIn1
	ifhZPkQ1TRS88oB/TSChBuK0iwg0Qh48xVhtkvB53iShVIb6pGYF3WAKOucGSae/nB44PpdCK+ox7
	smBekdPTp0YdIXsJKQMGdMgPPixjn7bo0SgmtVLUApnUVHFrxKGjtbrBD1Ws+AOhmIWFpj9wT4A8R
	OKvcBwbSejMQgwRV9TgqSa4s7IWdkkOUY09fJuSgPxkvuEDATbnhUVSJeS9/SEtHdl4xj4lh6OS1v
	l3LzwrPtNtz7vpSd/psp1EdgKbqpW0PTNo4MOMDW8qI2dbkkBAwDIt26XPOr5XSNCtJJCrSpX0Vb0
	bJtREl8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUb-00000004zlF-35mZ;
	Mon, 07 Dec 2026 08:54:41 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziC-2pYK;
	Mon, 07 Dec 2026 08:54:40 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=gpp5s2nDqqvuXCqLCBtXIQHbF20HlbwgpE2Y6CZ1twsTmE/7p41maa8j6f719AE5Kr4Fpm
	tjj0+NRwMdD1nPdKZv9IrDFxDGT3Jhxt6mqm9TIEDPmb0EED38+k8EX1I0NYtmnYUhHJOP
	yvoJQfIN/E41uV+N3slBvw4J6ZXU+/7NjBnu2eLLnpcnHT7rt6/sonWvxmgcKG1PaP9QA2
	fKpGB19ffXv182LoKoK+fKBMVoy6Ns6HUmNADRTYbfi/lQhlY6Vc+jhDlgdgXwZkgxGaCg
	TEhIwV6cpXLrdJ4YlsgaJmsAO0p8+sMosDOToUW3o8LtbTJnAz9R3ZYf4t8e+g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=NC98ej4YW+vKzgofKcEZVq1ZgaWFLEraIU/3Kf+F4E2jEp8K+5TgSOPA8HIzLXEliX5trC
	oJSNRW/bORNnHrBQ==
Subject: [PATCH v2 0/4] clocksource: Drop the inclusion of
 asm/clocksource.h
Date: Mon, 07 Dec 2026 09:54:19 +0100
Message-Id: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU07mAZdeQ/DAtupTMSWtNBgC
 He3krhz+V7y318hUWRKcKlWiJQ5cfAF8FCB6Tv/IMG2MKBErVDWItsURJdewgzBPFOYoyEhtXZ
 no9CitFCmYyTHy569tYV7TlOI7/0lq6/9BU//g1kJKbTrqKm1w0bfrwP7eYrB83K0BO22bR9w2
 s63vAAAAA==
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=1953;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=EJE7Hp0Zs4E9OtpjG0d2WLeLidLniaLUVkhWAs/ypp4=;
 b=ov3Jc3eSQWEbTWaEpe1CaWuAAabA6AGVxFERRjiWPNHqRZ8wVGVRBWkfaZkBA8Ve+w9db5F85
 2V2OQ5MIYCABfyKCykNOO65qw3ICNchlXgBiHks/zey8HKXSIQiAqYU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005438_856819_B6523A95 
X-CRM114-Status: UNSURE (   6.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
includes this header all other architectures are force to provide it.
But on x86 all users of the header already include it explicitly,
making the inclusion from linux/clocksource.h unnecessary.

Drop the inclusion of asm/clocksource.h from linux/clocksource.h.

Also remove all the now unused architecture-specific files.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Changes in v2:
- Avoid build breakage for hyperv_timer.c with a new commit.
- Pick up Reviewed-by from Christophe.
- Link to v1: https://patch.msgid.link/20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de

---
Thomas Weißschuh (4):
      MIPS: vdso: Drop the inclusion of asm/clocksource.h
      x86/vdso: Drop the inclusion of asm/vdso/clocksource.h
      clocksource: hyper-v: Explicitly include asm/clocksource.h
      clocksource: Drop the inclusion of asm/clocksource.h

 arch/arm/include/asm/clocksource.h        |  7 -------
 arch/arm64/include/asm/clocksource.h      |  7 -------
 arch/csky/include/asm/clocksource.h       |  8 --------
 arch/loongarch/include/asm/clocksource.h  | 12 ------------
 arch/mips/include/asm/clocksource.h       | 11 -----------
 arch/mips/include/asm/vdso/gettimeofday.h |  1 -
 arch/powerpc/include/asm/clocksource.h    |  7 -------
 arch/riscv/include/asm/clocksource.h      |  7 -------
 arch/s390/include/asm/clocksource.h       |  7 -------
 arch/sparc/include/asm/clocksource.h      |  8 --------
 arch/x86/include/asm/clocksource.h        |  2 --
 drivers/clocksource/hyperv_timer.c        |  1 +
 include/linux/clocksource.h               |  4 ----
 13 files changed, 1 insertion(+), 81 deletions(-)
---
base-commit: 58729932fae6f6c2c326b82f4cf1ad5489a7ff96
change-id: 20261203-vdso-asm-clocksource-066f9c12d20d

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


