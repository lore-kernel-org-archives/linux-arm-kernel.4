Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8512B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VtXaV/lD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3VIgAap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=; b=VtXaV/lDuAddhMRTFVF2QCGm0s
	0XkShOEvcOuK3Ceg/OA4g/9UQsl9Nw5TSwQ6NE5owmyCicJttLQACdhjETvO4MXUKd7qx3+vUG/yE
	xAGmoOp5u4Fzs8hTroUmxfmueZDkqDUTkA/mqleaZ+w8xphMw2uQL1tGFdBNL0u7s/N8re2aJ27WH
	RFxg1ViYXv8bvQe5rPjs9vgplFY3EfxGa9abPyEodPMZlUfDy4vjLWzd1du5rZPd2O9koGP6kDqhy
	YT4sXBOUz0rD8jW+Rh1DotO0c4lvK0sRXN8ojQCVj1F6HTz4lgHuIsarwjXWHnYA2l1HN2zV3XEfu
	FvZ1aCUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCpo-00000008smX-1s93;
	Mon, 14 Dec 2026 20:39:48 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCpm-00000008slY-1N0O
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:39:47 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3b023d545d6so454631fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280784; x=1797885584; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=;
        b=u3VIgAaphYGCg5QLvO3hJdm15orRwa7yUq9j39nehOCjqEwckoybbIwbGrUstU0O7Z
         hB5i02tjro2vT8FQcS3o/w2OrDioUcX4VScLXS0hiNb+JBE7RieBpgp4HYj9IzRZ9mPl
         Ttvmi+3Q2wQ/CCOfiJ7J2o4qoclvygsMWh3x+SqwsoV7GnUL8Z1rgpeJs0B3qKBfiW/b
         YSR6nOEFkCsQw8R3OpCWGkrK+6ScA1gnpKBNVcv0/pgKyV6lzPGGILJb4G2jwZCB42Ce
         +lR8Q1rxHH6jAfDlOJ5oRSUB9LSAsAK6v9gCBISa9xUXg/0pleW2hwKRryRC7duhwDJt
         UlVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280784; x=1797885584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJeyIXV9a/KiTjaC3YA/raXJh/0aJaW6YCST5rFFthU=;
        b=qYlXaql5SLK4i5cPl5lXCQpI+l43Dhd+kmafLjZlU2hlcVnXHO9Ry0qSm+6VQbleKX
         SWnZzk19lUN2+QgcOPLvAZLYdbLEZB4zXFY218Kwe0vAUg1m35Y654rdrSX2EuK0+/bR
         P0DzNkz0zRfJXMQ7WADYXMX6JGtYCMpJwT1MWKs2GLDxRvItuJn8h8SfHCFSu4CqiHm8
         bqtXU3ErDbRrksdvw/SBTPA/wX+x0na9djHyhWAOm1UTzqMPseY01WgBQAs8cXRHQRwH
         mRaHsJOattBvmmce12RSVwDi+wWX25sfblb6Id7o1SVsqpFVIKi4z5gAhgEopBlXtDXq
         Wgvg==
X-Forwarded-Encrypted: i=1; AL+hErEd/vdXn+sKUSxmRNYUT6ZkPqvUkCQyrXaqdhe2UFzp32WVEb/Sv3+yVWVtr1V9SHh4tiUyEr1KGIUtUHEopgTl@lists.infradead.org
X-Gm-Message-State: AB4q+uHv0/ME08KVIRvQlRSjYaq/wNVxR0evx6leuDCmArwCwsNMsAKY
	Vkmgkxl4gihVWHccmRk+INsRLjtnYbWwqWeaBeesZ7PNrEdNWr/D3UXv
X-Gm-Gg: AZFdTZfyG/8OBStKoNcpsqe+JNwwHV96wVQuA9qnNOrT090sF8Y14NjMRGVrgj61LZW
	EE9TpCoCWPtgkqkmAFiGOV5MJQD08xPWIlsw+cNUowAnSRL8j4OOHeDrSo7hSkiDKppi/n+keE/
	O3e2MfYebiO9VGPKaBUHXIMVmO2CB3clO48dpQNxZ4c0F+tHtVzGN1irWJYh4o9A7++HzrgwBbi
	VQYYc77HfHOGTeOCTMOzjrMlVihYSq6EeLuc7U9370z5sLxetv9Azvjrfcdj5RNC/yV5Kr3eGk0
	QUCjsuPKjDJePKAnuDbIMTmWv7QzmpNxo2tDPadPmb2ki77moxE+sLmAnacNFf8L1Yg2rGYP6Us
	1qH+cOyU4nV6OPe2SEwEaSjeADS3AF7RODTV0UxshctbANDGBzTQ9Q2atLnU//1+4xyVb3WJoWu
	+nmgjjsvw9NsBW92LPL3ixY4XZqRELgN8mVJPs7bmYuNvzn3gWqrHwDIqG3dcby76vSzP9mU+fY
	/F7DnoRHYr0wufFvHI3wCZ6tGfW4Jdfi0a7AyHi0cBRlLn41eBAOEA7z5IKjQXlwtdRhkWI9MiI
	aBI/65LMpfZ40wv/wSh0/x9bkRZUdPQyPZDvJCdsdEo3Dkvgl+7zwwDuXvza9PQkBtE6kFW+pNY
	w
X-Received: by 2002:a05:6512:3991:b0:5bf:f2ec:452a with SMTP id 2adb3069b0e04-5c518921e7dmr1788847e87.33.1797280783830;
        Mon, 14 Dec 2026 12:39:43 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bff4c6d7sm14305611fa.40.2026.12.14.12.39.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 12:39:42 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the STXR fail
Date: Mon, 14 Dec 2026 21:39:37 +0100
Message-ID: <20261214203940.36943-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123946_397401_5A32485E 
X-CRM114-Status: GOOD (  13.07  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On arm64, a uprobe on an instruction between a load-exclusive and its
store-exclusive makes the store-exclusive fail every time the probe is
hit. A retry loop around the sequence, as compilers emit for atomics
when targeting Armv8.0, never completes while the probe is set, and a
single attempt, as in a weak compare-and-swap or a trylock, always
fails. This has been the case since uprobe support for arm64, in v4.10,
and reproduces on v7.4-rc7.

aarch64_insn_is_steppable() rejects the exclusives themselves, for
kprobes and uprobes alike:

    Instructions doing an exclusive load/store are not going to
    complete successfully when single-step exception handling happens
    in the middle of the sequence.

kprobes also rejects the instructions in between, with
is_probed_address_atomic(), since commit 2dd0e8d2d2a1 ("arm64: Kprobes
with single stepping support"). arch_uprobe_analyze_insn(), since
commit 9842ceae9fa8 ("arm64: Add uprobe support"), has no such check.
It has only the probed instruction's bytes, so it would need to read
the ones before it as well. Without kallsyms to bound the scan, it
could only err towards refusing too much. I can test a patch.

The reproducer probes the ADD in

    ldxr    x1, [x0]
    add     x1, x1, #1      // probed
    stxr    w2, x1, [x0]

in a single attempt, try_inc(), and in a retry loop, inc(), and for
comparison, the instruction after each STXR. It needs root,
CONFIG_UPROBE_EVENTS, a C compiler and objdump.

$ cat llsc.c
/*
 *   ./llsc try N   N attempts with try_inc(): prints how many failed
 *   ./llsc loop N  N increments with inc(): prints the counter
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

uint32_t try_inc(uint64_t *p);
void inc(uint64_t *p);

__asm__(
	"	.text\n"
	"	.globl	try_inc\n"
	"	.type	try_inc, %function\n"
	"try_inc:\n"
	"	ldxr	x1, [x0]\n"
	"try_inc_in:\n"
	"	add	x1, x1, #1\n"
	"	stxr	w2, x1, [x0]\n"
	"try_inc_out:\n"
	"	mov	w0, w2\n"
	"	ret\n"
	"	.size	try_inc, . - try_inc\n"
	"	.globl	inc\n"
	"	.type	inc, %function\n"
	"inc:\n"
	"	ldxr	x1, [x0]\n"
	"inc_in:\n"
	"	add	x1, x1, #1\n"
	"	stxr	w2, x1, [x0]\n"
	"inc_out:\n"
	"	cbnz	w2, inc\n"
	"	ret\n"
	"	.size	inc, . - inc\n");

static uint64_t counter;

int main(int argc, char **argv)
{
	int n = argc > 2 ? atoi(argv[2]) : 3;
	int failed = 0;

	if (argc > 1 && !strcmp(argv[1], "try")) {
		for (int i = 0; i < n; i++)
			failed += try_inc(&counter) != 0;
		printf("%d of %d store-exclusives failed\n", failed, n);
	} else {
		for (int i = 0; i < n; i++)
			inc(&counter);
		printf("counter: %lu\n", (unsigned long)counter);
	}
	return 0;
}
$ cat repro.sh
#!/bin/sh
# Runs ./llsc without a uprobe, with one after each store-exclusive, then with
# one between each load- and store-exclusive. Run as root.
set -eu
cd "$(dirname "$0")"
cc -O2 -o llsc llsc.c
offset() {
	objdump -dF llsc |
		sed -n "s/^[0-9a-f]* <$1> (File Offset: \(0x[0-9a-f]*\)):\$/\1/p"
}

t=/sys/kernel/tracing
[ -e $t/uprobe_events ] || mount -t tracefs nodev $t

# Runs the command with a uprobe on the label $1, for at most 5 seconds.
probed() {
	label=$1
	shift
	echo "with a probe on $label, at file offset $(offset "$label"):"
	echo "p:llsc_$label $PWD/llsc:$(offset "$label")" >> $t/uprobe_events
	echo 1 > $t/events/uprobes/llsc_$label/enable
	status=0
	timeout 5 "$@" || status=$?
	echo 0 > $t/events/uprobes/llsc_$label/enable
	hits=$(awk -v e="llsc_$label" '$2 == e { print $3 }' $t/uprobe_profile)
	echo "exit status $status, $hits hits"
	echo "-:llsc_$label" >> $t/uprobe_events
}

echo "without a probe:"
./llsc try 1000
./llsc loop 3
probed try_inc_out ./llsc try 1000
probed inc_out ./llsc loop 3
probed try_inc_in ./llsc try 1000
probed inc_in ./llsc loop 3
$ sudo ./repro.sh
without a probe:
0 of 1000 store-exclusives failed
counter: 3
with a probe on try_inc_out, at file offset 0x86c:
0 of 1000 store-exclusives failed
exit status 0, 1000 hits
with a probe on inc_out, at file offset 0x880:
counter: 3
exit status 0, 3 hits
with a probe on try_inc_in, at file offset 0x864:
1000 of 1000 store-exclusives failed
exit status 0, 1000 hits
with a probe on inc_in, at file offset 0x878:
Terminated
exit status 143, 7447176 hits

With the probe on its ADD, inc() hit it about 1.5 million times a
second without completing, until timeout killed it. The kernel logs
nothing.

The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
on an Apple M3 Pro, which has LSE:

    $ cat /proc/version
    Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
    $ uname -mi
    aarch64 unknown

It also reproduces on the same machine, in Docker Desktop's VM
(7.0.14-linuxkit).

Thanks

