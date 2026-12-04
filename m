Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9092F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PqFFIdkR;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ll0HqO8q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b3o/jYFF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=; b=PqFFIdkRwiTBl8Gx5VotaM8KhJ
	x77vPZKd3fJmC+/iShFHzptPBCkJARDlVjq6Fa5kUshcuNu7MGaUxsKIa2gztByfsfPdSskkJHNXy
	8IOSjcUiBSUEPBCVvN2Jhzd/ObBgkXGW/5BXWcI3J8Qq9ZTka+OOrIa1HIDo97PjkuzJROlKo2a2c
	DPE3Tdy+0bD4qs9e+xaL7GMP8tvEv0w6MqPGFVxik+74lDkepgq1SDBccrKQ/oEv645JYpGXKWnYs
	vB9QdQ2YZG8fYFVpt8uybvfYb7R1jcy4WLaeTAaYO/svthiF0XLa1Eb9hlIjHdymF9DjO/9/uDTL6
	x2YfeVcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhg-0000000Gvl4-0BT0;
	Fri, 04 Dec 2026 07:27:36 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvbz-2kBi;
	Fri, 04 Dec 2026 07:27:33 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=ll0HqO8qQ9fxCVX/diYfUt8nUwIcD5trztRyfVmdbKkiUBW2uXBnk6Pj6bXHmGC196VnBr
	/hfV61jn2J9q2Vzom/g6CUQK+KD9nwH+i7JlLNZvmqPcYb2ZsGybg6jnIJG5BcpYUaHd+T
	V6PXW+8UL01qpXmn1hSgBywfn2lNtQ08Y/ZHiBNBjZY+zL3Vp1oRMnI4+F9PkLNmIQlrtU
	RTXlGJOFxmyH25c4eZvVOtG0SmIWnB3FwfvH9ehK3K3mW4wgTuTP1jPWufMdPVAcywgv0L
	xjLqYDt/R6ptkyweb3npN+RCVpUwm+Oxc9nFt6nPUOYrulYbDcNLeKKzlIxSSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=b3o/jYFFYGqzPCHis8E/hNFKATGhYUTXWqKz/9qs3NK7YYNQeiuzjS6Z+uOxJJuhpqym1S
	twtLDPHAVbD8shCw==
Subject: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
Date: Fri, 04 Dec 2026 08:26:06 +0100
Message-Id: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQqDMAyA4VcpOS/QZlCYryI7SJpqmNrRsCKI7
 27Z8Tv8/wkmVcVgcCdUaWpa9o7wcMDLtM+CmrqBPMVA/oktWcHJNuS18MfKr7KgjzG/OFAin6C
 n3ypZj/92fF/XDWtzK1JmAAAA
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=1589;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=UN8saOYIdccXe5JDbV2Nc/exupgJ4bqmYkC1E7FVvdI=;
 b=DJLoe9y2QL82vYYlnrkT7rF71wnMe1mZQFshHrL6wfh+64gzGa96kCZmfPbBpdgaYMYwehYq1
 ubx4dWtxi1SC+1N3DDnqn6aAZYg50CRAIIKVz5u3sFyGWsr4hlBqDrB
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_778251_F9102F49 
X-CRM114-Status: UNSURE (   5.25  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Thomas Weißschuh (3):
      MIPS: vdso: Drop the include of asm/clocksource.h
      x86/vdso: Drop the include of asm/vdso/clocksource.h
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
 include/linux/clocksource.h               |  4 ----
 12 files changed, 81 deletions(-)
---
base-commit: 13ce64b722d15fc70ba54dd5d4bafc99f2a1bc11
change-id: 20261203-vdso-asm-clocksource-066f9c12d20d

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


