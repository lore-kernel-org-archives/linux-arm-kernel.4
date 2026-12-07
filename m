Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9001F606A6BD
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vfgnvkRp;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C6baG0jD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=; b=vfgnvkRpY4yIJvCADVszisnIGD
	1DaJ5qk1EZRFmDtgKlD1hXHa6C1bCdiczoRHnr4phQJUbx9EEc+gzwCtAJuWfu/9T2IJROquvb/wL
	QIDUJT730dILoVlCVpoT79dn+S2+6roIka0UpwE8Q+MGE1+NOFdmc5I2W/HNzejCZkpjuk2yIX02Q
	0YbCpdCH7Mg3nnUizEy8QdJcU4QI2BvITZTkP5bsKGbTjXgpZ/7k9az+Odot/2pyRwMrD/PD0tvMw
	NA7RQlflBJQ1ZLTg6AGqhb/c6T2Uz5PMBm6kxj+C8Dtv1RKH3EXJuz1YMWDiDk9V03CmuQMfcrbkq
	6EB57MZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEt-00000007QMc-3uWj;
	Mon, 07 Dec 2026 21:27:15 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEc-00000007Pvb-3dfy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:27:12 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-386c3309469so224252eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678818; x=1797283618; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=C6baG0jD1zjgzs9JcZSD3Xe6aBjyt5jXz62WRQVqpj+ic07F35SZbyWOHfkNYfzB9n
         kObEvXWtGJu4Rj/AbEdc/MvAV0dxoig/ebpSbwdF9zfACbieiNie0jSJ8lbK8Y9VGHpg
         yJ8cJPDzcFtmKcDYnKT0kFFyfezNh4GKsi0hIkhlBAJi9HFSpgKc2EpvRDW0na13fxKQ
         IUe1s2tjf7J8j0DkahsNvEuRe3Atz45C4iYO9BgaOJZpbYPpnhKHvkhBFbPn5subLK5L
         hnyflczeOQ2kUNiSoKGCS7BHOqnBVd6lPSnaYwMqqRRhoZF/z95gVo9Nqvp8X8ii+0Rb
         tduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678818; x=1797283618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=Y5weAKkXcoRTG1MrcUbXUBJRGmAyI/Ewd9XACIXFeqLwzx7RXifGpl0+6Y1UHNBYq/
         cI+uqGLmK8E/F6EWBnoQNdUpjWrx/5+bl8MoS0GEi/9XBSMNEOnQRn6l3Q4QKZj5F5Yt
         IOYNqjv/b5UDIjyRTy4gfC0EUOr3rOLomwsXy/dTP4Kzu0fePsDcusBEu8cYG2/WPh/8
         jR/Bq4xQ278LHlCUdsfEfrcHHPv65iI2p1Mso1u2dGygr+4kQYgcsDcQHi2MlPeeGRsJ
         vvx8oGJDsqd1eBLs8AVU6NUaD2UFDOJJ5Ns/1QBo1RuO5v1uqHDb4Ocv22qIrK8WTF8x
         4X2Q==
X-Forwarded-Encrypted: i=1; AL+hErEkXgRHWjEW6Za+YzInUl8O1xyyxrP2aQEzXr+B0o70YjuWm8ZmFZoiHlnuz6EFb882gR2qBiOfzr1XQA+/2DmE@lists.infradead.org
X-Gm-Message-State: APuU4Z+3pleYikxzwVptYbPoJ2WRzDrDvxuZH6MC1fMXWuWtjsfK9jC9
	EE9Tf0SomUZlnOnvpvz9eGzIZaApxN4l3uGv6CzahCNFQL3cOVSjGGu7m1riIaY/n9hitgVZIni
	FPcpT8ujIow==
X-Received: from dlgj7-n2.prod.google.com ([2002:a05:7023:e47:20b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:438d:b0:1b5:c1c7:6a48
 with SMTP id a92af1059eb24-1b5d72399b2mr18509327c88.26.1796678817601; Mon, 07
 Dec 2026 13:26:57 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:25 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-9-irogers@google.com>
Subject: [RFC PATCH v3 8/8] MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132658_957304_6382EFCC 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, and future
ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d127c53343fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9497,6 +9497,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29285,6 +29295,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
-- 
2.56.1.987.g2ec0ab4260-goog


