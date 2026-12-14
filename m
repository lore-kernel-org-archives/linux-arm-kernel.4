Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12115606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLJanqxo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oIErAMKL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=; b=iLJanqxoh7DniOnI/WyySJSV9S
	k3jWYNpCHNWq4CsKVgFXxT66F/0Jjx/qA7PYdmytCaTGYdyoruN99tXbL4PRoglWDUdr7yVq8+1o6
	YGn/AFBpRLf3BYPrg3qSQprlTlWewXA5v7roU2WEFZq4yc1vC4UO4YtfJoyNcZXmZgxLa7hvoX1lb
	fwNmUVEMSNGYQkqfVWmG+lL4mfhmVY18mn5PUQ/OQ0/Ct1S4kf0uYyo0Hbxqm1H4FEmbcL6i/E7zZ
	CAdf7DbKAH9NHZHDzzpdlAj3F68Hw1GiqKZyFAqxhGLcZru+6cFeqIIg7o9Ik32czk+q3JWVUCus+
	dx9iyz7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAyr-00000008dY9-43nb;
	Mon, 14 Dec 2026 18:41:01 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAyo-00000008dWY-36vE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:41:00 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso2619485e87.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273656; x=1797878456; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=;
        b=oIErAMKLpeHHlZ0w+AAp2EtsOw5LGOIj7cH0DzzBnF8/hB7MNS40LuKPnAx+4zE40B
         HZQAhMlLMnh/IAIANQC1EFEQZtW0yXW4gZNOOo0KE7icPrCdcD/1a0u6YGx0GRLWHSAM
         Cz3CfN3vt3E0FzC7PzdFErOAgChvQESPLATxPOCGcfOT5FUFHCaMAOYyCLZHAKX/beN8
         9c8W9n+F/BWTLTntnzeBa3OzrKgxkbkv87xJYBumiwAsYLEp1jJqIfsaCR3z/sfokm12
         f1PSJ1cYP04PqKVdK099TFiPlXEZ4TVx/FqkM5TdA8zXPGGjOIPzU5LBOmi4+GJBUQt6
         Cj1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273656; x=1797878456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgM1Ho50/0lReI2zA7oIIMJUYAbFlx/npYi3Sj50dcA=;
        b=q38XkoQUt4eLwBKM3/t6NNawjAoba9tjruEeV8gSHBGy11fNsqAmWdAW519GJX2ykq
         1bi+Xg9GQ1awlMHOYzVVYsh1IGpcuAKSFJaqIwHnt5CVDPT67w7VL2HB531f8JXSyfzn
         89tRMI/KuhkBRd/0eb2FsYAVfX00EOjG3jW9kgumbjvQQwoPC9ArNb9d/nEgt95SgFkD
         hyvcK915wOg1ynMthiGZJdjvX3Nkgpwp/F0ASzdTQHsYjTwyHw2KU9JH+KEIsO8mDvYc
         XYYHfyM/3dQlm71oEfglGzq5tpvL7AugsH9lv/ANCoLn3qmn3hOUg/4MeEdM5gvQfMPx
         sw8A==
X-Forwarded-Encrypted: i=1; AL+hErHoD3EEBw6jcLRbFCEWOaz21m/nSh1ecyLmWwBchm/IOAKbNsUElt+0H1H7t1L6Pi3zp7gxJN9Z2cWVZeWzejqx@lists.infradead.org
X-Gm-Message-State: AB4q+uFPZYGkRPjsV1eBqo0jaBsuCwC2qM5uub12f8PxBjZ/yUG5pXHx
	hcZX4T9AffylW5tQVgh18cRptkI+gNmU4xDUBCuW3GAHczvmCO9yp291
X-Gm-Gg: AZFdTZeOkxtDvRnv0dLs+QNlzqow5gKGtIiMe0RYlau8TxFFExbiY6PFFuz0eDxbaZb
	KvUHnyVWa2CTt6qAbbxgGfWSdNI3eHU7GNEb9OjsHgAlyfsfhh3IeXiDiBnLkAy5L7jaYyFKcJR
	8J9bijmise7VsBSzHzJIr8iFIRgfMyfPpO7smJ0Fg7kau33/uSVv+ufQbOaFYQu+Hm/3rOE7b2Z
	5jDQK80CyIQnfKFews8qaZA5HLXwykBmUl4tYMyDTV0n7vPtyUgHExDy3da4/U2NjjS0U/55ltv
	FO6DeajxWYTtfWQOvbxir/kaV9yrP1PTb83WPITl/XTgzQaBbUsC1tz+lo3uldNqn2n7CgLPpOD
	CdIWx3JE7ElItLsFUlVpGSwPlJE8bllmAQCfJ0l+e2/m96/2lW58d1dtCpTyxK048Gm18N7FPI7
	0rK0Tg7rkyfmeqwSfggAgDmV8uhr3zrLaok0B5KIk0wytqSXgTwbmVFgjMlTL/wCuHmUKDoQmI4
	OHemaV2lnExnG0oT8jmZlyfjvkX9reD4X85fpjHTXvQIbWOOoC9vcgAkQI2q8TAR97IwzpsF3p7
	FbqIMQ0+QHHf13sy3zkTNG6bsLVQHtfhqYA7W2Uo50Cm/8B6gMJEBymLZWiqwRw0VXLAM1W6k9a
	5
X-Received: by 2002:a05:6512:3d8e:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c518175d78mr1770716e87.0.1797273655781;
        Mon, 14 Dec 2026 10:40:55 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5be4sm13610331fa.27.2026.12.14.10.40.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 10:40:55 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Odin Bjerke <od.bjerke@gmail.com>
Subject: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Mon, 14 Dec 2026 19:40:47 +0100
Message-ID: <20261214184053.7427-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_104058_823486_7013504F 
X-CRM114-Status: GOOD (  23.59  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On arm64 with BTI, a uprobe on an instruction that the kernel
simulates, rather than steps out of line, can make the probed task die
with SIGILL. The simulation updates the PC, but leaves PSTATE.BTYPE as
it was when the probed instruction was reached. If that was by an
indirect branch, and the simulated instruction passes control into a
guarded page at an instruction that isn't a valid landing pad for that
BTYPE, the task takes a Branch Target exception.

A probed empty callback is enough: an atexit() handler in a program
built without BTI, on a distribution whose libc is built with BTI, such
as Debian 13, gets SIGILL in exit(). It was first noticed with BPF
programs attached to uprobes, and reproduces with a trace event alone.
This has been possible since BTI support for userspace, in v5.8, and
reproduces on v7.4-rc7.

For uprobes, arch_uprobe_skip_sstep() simulates NOP, B, BL, B.cond,
CBZ, CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR and RET. Executing any of these
but BR and BLR would have set BTYPE to 0, as stepping them out of line
in an unguarded slot does. Commit 0537c4cd71e3 ("arm64: BTI: Reset
BTYPE when skipping emulated instructions") fixed the same omission for
instructions emulated on a trap, in arm64_skip_faulting_instruction(),
which simulate_nop() uses. The other simulate_*() handlers weren't
changed.

The reproducer, target.c, calls a lone RET, in a page without PROT_BTI,
with BLR from a page that it maps PROT_BTI. It needs root, a CPU with
BTI, CONFIG_ARM64_BTI and CONFIG_UPROBE_EVENTS, a C compiler and
objdump.

$ cat target.c
/*
 * caller() calls callee() with BLR from a PROT_BTI page. callee() is a lone
 * RET in a page without PROT_BTI. Prints "returned" if the call returns.
 *
 * Build without BTI, so that only caller()'s page is guarded:
 *   cc -O2 -mbranch-protection=none -o target target.c
 */
#include <stdio.h>
#include <unistd.h>
#include <sys/mman.h>

#ifndef PROT_BTI
#define PROT_BTI 0x10
#endif

void caller(void (*fn)(void));
void callee(void);

/* 64K apart: each on a page of its own, whatever the page size. */
__asm__(
	"	.text\n"
	"	.balign	65536\n"
	"	.globl	caller\n"
	"	.type	caller, %function\n"
	"caller:\n"
	"	hint	34\n"				/* bti c */
	"	stp	x29, x30, [sp, #-16]!\n"
	"	blr	x0\n"				/* BTYPE = 0b10 */
	"	ldp	x29, x30, [sp], #16\n"		/* callee's RET returns here */
	"	ret\n"
	"	.size	caller, . - caller\n"
	"	.balign	65536\n"
	"	.globl	callee\n"
	"	.type	callee, %function\n"
	"callee:\n"
	"	ret\n"					/* the probed instruction */
	"	.size	callee, . - callee\n");

int main(void)
{
	if (mprotect((void *)caller, getpagesize(),
		     PROT_READ | PROT_EXEC | PROT_BTI)) {
		perror("mprotect(PROT_BTI)");
		return 1;
	}
	caller(callee);
	puts("returned");
	return 0;
}
$ cat repro.sh
#!/bin/sh
# Runs ./target without, then with, a uprobe on callee's RET. Run as root.
set -eu
cd "$(dirname "$0")"
cc -O2 -mbranch-protection=none -o target target.c
off=$(objdump -dF target |
	sed -n 's/^[0-9a-f]* <callee> (File Offset: \(0x[0-9a-f]*\)):$/\1/p')

t=/sys/kernel/tracing
[ -e $t/uprobe_events ] || mount -t tracefs nodev $t

echo "without a probe:"
./target

echo "with a probe on callee's RET, at file offset $off:"
echo "p:bti_repro $PWD/target:$off" >> $t/uprobe_events
e=$t/events/uprobes/bti_repro
trap 'echo 0 > $e/enable; echo "-:bti_repro" >> $t/uprobe_events' EXIT
echo 1 > $e/enable
status=0
./target || status=$?
echo "exit status $status"
grep bti_repro $t/uprobe_profile
$ sudo ./repro.sh
without a probe:
returned
with a probe on callee's RET, at file offset 0x30000:
Illegal instruction
exit status 132
  /arm64-uprobes-btype/target bti_repro                                                  1

With debug.exception-trace=1, the kernel logs:

    target[138]: unhandled exception: undefined instruction in target[2000c,420000+1000]
    CPU: 0 UID: 0 PID: 138 Comm: target Not tainted 7.4.0-rc7 #1 PREEMPT(full)
    Hardware name: linux,dummy-virt (DT)
    pstate: 00001800 (nzcv daif -PAN -UAO -TCO -DIT +SSBS BTYPE=-c)
    pc : 000000000042000c

The PC is the LDP after the BLR in the guarded caller, where the
simulated RET returned with BTYPE still 0b10 from the BLR.

Two related points, which the fix below doesn't address:

- simulate_br_blr() doesn't set BTYPE as BR or BLR would, so a probed
  indirect branch's target is checked against the stale BTYPE, and
  with the fix, not at all. BR's value would depend on the register and
  on whether the BR's page is guarded.

- kprobes shares the handlers, through arch_simulate_insn(), but with
  CONFIG_ARM64_BTI_KERNEL every indirect branch target is a BTI or
  PACIxSP, which kprobes steps, so I know of no trigger there. Clearing
  BTYPE in the handlers, rather than in arch_uprobe_skip_sstep(), would
  cover both.

The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
on an Apple M3 Pro, which has BTI:

    $ cat /proc/version
    Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
    $ uname -mi
    aarch64 unknown

With the fix, the probed target prints "returned". The atexit() case
was found on the same machine, in Docker Desktop's VM (7.0.14-linuxkit)
with Debian 13 userspace.

Thanks

-- >8 --
Subject: [PATCH] arm64: uprobes: Reset BTYPE when simulating an instruction

A uprobe on an instruction the kernel simulates (B, BL, B.cond, CBZ,
CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR, RET) leaves PSTATE.BTYPE as it
was when the probed instruction was reached. Executing the
instruction would have changed it, to 0 for all but BR and BLR. If
the probed instruction was reached by an indirect branch, and passes
control into a guarded page at an instruction that isn't a
compatible landing pad, the task takes a Branch Target exception and
gets SIGILL. A uprobe on a RET in a non-BTI callback that returns to
a BTI-enabled caller is enough.

Reset BTYPE before simulating the instruction, as
commit 0537c4cd71e3 ("arm64: BTI: Reset BTYPE when skipping emulated
instructions") does for instructions emulated on a trap.

Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
Cc: stable@vger.kernel.org
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 arch/arm64/kernel/probes/uprobes.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kernel/probes/uprobes.c b/arch/arm64/kernel/probes/uprobes.c
index 1e6ac47..3175b9d 100644
--- a/arch/arm64/kernel/probes/uprobes.c
+++ b/arch/arm64/kernel/probes/uprobes.c
@@ -117,6 +117,13 @@ bool arch_uprobe_skip_sstep(struct arch_uprobe *auprobe, struct pt_regs *regs)
 	insn = le32_to_cpu(auprobe->insn);
 	addr = instruction_pointer(regs);
 
+	/*
+	 * The probed instruction is not executed, so PSTATE.BTYPE still holds
+	 * the value it was reached with. Clear it, as executing the instruction
+	 * would have done (BR and BLR would have set it, which is not emulated).
+	 */
+	regs->pstate &= ~PSR_BTYPE_MASK;
+
 	if (auprobe->api.handler)
 		auprobe->api.handler(insn, addr, regs);
 

