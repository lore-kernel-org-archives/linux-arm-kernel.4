Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4351606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTaBO99f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KM/04Ek5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=; b=yTaBO99f0ywTK3
	zit25v3TeHkUA6LEnda5Vh08FNnLvKI6B552CWYGU16+A4aOMFy9a8dpI+DXWMoYpqnxqJdDkt4Au
	a/NIEAkKfKy7b9MvPfJ/oor2VnCVKbYi//PwcIaTATYfkUOetNwns8A+7kEHgKMY4sfQQtJBfnKwa
	kROONGDsOKcYT4RcwBFKgbSJo0cKRNxfCFTWvDZ+iljll866jmYENm3lB9rQTYuNjadP3ukD09avo
	Qh1nL2VZdV3P6bgECULeh442V9EWTLWZvz4miR2GEzaVsG8SbMlvEycJfPYYnl+IMIc685yAhfGTS
	biAzro/7QABZ6ueoDE8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPcN-0000000A7zA-312H;
	Tue, 15 Dec 2026 10:18:47 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPcK-0000000A7y9-3l1S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:18:46 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso297769f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329923; x=1797934723; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=KM/04Ek5s0V/WLpXYfi/vy9jcqgy1qqAkO1HSZb77mJjjryPRL+nz3TOvNQH3ZfxSo
         nkUS9JSmuKeCcQrXpfcL3S8uPt+xlKlT3K/WNoQb8VdZSOs470dHr9aTWyiJXogAhlUR
         DOcw8z9AnkRTQ14obXDgHePyVezgyQi0053fvlEKCYPxpichRfVKD7547rWLiCmomqIA
         GFWYwXUbXhdKKrQ0sinB/lCrJZViFhYSI4dfHDVBXM4RjCpUGyDHPZJuhaQJRUDG/EyO
         b/itsB4oeySl+4XrzYDYQAVD0WtgSrUhv554ltDxjdcAvb+JiUWtIhW2jNwT96CahJ+A
         tyXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329923; x=1797934723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twsQbTUjYxk3ZKWoht+4GEKBLR2v7YnkyWccUWiI2+A=;
        b=DlGHbUGRNWEYAq0ql0+Z/WTmx7TlOE+ZvVbmSV8aiB6Tybgc5sF9A7CTAAyJxjgQuM
         8nRa0xkQcNCsiZL/XG/3bWO+lDFX8yAv+QEyfs8QH9wGuWK7B35XbrZCqpFlw+RUtpGl
         dPH4DNRTuyVWaDWbE/60ry/h4BHDHd9ZDnqcCNxwjwtyNG8PkWamAs1V+SjX2CeJj0MF
         2L9da/OTrZCyCJAGozHQ4JfUCs4UJZnzS4fSLlatIf5H773KUCR88Upk7jRqcCyOfuJA
         SmV2R1UGdyaCM1K7LbmjKo7o1bBxB1+nIh313quwDhSgVkN27EOYs3ACJLKONVMABTZo
         02BQ==
X-Forwarded-Encrypted: i=1; AL+hErEjslnMxDB5oxKxIVGTLtRZu0MPuVhH98/O3Tey6lJBtD/kdEXRMuXv8llxwd0DDQ0JkydkTNO2NzYtV5NitFt+@lists.infradead.org
X-Gm-Message-State: AB4q+uHQ1RryOH1xAyCCt62F86fjngeOQDmnKZjCY3hlgyubeuGnaHQT
	RD2m41xRXAeRlM5oLCusKy4gtCCdH2eAENugRldWoxlHkwNDQmzLbShh
X-Gm-Gg: AZFdTZfZE5URHilRAau0h7n9ISx5/tIFlP8o5Tvq1gehtFGuQHLVaT10ZXAeC5y3V1Z
	nRIkvazqH3BxEyhAjN/q1daixM+U/2ohYjuW3P+ckvMa7wNSIeaR6CUbCszHnlpFCBFWj4lWj3r
	oB+ahHjaIdK7PRqLmlQ60Fm6v4YsBEuTD3ylbrEi/m83GEdX8cKI34FxNBWiQWMX6hdYB+a66If
	46T7y0jW0D8M2WcQttR2kE9E5xzwhx2TovUEtlJ9bGotfk7I39z2jpFHXxroD/8jUxKxmUphU6e
	ABAOoDMyndCSudmrQdAcrA/9TRL3F0esUmEyr4Iy3zh8++IqBQgzrYoEl5zkr/4aIirTooLL/cy
	bT/n/d/uSheNM/9Z5JZK4Gy2JW2KiLKZnfRN7T2cT8rgB7bm0/6XFKYLf4Ok1+ra2+8d29cgNMM
	VmVNXI3yaqnrKNYNlLUIn+aj6uSMl6qiTA1AqpwZMYrF7+pQRmwZh8QhkFtTwzJE90Pwql7I7vR
	Uj9EyKfH1Aac2GguBRHfE69C8ff8qODXJhCPHYOV2nSbevAKzsgUR+RwhBePPu1KJz2WH/o27do
	ZKi+ULWS0XTf3rCL9VH70N7ERI0S0AF23lEHnq7HHU2pVk1Ud12gnWAMtesH7FpamA==
X-Received: by 2002:a05:6000:40ce:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4e9241bd7bdmr2971570f8f.37.1797329922640;
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29592asm3609035f8f.52.2026.12.15.02.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:18:42 -0800 (PST)
Date: Tue, 15 Dec 2026 10:18:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov
 <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland
 <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: a probe between LDXR and STXR makes the
 STXR fail
Message-ID: <20261215101841.4d600bf3@pumpkin>
In-Reply-To: <20261214203940.36943-1-od.bjerke@gmail.com>
References: <20261214203940.36943-1-od.bjerke@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021844_977388_208E8011 
X-CRM114-Status: GOOD (  30.82  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 21:39:37 +0100
Odin Bjerke <od.bjerke@gmail.com> wrote:

> Hi,
> 
> On arm64, a uprobe on an instruction between a load-exclusive and its
> store-exclusive makes the store-exclusive fail every time the probe is
> hit. A retry loop around the sequence, as compilers emit for atomics
> when targeting Armv8.0, never completes while the probe is set, and a
> single attempt, as in a weak compare-and-swap or a trylock, always
> fails. This has been the case since uprobe support for arm64, in v4.10,
> and reproduces on v7.4-rc7.
> 
> aarch64_insn_is_steppable() rejects the exclusives themselves, for
> kprobes and uprobes alike:
> 
>     Instructions doing an exclusive load/store are not going to
>     complete successfully when single-step exception handling happens
>     in the middle of the sequence.
> 
> kprobes also rejects the instructions in between, with
> is_probed_address_atomic(), since commit 2dd0e8d2d2a1 ("arm64: Kprobes
> with single stepping support"). arch_uprobe_analyze_insn(), since
> commit 9842ceae9fa8 ("arm64: Add uprobe support"), has no such check.
> It has only the probed instruction's bytes, so it would need to read
> the ones before it as well. Without kallsyms to bound the scan, it
> could only err towards refusing too much. I can test a patch.

I'd suggest reading the following instructions looking for the stx.
But it can only check a few instructions (in either direction) so
the error case will be to miss code between ldx and stx.

Note that ldx/stx doesn't scale well, another cpu executing the ldx
breaks the stx, so the more cpu in the system, the more instructions
between the ldx and stx the less likely it is for a contended ldx/stx
to make progress on any cpu.

David


> 
> The reproducer probes the ADD in
> 
>     ldxr    x1, [x0]
>     add     x1, x1, #1      // probed
>     stxr    w2, x1, [x0]
> 
> in a single attempt, try_inc(), and in a retry loop, inc(), and for
> comparison, the instruction after each STXR. It needs root,
> CONFIG_UPROBE_EVENTS, a C compiler and objdump.
> 
> $ cat llsc.c
> /*
>  *   ./llsc try N   N attempts with try_inc(): prints how many failed
>  *   ./llsc loop N  N increments with inc(): prints the counter
>  */
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> 
> uint32_t try_inc(uint64_t *p);
> void inc(uint64_t *p);
> 
> __asm__(
> 	"	.text\n"
> 	"	.globl	try_inc\n"
> 	"	.type	try_inc, %function\n"
> 	"try_inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"try_inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"try_inc_out:\n"
> 	"	mov	w0, w2\n"
> 	"	ret\n"
> 	"	.size	try_inc, . - try_inc\n"
> 	"	.globl	inc\n"
> 	"	.type	inc, %function\n"
> 	"inc:\n"
> 	"	ldxr	x1, [x0]\n"
> 	"inc_in:\n"
> 	"	add	x1, x1, #1\n"
> 	"	stxr	w2, x1, [x0]\n"
> 	"inc_out:\n"
> 	"	cbnz	w2, inc\n"
> 	"	ret\n"
> 	"	.size	inc, . - inc\n");
> 
> static uint64_t counter;
> 
> int main(int argc, char **argv)
> {
> 	int n = argc > 2 ? atoi(argv[2]) : 3;
> 	int failed = 0;
> 
> 	if (argc > 1 && !strcmp(argv[1], "try")) {
> 		for (int i = 0; i < n; i++)
> 			failed += try_inc(&counter) != 0;
> 		printf("%d of %d store-exclusives failed\n", failed, n);
> 	} else {
> 		for (int i = 0; i < n; i++)
> 			inc(&counter);
> 		printf("counter: %lu\n", (unsigned long)counter);
> 	}
> 	return 0;
> }
> $ cat repro.sh
> #!/bin/sh
> # Runs ./llsc without a uprobe, with one after each store-exclusive, then with
> # one between each load- and store-exclusive. Run as root.
> set -eu
> cd "$(dirname "$0")"
> cc -O2 -o llsc llsc.c
> offset() {
> 	objdump -dF llsc |
> 		sed -n "s/^[0-9a-f]* <$1> (File Offset: \(0x[0-9a-f]*\)):\$/\1/p"
> }
> 
> t=/sys/kernel/tracing
> [ -e $t/uprobe_events ] || mount -t tracefs nodev $t
> 
> # Runs the command with a uprobe on the label $1, for at most 5 seconds.
> probed() {
> 	label=$1
> 	shift
> 	echo "with a probe on $label, at file offset $(offset "$label"):"
> 	echo "p:llsc_$label $PWD/llsc:$(offset "$label")" >> $t/uprobe_events
> 	echo 1 > $t/events/uprobes/llsc_$label/enable
> 	status=0
> 	timeout 5 "$@" || status=$?
> 	echo 0 > $t/events/uprobes/llsc_$label/enable
> 	hits=$(awk -v e="llsc_$label" '$2 == e { print $3 }' $t/uprobe_profile)
> 	echo "exit status $status, $hits hits"
> 	echo "-:llsc_$label" >> $t/uprobe_events
> }
> 
> echo "without a probe:"
> ./llsc try 1000
> ./llsc loop 3
> probed try_inc_out ./llsc try 1000
> probed inc_out ./llsc loop 3
> probed try_inc_in ./llsc try 1000
> probed inc_in ./llsc loop 3
> $ sudo ./repro.sh
> without a probe:
> 0 of 1000 store-exclusives failed
> counter: 3
> with a probe on try_inc_out, at file offset 0x86c:
> 0 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_out, at file offset 0x880:
> counter: 3
> exit status 0, 3 hits
> with a probe on try_inc_in, at file offset 0x864:
> 1000 of 1000 store-exclusives failed
> exit status 0, 1000 hits
> with a probe on inc_in, at file offset 0x878:
> Terminated
> exit status 143, 7447176 hits
> 
> With the probe on its ADD, inc() hit it about 1.5 million times a
> second without completing, until timeout killed it. The kernel logs
> nothing.
> 
> The output above is from mainline v7.4-rc7, arm64 defconfig plus FTRACE
> and UPROBE_EVENTS, not tainted, in QEMU 11.1.3 (-accel hvf -cpu host)
> on an Apple M3 Pro, which has LSE:
> 
>     $ cat /proc/version
>     Linux version 7.4.0-rc7 (root@619d2a380482) (gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC Mon Dec 14 17:57:21 UTC 2026
>     $ uname -mi
>     aarch64 unknown
> 
> It also reproduces on the same machine, in Docker Desktop's VM
> (7.0.14-linuxkit).
> 
> Thanks
> 


