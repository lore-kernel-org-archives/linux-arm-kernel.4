Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C928606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rgo+SHuB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyEyt/RQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=; b=rgo+SHuBOP6Uq5
	IplkORevuyqBBJJ1JdmgfyEmwcfX+5A4EXB0C6VFiSAuK2YKnGi1QSkLOIOby2TjaBmMsHxAHibfP
	c9Ix/l+TdZd/ieIMBYvC/lcd3r5zkIf7Z1AgJsqM09osFE5kQwOyieFvlb5PV3DJPXZz1rmk3TKu9
	+jXQoV70W1YTQFIjPTZg7khOES+GJ8MClsj+d30AIHgNAIoIAeVw4yPnlf4i+bB5oCV2UHIoPyKVI
	kr2Ahc6qIAwYTNHxdu6FThPLvq+4SBAgZI86QN29Ugf53k63/fOihsZQu7HKyoIKybIg1Iho+iXvt
	bsr+QCsu1nj4Ss4qs3xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHl-000000081Ox-0ko0;
	Tue, 08 Dec 2026 02:50:33 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHi-000000081LJ-1qOh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:32 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so87386a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698229; x=1797303029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=qyEyt/RQwmOIg6K8qyU6LZkyc0J1ci+FlRcocephgjxGPPLVDk8ZAJ0ntuIp4sIBoU
         7iFmbfRGIOMkDPRBUQVL0Ax9583unujma1n2HIAlgKPKNnNy8Zhi2aqHPYUC0kjI3KSL
         KIGsf3yQG9+eSOZRRmIZLm7UfAu1Dg/UgGbKmXw86156aQSbyJFDMloFUCY5IEExfHrb
         DQHqn3y3kWrEW/97ElEJlrB0kyvVPSc8Oon1tTbqfXzn/fbJks1KB38UMNxjusY9QsQt
         GQgSs26Ql3ynjnyFdX2JLtlZATncmzc6e5GtEXC4zusdks+AxA1yItk1zTrJum4WDIWk
         Ng5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698229; x=1797303029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=lKra4EOTG9/auXvYIFHRLykEOu0xI7VsUlDlXF5H5I+Mb9wH0gNPoun/bGesQMUa1/
         Ce07VjMvz0SdZC23wv9dePc5oPEZ5jHqJAWUXI3UUC0ILj8SGPHZwJt4uqH5PxLWHZAJ
         uGHePj7lrb8GFZ++ST339IPrKiS1peee6mVF54E96mu3Yt4HwPoTN9aXZuIMP4togJoS
         IrPypJXOei+X9QFabXTg23vvOMqAj2dU8G8MV3ApetLdSnQYALR0xrOzVULdmv9V10FF
         BOP4M4iNb1L8XNQCjHXEsRMdgg+PEoWBdDvyvvMAdAvNQiMpqHZKWWu/Ug+2tO52P9+V
         uwjQ==
X-Forwarded-Encrypted: i=1; AL+hErEkjkV9YrL6SmXq8wbNT8PdcP6xfFKOPqIUbzgyUSVLgkU15AaZvTR8s1pb8ARlj4UgH7zXfi16YDnsr9s/yRWC@lists.infradead.org
X-Gm-Message-State: AB4q+uGDyGNj+SCcnuMa9Xumf32ESGLEkrxLYB32zjHF528MrEMSYG8M
	XwyQZkSLYcHrl76y+gLKW0gmMTP3Z6zd+lIijIxtn8cAmvbsBI5jlIpf
X-Gm-Gg: AZFdTZdw6q8zPB2kwPryNyxQSkR6G+NOJvQjyifRNzCBLY9Ju8iQ4xhOnwW04wFIYl9
	pU5mpbvHtIHU2gQab7hPZEioxmdVlKpyaypKsKSloGmssr0O1+A256czT8MjBTTQSOixjXTebJo
	un6a//k1s6VgLyNhxGgHAFgpfF5YmrwR+UZuI7f7ZxYKy0x24tjVjlSygJg2M4lDSo0W0Ruea7W
	s5AX730fATOpCpRJM79nyO0FFqIwfddjbovlGwcpx81Xvf4Mscq7fKgdPRpd/JKgmf6VNTlSJrq
	HwkDA6v0VQ024GwmelCPHlAs761gK2qAZdzzyi9o2gak70MXOmFYDE/odiqrzq4OWbhL5tbYjF8
	oGYsXqvVmWkYNMaP2CIZhJ/FT20/eqkcgpRNuj6wP2NC84KFD5vlHYjm18l5K8S/MfIJLSMVOsK
	rLvIvVWi5PaFBS9UDp4bo03sDEn6fFdVJcFBHh8plSWvsqUnYmF1uYXph14WJUVDs0ein44OPha
	wKt5YVYfLIzh4449MUb8F9gQ4X19HDPy/DaYCgPy9U19EILYnwor0rJCZVY1tF99g/Z39ewKXWG
	RtVvmevQT6fBdt332S3W/Da+ydneL1yzUCajLrdqTg==
X-Received: by 2002:a17:90b:57eb:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b5e056759amr10729177a91.7.1796698229283;
        Mon, 07 Dec 2026 18:50:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:28 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 3/8] crash_core: serialize crash header preparation against hotplug
Date: Tue,  8 Dec 2026 10:49:27 +0800
Message-ID: <20261208024932.2843062-4-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185030_489953_F0FFF896 
X-CRM114-Status: GOOD (  16.20  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

crash_prepare_headers() counts memory ranges before populating the
allocated crash_mem array. The weak implementation used by ARM64,
RISC-V and LoongArch walks memblock.memory, while x86 performs the
same two-pass operation over system RAM resources. Concurrent memory
hotplug can change range source between the two walks and make the
populate pass overflow cmem->ranges.

Take device_hotplug_lock when preparing crash headers during
kexec_file_load(). The x86/riscv memory hotplug path already takes
device_hotplug_lock, so call __crash_prepare_headers() directly
to avoid recursive locking.

Sashiko reported this issue in [1].

Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/kernel/crash.c  |  2 +-
 arch/x86/kernel/crash.c    |  2 +-
 include/linux/crash_core.h |  2 ++
 kernel/crash_core.c        | 17 +++++++++++++++--
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
index fe5a4b306aae..ac8df2edf2a7 100644
--- a/arch/riscv/kernel/crash.c
+++ b/arch/riscv/kernel/crash.c
@@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df..bef008a0cb22 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..28e7a81cf263 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
 				       void **addr, unsigned long *sz);
 extern int crash_prepare_headers(int need_kernel_map, void **addr,
 				 unsigned long *sz, unsigned long *nr_mem_ranges);
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges);
 extern int crash_exclude_core_ranges(struct crash_mem **cmem);
 
 struct kimage;
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index faa0f22dbb41..43c0bb0ddc8f 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -15,6 +15,7 @@
 #include <linux/memory.h>
 #include <linux/mm.h>
 #include <linux/cpuhotplug.h>
+#include <linux/device.h>
 #include <linux/memblock.h>
 #include <linux/kmemleak.h>
 #include <linux/crash_core.h>
@@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
 	return 0;
 }
 
-int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
-			  unsigned long *nr_mem_ranges)
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges)
 {
 	unsigned int max_nr_ranges;
 	struct crash_mem *cmem;
@@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
 	return ret;
 }
 
+int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			  unsigned long *nr_mem_ranges)
+{
+	int ret;
+
+	lock_device_hotplug();
+	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
+	unlock_device_hotplug();
+
+	return ret;
+}
+
 /**
  * crash_exclude_mem_range - exclude a mem range for existing ranges
  * @mem: mem->range contains an array of ranges sorted in ascending order
-- 
2.43.0


