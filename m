Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EA1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7axBVPa;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=; b=s7axBVParZxriE+eDregzSHQgT
	00pjJgV+KKQ8BPMuaZ0PW9i1Kj88ZaDqL342yg/dxO4dRyarostKR2DDmb60MveHTtCpbrdtc/Xy8
	CxV9iga2sIYwmoU4ebWrxZOJXPth52DEKV/Czmh79cK9m/hd8fH34F3TGz/hy5h5beQ1du8XoFRxB
	Txkmy2mzQtIHFdpwtMhjpNhLq2pj3oPWhsg3KV41rm40AcQNRIWwtul/qnbgyEWKPx5gtIun+otC3
	iQmgD/m622C8udNwo3ED2RkWzCUxsooJCjEG8HA83UdFhsUVKiIyVZ5Z9PQYNeaqWTLGPvQ3jDKSj
	G2i3aAyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmb-0000000Gx8M-2vTC;
	Fri, 04 Dec 2026 07:32:41 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNko-0000000Gwpk-0G6Q;
	Fri, 04 Dec 2026 07:31:36 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=imf4gRdLPkNSEgpdqgUVlDLe468KybcdnyC3wez9t0qUE2iDkrsSpm4OYGXaqOmPPNuGxY
	RPnFpOYFNpxYQR+f14XjkcBU7Pf0l9WfFvZ360BBwx1u+H9PasJSHv+p6V1ypaH5Nsk296
	NdzTjoseO6q9PN3E4/zLEJEwfvf1e+erPBsTqJBksyve/1PoXgtMojWU7og15G8Cc7FWeN
	TJDhHShhpuu5dw2a38AfCom2bbeM8ueM5x/86m9tihKTSM4Tsu0x3tcnCuv4AQ+oOLCVM8
	QQybrCEResvfmBQerECN90LUb4mLm3rjOxuCaF1sT8vhutAtGZdxd9G2jxkeng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=BJHxzVKyAYN0+yI7rns6AB4c1x//soTyJs0xxee+ZrPBreAzTHRK3kMStHy25PQ9//z0N1
	p4kIfBH/cztpQ6CQ==
Subject: [PATCH 0/9] vdso: Directly include the generic vDSO
 implementations
Date: Fri, 04 Dec 2026 08:30:27 +0100
Message-Id: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MOwqAMBAFryJbu5APWHgVsdDkqQsSJUERJHd3s
 RmYYualgiwo1DcvZdxS5Egqtm0obFNawRLVyRnXWQXfsRy8ImkWWFLYrwjuvDeTmz1gHWl6Ziz
 y/NthrPUDpTEmQmYAAAA=
X-Change-ID: 20261202-vdso-generic-include-6330a2b3ee12
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2294;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ULQvjIh8REXByvfQnwYSVApqh4zThFcRzhYZGZfBznI=;
 b=eFcIAkzpRFJ5AF1L8nIZ4nfdwrBQ4I0p+ejezRQtNDyl4mXZ8hhuVXipZwNgrlsArchusk+4+
 pmuIr5DTa1LBGGEtvEoqrIgwi3GlB4DoCZRn+hGTzxQWVcuQUFlSOB9
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_501868_4DEE2B9B 
X-CRM114-Status: UNSURE (   4.85  )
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

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead, like it is done on x86 already.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Thomas Weißschuh (9):
      csky/vdso: Remove all gettimeofday() remnants
      arm64/vdso: Directly include the generic vDSO implementations
      ARM: vdso:  Directly include the generic vDSO implementations
      LoongArch: vDSO: Directly include the generic vDSO implementations
      powerpc/vdso: Directly include the generic vDSO implementations
      MIPS: VDSO: Directly include the generic vDSO implementations
      riscv: vdso: Directly include the generic vDSO implementations
      s390/vdso: Directly include the generic vDSO implementations
      vdso: Drop the old inclusion machinery

 arch/arm/vdso/Makefile                   |  4 ----
 arch/arm/vdso/vgettimeofday.c            |  2 ++
 arch/arm64/kernel/vdso/Makefile          |  8 --------
 arch/arm64/kernel/vdso/vgetrandom.c      |  2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/arm64/kernel/vdso32/Makefile        |  4 ----
 arch/arm64/kernel/vdso32/vgettimeofday.c |  2 ++
 arch/csky/kernel/vdso/Makefile           |  9 +--------
 arch/loongarch/vdso/Makefile             |  8 --------
 arch/loongarch/vdso/vgetrandom.c         |  2 ++
 arch/loongarch/vdso/vgettimeofday.c      |  2 ++
 arch/mips/vdso/Makefile                  | 10 +++-------
 arch/mips/vdso/vgettimeofday.c           |  2 ++
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 arch/riscv/kernel/vdso/Makefile          | 10 ++--------
 arch/riscv/kernel/vdso/getrandom.c       |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/s390/kernel/vdso/Makefile           |  4 ----
 arch/s390/kernel/vdso/vgetrandom.c       |  2 ++
 lib/vdso/Makefile.include                |  6 ------
 22 files changed, 31 insertions(+), 66 deletions(-)
---
base-commit: c18138e0f879f98b30de2e6e1ffa916d28630c0a
change-id: 20261202-vdso-generic-include-6330a2b3ee12

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


