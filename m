Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ED6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 11:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFO23O/C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncHkRLz+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=; b=iFO23O/CRgmjCs0eGHL+i/8woC
	GHsh/wPWqxJBd724CCi4iOXKF8+7j1HkxpnvHkCfkhK2JCdbGIMtd6eEIaFXnmaBOP4AbKMQ6HMOd
	CygT420/T2zC2WcRBugKu72ZXaip1rWxc+bdGF9zaNFOmWEPBHAUI2yugn3heLxAZWu+1uMyk/L+m
	2YoDLyoemVUU4xkNh7VUlT3aNxWcwrwu+5H4Jt4F+2b0GTP0oob15gGhRtsWaoo/nqHER4BLo/FRO
	9A8XCLYjbiWBilKbs6LroxAXdQ2MN02LXgPdhS94yp8092d3D7HCNC2jaCVed12n3se9TKvUG1yt+
	PwQGGR8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaRh-000000017vv-2gF6;
	Fri, 01 Jan 2027 11:05:17 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaRe-000000017tt-393j
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 11:05:16 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so58326685e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801512; x=1799406312; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=ncHkRLz+YIQYPVGXdQbn1mivO1c+xShCThh+5SxrHG3viCorEEnrMOzqpdA2FcW24t
         R19g6LMCKfcageauzpqwvKC+xc8n2Z93UcF68l9vnIjs/TIAh/ew9N4oCa66PiXrzyXk
         ScW1kjijdqHK+CkQ5rgkWpUm8Kho5LuLyrdxHuScJT/hQxsuodU5vOU/ESFKM0S2ecPD
         XhnHaeYxhiWk1vQOPzdX/sk8PYSMd2z6UL+ljn1gqXSDtnig4wCMeZYy9susvkkQm+yS
         Hm47GAp5LXfwGDhoIZ+JeIGsR/+TLvKaQoM5Fbr8O4gcOdCaA2x1SzArI5F7DF3R7iBP
         2Kcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801512; x=1799406312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=uFc6jLyxnpzmw6b+g/ySbjPzEuPS+AcpC6/XRO9DhUB/jyE1RuwdtkJ2x6onZFJP0F
         NPJPf+i3gm56py+kFjz2PAO/GFMzCroOHWX+ArCreLnAa/xZI10qSw/wvdMdV1zoqgOH
         TpzTh+rQZY3YTpIZ/jxPmqXrH3Jv8LcVrrQsSrmZ+PY6v8LF5Fd86s8YlhYLua8KmJm4
         ugtuR/iKyS/PSMoPtneHjNKAMzffqrCaqrMkbN7zSHC3ya1YyIP6OfnLF5SnZqGGqCum
         +TB0SB4Q97aoxc3vByf6+QmVB4iBQvu7dtWySmTWesPmXZlwpp8pJwQyQZSYOGkQJ6k/
         VsTQ==
X-Forwarded-Encrypted: i=1; AL+hErF8ttdV8qOj5vYiKC9VPB7zPiDj1ysFQDKWzzuubGsuB2x7QHMdCRuocrHoWB+5qCAzCL1QCmWm8Dyz2KeAevI0@lists.infradead.org
X-Gm-Message-State: AB4q+uF3PDTJEAOYQyajlytTnYFntoV/1AAimy3oh8ToQryvWCLM0OdU
	Qy9ywYzwX/wH1W6Wa8oFdJOE0WLHbxb7yFSTX/LcuKlO6TFVs4C8JAX5
X-Gm-Gg: AZFdTZdCbFCcHIw3zLToNomyZ3MmgsMVheFa0DPDUyTuooLHiTzxFGRESLzv4L1RBNm
	HtmYv0ICDJRaBpR/8J66hxGWBM9r+0q9iozzRKx2T6eC7in0Yn2nC07rFIVjAjz9jcEPJIj/LjH
	/6V/cybEzb+zyrEIgdffX7c0c/eLJUJk/Y7EaWWt4xNTPZ79bmgO55Y7BEdPoo/qUa1pN9ca0gq
	NER4Z1rc8aFXZhyPSGhX+Pcn/IGwxDw77t/+G7FmED6rDAxsfJUeYQVCnvmZYutZxUrCTINwYOJ
	mEpQ6L6LnppNdzWsR9ZU2Lrrm6y81CdpFEpczxiBTVnAqxzRL76NBXr9FqzckR381qkLq6XeS0V
	7wY6NShWHxssf0u4Wys5ThHDa8XV6GD4WQULUCGjzICYZmgv54pI5lBb91pHw/sFtVPNkhynfrD
	+p5mdpvUmE0HIiEcoIB91J1xdptuVGDXlchHwH4sKVW7zHioScs0Dyzt2Nm6vAen/6LdUK8F/+/
	olilzbOBqUaPFeMaIiuCU1pC92kp2psezT7jq53G+hmOiTaEJMo4p99YK1noDK0ZW5ebbS0nKec
	vGvrznPSGN9psZey9H2EqnZEw901Vnlz9yY634IUxY9I0ZFcwEVmPNPeDMMYaXOthZ5c9YyB4I4
	ZOSt8O1Fv5XSIg/H59ZCaIrKBNlD0Pb8Yx6tpVkLFjYGb6OhPj7yiIjdF16N4X7cT25CXVtoqVU
	gIoqdpywtsyBhviV3LifTzvm86TkazyJ0=
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr310939865e9.7.1798801512231;
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
Received: from expensify-bounty-vm.epromvcn.oraclevcn.com ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1196072695e9.3.2027.01.01.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Kees Cook <kees@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Micay <danielmicay@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Fri,  1 Jan 2027 11:05:11 +0000
Message-ID: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_030514_818012_ECCC952B 
X-CRM114-Status: GOOD (  20.16  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The top of the user stack is randomized by a fixed 18 bits of 4K pages
(1GB), while the mmap base and the PIE load address follow
vm.mmap_rnd_bits. With 48-bit and 52-bit VA that is 28 bits of 4K pages by
default since commit ac9de62b1902 ("arm64: raise default
ARCH_MMAP_RND_BITS for 48-bit and 52-bit VA"), so the stack has 1024 times
fewer possible positions than the mappings around it, and raising the
sysctl does not help.

Use mmap_rnd_bits for native tasks. Its minimum is 18, 16 or 14 bits for
4K, 16K and 64K pages, the same as the fixed mask, so no configuration
loses entropy.

mmap_base() reserves the whole stack range. At the maximum value the stack
and mmap would each take one eighth of the address space, and mmap_base()
could fall below the highest PIE load address and leave brk() no room.
Stay two bits below the maximum to keep mmap_base() above PIE. One bit
would also do, but leaves only 1.3GB between them with 36-bit VA; two
leave 3.3GB. The one exception is 16K pages with 52-bit VA, where the two
ranges already overlap at the maximum today. The defaults are not affected
by this limit.

The cost is address space: mmap_base() is about 1TB lower at 28 bits and
8TB lower at the maximum, out of 256TB. With 39-bit VA it is at most 16GB
out of 512GB. Compat tasks keep the fixed 8MB, because their address
space is small.

Daniel Micay wrote a similar change for linux-hardened in 2017, linked in
the issue below. It has no limit at the maximum and also covers compat
tasks.

Tested with 4K pages under QEMU, by reading the [stack] line of
/proc/self/maps in 250 (48-bit VA) and 120 (39-bit VA) new processes per
setting. Random stack bits:

                            before   after
  48-bit VA, 18 bits        18       18
  48-bit VA, 28 (default)   18       28
  48-bit VA, 33 (maximum)   18       31
  39-bit VA, 18 (default)   18       18
  39-bit VA, 24 (maximum)   18       22

32-bit programs keep 11 bits, and no stack randomization is done with
randomize_va_space=0. A program that uses brk, large mmaps, a deep stack
and threads still works, also when built with AddressSanitizer or
ThreadSanitizer on 48-bit VA at the default. ThreadSanitizer from GCC 13
fails at 33 bits with and without this patch. Other page sizes were only
compiled.

An AI assistant (Claude) wrote the patch, this text and the tests, working
from the KSPP issue.

Suggested-by: Daniel Micay <danielmicay@gmail.com>
Link: https://github.com/KSPP/linux/issues/279
Signed-off-by: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
---
Not addressed: mmap_base() and randomize_stack_top() each read the
sysctl. If root raises it during an exec, the stack of that one program
can end up below the gap that mmap_base() reserved for it.
arch_mmap_rnd() reads the sysctl the same way.

KSPP #279 also asks for x86_64. This patch is arm64 only.

 Documentation/admin-guide/sysctl/vm.rst |  3 +++
 arch/arm64/include/asm/elf.h            | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 18dd0ac9e..a2dc844c6 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -610,6 +610,9 @@ resulting from mmap allocations on architectures which support
 tuning address space randomization.  This value will be bounded
 by the architecture's minimum and maximum supported values.
 
+On arm64, this value also selects the number of bits used to randomize
+the stack of native tasks, up to two bits below the maximum.
+
 This value can be changed after boot using the
 /proc/sys/vm/mmap_rnd_bits tunable
 
diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
index 5a0bd3d38..fe78c38ed 100644
--- a/arch/arm64/include/asm/elf.h
+++ b/arch/arm64/include/asm/elf.h
@@ -131,6 +131,7 @@
 #include <linux/bug.h>
 #include <linux/errno.h>
 #include <linux/fs.h>
+#include <linux/minmax.h>
 #include <linux/types.h>
 #include <asm/processor.h> /* for signal_minsigstksz, used by ARCH_DLINFO */
 
@@ -178,13 +179,19 @@ struct linux_binprm;
 extern int arch_setup_additional_pages(struct linux_binprm *bprm,
 				       int uses_interp);
 
-/* 1GB of VA */
+/*
+ * Native tasks follow vm.mmap_rnd_bits, whose minimum gives 1GB of VA. Stay two
+ * bits below its maximum, so that mmap_base() remains above the highest PIE
+ * load address (except at the maximum with 16K pages and 52-bit VA).
+ */
+#define STACK_RND_BITS			min(mmap_rnd_bits, mmap_rnd_bits_max - 2)
+
 #ifdef CONFIG_COMPAT
 #define STACK_RND_MASK			(test_thread_flag(TIF_32BIT) ? \
 						0x7ff >> (PAGE_SHIFT - 12) : \
-						0x3ffff >> (PAGE_SHIFT - 12))
+						(1UL << STACK_RND_BITS) - 1)
 #else
-#define STACK_RND_MASK			(0x3ffff >> (PAGE_SHIFT - 12))
+#define STACK_RND_MASK			((1UL << STACK_RND_BITS) - 1)
 #endif
 
 #define COMPAT_ELF_PLATFORM		("v8l")

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0


