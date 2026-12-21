Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D8B606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2K3Vhkcj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qtUG4lbCLxgEOq92W5STmVf4ni+pqznSsHST6Cnjxhw=; b=2K3VhkcjVzQjqzKZ0blc2gjMv0
	Q9mtaAaVmwGGjSTTMtwknW4G0ZC0kb662uFJkRJ2UavnuzGwRi66ofs/P547dw9BXB/mj1EyRh6mf
	79gGQcm3WLaDXbwN03bed3cWTWue1wgrJtEYVO1va9eiiZIysyZqN/RkSpTfEkarMefo3bPzpsViA
	e6NVvrzoTnr4YZCR6J1AmotuzGtIDq43ajQyOj4BhEXqnD7u1SFrA/IbO5qZXe1IKyf3mX46f8cxu
	RAvet93b31JElhwmlZAtRW9c6VIXjZKB5ipZO/ydYuFj+W1gkRCYOtFLt+zLY007nYnL39r2aCqOA
	7wqd/MZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVZd-00000007BUB-33ZI;
	Mon, 21 Dec 2026 05:04:37 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVZa-00000007BTh-425c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:04:37 +0000
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S2;
	Mon, 21 Dec 2026 13:04:29 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: pi/patch-scs: add volatile and memory clobber to cache
 maintenance
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946957.3834726.4835949541818500395@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowACnCkRdsyhrn4eBAA--.2269S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWxurW5AFW7ZryfurykKrg_yoW8AF4rpr
	s7uw1YgF4UWF17Aay8tw1kCay5tan3G3srJry7G34Fvrn0v34YvrnYkF43ZFWj9r1fuw42
	qF1Dtw1fZF1UA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l
	c2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	AVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf
	9x07brOJOUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_210435_385651_1B6D8FAD 
X-CRM114-Status: UNSURE (   4.42  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add `volatile` and `"memory"` clobber to both `dc civac` and `ALTERNATIVE("dc cvau, %0", ...)` in `scs_patch_loc()` (`arch/arm64/kernel/pi/patch-scs.c`) so the compiler cannot sink or eliminate the instruction store past cache cleaning.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `arch/arm64/kernel/pi/patch-scs.c:88`

```c
		 * PAC bit again. So we permit other instructions here, and ignore
		 * them.
		 */
		return;
	}
	if (IS_ENABLED(CONFIG_ARM64_WORKAROUND_CLEAN_CACHE))
		asm("dc civac, %0" :: "r"(loc));
	else
		asm(ALTERNATIVE("dc cvau, %0", "nop", ARM64_HAS_CACHE_IDC)
		    :: "r"(loc));
}

/*
```

Analysis:
inline-asm clobber omission in `arch/arm64/kernel/pi/patch-scs.c:88,90` (`scs_patch_loc`).

Verification:
`aarch64-linux-gnu-gcc 13.3.0 -O2 -S` on an extracted `scs_patch_loc()` pattern confirms that without `"memory"`, GCC eliminates a prior non-volatile store to `*loc` before `dc civac, x0`; adding `volatile` and `"memory"` preserves the store before cache maintenance. Full Linux ARM64 kernel build was not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/arm64/kernel/pi/patch-scs.c b/arch/arm64/kernel/pi/patch-scs.c
--- a/arch/arm64/kernel/pi/patch-scs.c
+++ b/arch/arm64/kernel/pi/patch-scs.c
@@ -85,10 +85,10 @@
 		return;
 	}
 	if (IS_ENABLED(CONFIG_ARM64_WORKAROUND_CLEAN_CACHE))
-		asm("dc civac, %0" :: "r"(loc));
+		asm volatile("dc civac, %0" :: "r"(loc) : "memory");
 	else
-		asm(ALTERNATIVE("dc cvau, %0", "nop", ARM64_HAS_CACHE_IDC)
-		    :: "r"(loc));
+		asm volatile(ALTERNATIVE("dc cvau, %0", "nop", ARM64_HAS_CACHE_IDC)
+		    :: "r"(loc) : "memory");
 }
 
 /*


