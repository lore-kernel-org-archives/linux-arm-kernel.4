Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C03B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNdJSq6G;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2IJk8ctW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/5lbgjF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=; b=oNdJSq6Gcs4BgCiDBNv9U34rT8
	UyHRcJw0YeSj+D6+AyIZs6UjX1VFtemrlkahQ4+BR4vaH1ipRVgyzParts5ZjHyyXw5aXhlq5pp/C
	33wgk+/SCmFfCiawc2pCJAn5br1sG57yp0T3Y4AxvuhMNzgnNsdUlqQGcalmbqNf1dQLR1q1Q6Xbb
	1jWX/0pYcoBh056QgsFv1LBiOPCb4AAzKVLzv1MXntUWY/s/swZHPZsqh+SsmbV6O6p1OKtYiutTS
	PGklXwPAvitqdjqlZHLo7ivccZw/vgyXXxQkNUxQaApOAZfITMv2nw5k7ebkjyIWlWrNHOTqCX+tB
	xdC05BxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVDF-000000057i4-1HKd;
	Mon, 07 Dec 2026 09:40:49 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVDC-000000057hj-44fZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:40:48 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796636444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=;
	b=2IJk8ctWmueQuYTj9uqkjQhbZWhr57OwPHHR5XpOp2j6UvTVtJEAVFZM+R3AOuZgokrXeo
	XIlA8RQq8dM39iREH9CzolwDVTTu+hdY8Yy8U8cWBcMbjqQM76hunwuXovbU66KI24ttSg
	+Yz6KLAtU3TpKmXGQVjZ/w/B3XSLgDJHugHbcJuXh3cNAqVXVNk0/Qi2OxR+v1yfk7R0Zd
	ZQ4F6Hmgq2K0j8OrdgYTtlpFfvdO0HQcGSogvjjLVeliWPhu4MAmN+T4BcdAPZMHbVqqX6
	hgRFk22bWIF8+x1m+822Qpx9d7GaTNmppfo/EsjFwY1j6WrYYz7CHQ6Kq8bNFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796636444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=;
	b=/5lbgjF6ahMRToVkKCHZXsxzitk4QHDpfWCFD7XaOBK2bWM65YkTEkcLZKgRRF+SkAVD2P
	92CnYkl+GOIhw7Aw==
Date: Mon, 07 Dec 2026 10:40:42 +0100
Subject: [PATCH] arm64/vdso: Drop the special compat vgettimeofday.o
 handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NzQqDMBAGX0X23AUT0ih9ldLDatb2A//IWimI7
 27ocQ4zc5Bphho9qoOy7jAscwF3q6j/yPxWRipMvvbR+brhPdnCkqcYuPtiTGyY1hEDetmKy+4
 ubdNGH0MQKpU164Df//B8necF+DQAEXEAAAA=
X-Change-ID: 20261207-vdso-arm64-build-simplification-15a87862644a
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796636442; l=2662;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=fbe3RSgSIbAkJFaPGbXuUG4Flrn2OK0yB6WSailwXZc=;
 b=bLUCL4SvkiU2+qbr3qqeMFdw7syJgW9DfsdQiBg8ilbtLWkFtqTta8nCUHKKOspadM+U90xfx
 VgabZrr/3fBAHjzUkSXqYnqA690FCGuRWwHgUsWY6J7tKe/lOX7X5uS
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014047_148522_4DD52CAB 
X-CRM114-Status: UNSURE (   6.94  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the removal of VDSO_CFLAGS_gettimeofday_o, the special build
command has become become unnecessary.

Build the compat vgettimeofday.o object with the generic rules.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Intended for the tip/timers/vdso tree.
Follow-up to https://lore.kernel.org/lkml/20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de/
---
 arch/arm64/kernel/vdso32/Makefile | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32/Makefile
index f521d5e4b5cd..6455a0241983 100644
--- a/arch/arm64/kernel/vdso32/Makefile
+++ b/arch/arm64/kernel/vdso32/Makefile
@@ -92,17 +92,15 @@ VDSO_LDFLAGS += --orphan-handling=$(CONFIG_LD_ORPHAN_WARN_LEVEL)
 munge := ../../../arm/vdso/vdsomunge
 hostprogs := $(munge)
 
-c-obj-vdso := note.o
-c-obj-vdso-gettimeofday := vgettimeofday.o
+c-obj-vdso := note.o vgettimeofday.o
 
 VDSO_CFLAGS_REMOVE_vgettimeofday.o = $(CC_FLAGS_FTRACE) -Os
 
 # Build rules
-targets := $(c-obj-vdso) $(c-obj-vdso-gettimeofday) $(asm-obj-vdso) vdso.so vdso32.so.dbg vdso.so.raw
+targets := $(c-obj-vdso) $(asm-obj-vdso) vdso.so vdso32.so.dbg vdso.so.raw
 c-obj-vdso := $(addprefix $(obj)/, $(c-obj-vdso))
-c-obj-vdso-gettimeofday := $(addprefix $(obj)/, $(c-obj-vdso-gettimeofday))
 asm-obj-vdso := $(addprefix $(obj)/, $(asm-obj-vdso))
-obj-vdso := $(c-obj-vdso) $(c-obj-vdso-gettimeofday) $(asm-obj-vdso)
+obj-vdso := $(c-obj-vdso) $(asm-obj-vdso)
 
 targets += vdso.lds
 CPPFLAGS_vdso.lds += -P -C -U$(ARCH)
@@ -122,8 +120,6 @@ $(obj)/vdso.so.raw: $(obj)/vdso.lds $(obj-vdso) FORCE
 # Compilation rules for the vDSO sources
 $(c-obj-vdso): %.o: %.c FORCE
 	$(call if_changed_dep,vdsocc)
-$(c-obj-vdso-gettimeofday): %.o: %.c FORCE
-	$(call if_changed_dep,vdsocc_gettimeofday)
 $(asm-obj-vdso): %.o: %.S FORCE
 	$(call if_changed_dep,vdsoas)
 
@@ -136,8 +132,6 @@ quiet_cmd_vdsold = LD32    $@
                    -T $(filter %.lds,$^) $(filter %.o,$^) -o $@
 quiet_cmd_vdsocc = CC32    $@
       cmd_vdsocc = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_CFLAGS) -c -o $@ $<
-quiet_cmd_vdsocc_gettimeofday = CC32    $@
-      cmd_vdsocc_gettimeofday = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_CFLAGS) $(VDSO_CFLAGS_gettimeofday_o) -c -o $@ $<
 quiet_cmd_vdsoas = AS32    $@
       cmd_vdsoas = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_AFLAGS) -c -o $@ $<
 

---
base-commit: 0ef5df43c14cb696be5c22964a8e01ea7c6feaa9
change-id: 20261207-vdso-arm64-build-simplification-15a87862644a

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


