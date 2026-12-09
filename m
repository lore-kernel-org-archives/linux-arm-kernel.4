Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3C3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jSwKRsVr;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=GuQ0b0Pd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=; b=jSwKRsVrOKMLt5i2BGwhUv1oBT
	E31AgRAGonBavr1w/LmgMZPlHXxlXPDMSyOjYTxavXj0PArYO4ylu5o029r61SU9oMPktMAIp5dK/
	7q9xpYCMvyMWZSzi/Q4UV6y+1dmRBSmohqlYnGl3WY2L4DyEwcgAswX0deFYBlZeTy9LvYHdpzDY8
	Ne8qkL2BCRDley91duzq/whFw4gbUbDoj/RhiBVlD+pf8OIeTqFhgIbcKrlWWRzpSp9F2sUpHs4dv
	1eTWHwCdunTHrty6L+igFYlnNYG/8cT1RNhh71F9e4/L38MU/S70iy7fdz21cWdebhuqdJ/7nZblX
	3f2zWoPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF0K-0000000BaOv-20LP;
	Wed, 09 Dec 2026 10:34:32 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF0F-0000000BaM7-31iD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:34:31 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5106115e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796812464; x=1797417264; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=GuQ0b0Pd4Y0D+/3zIviS2z9/wYdJGSFfDrOkZntQLY5OTecdPye5z+11rgmZ+ohnuX
         DcMy84p2wOstvgn0Vn5toUqPv11LF1BCwRMRkIiG0REST7zjRhWYd+Hcjqw83alrw98u
         bUTRtPYmz+cnkVsKXihA1I1/Xe8T0erYn21nQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812464; x=1797417264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsKRwo43Ek8Opmz0yy6ie/vvKo0EQL5ANreERweKCJc=;
        b=Ylk5J6YEdR6NqmiflH21lj+fLn505zT3Jisd0XZ3Q2M1DDEy/PQA68YH/Cd3lMP0Oj
         SZw4JZkr5/5fL0RIw5a4EcPn7gRhfXgAKWJI5Tqb/FvVrfhhpR/rKs1K6oHNc1Vc0/Cs
         8OZmZdL90iHXiA+9TZ1ZkL8Bp7JhnzoIW0LCAiyJp8QbbVm84zps5An167RDNK/SVjeA
         +gLIhWJz8vXCDaO1ajEfC6wxQf6lbmzed3A5KplqhxPAFQ15/4qiRxU8kZagvwPQqxTG
         ywFxMxhrnr0Wfg46sGDBlofaUZPF69j190tJNoMvK/Bwmq7W0ylpoEzH/sB8DsSr8Vqi
         HSsA==
X-Forwarded-Encrypted: i=1; AL+hErHXZYYHx2XVAJiZszZkHFQWE2aqdLT5ZpJn7clPQ1kuH8w0XUQz5BSYkj1EAESqRt2vHAT4f0vH9xqz9r/kbxti@lists.infradead.org
X-Gm-Message-State: APuU4Z+K+Gkz6G9NfftJ/HlGXWyltj7b5TEA7AbzXqVDuCDGyiSsBZ34
	g449dtx46pvp1YvNsYie+K2JiD1Mevp15O1M/c5JQF3GO7m+UuZRCwvlm296l0Obovk=
X-Gm-Gg: AZFdTZcUYLBzPH0Gj0RzQpU44PscrB+ctv18C6Pmkx7KDJdjaZlXm4Gpu0HfI357XY3
	3cWSKTzsIc3gKd3BG/+dW4Rz1PrdfNDTOALAUBNjnvgxbDN/y/1FMZ/Xo3F0ZfjmM8tpDETmndY
	NFSEsQhzggB+89v8sHzROkK6/zTeZyqyZxTUpsNxeg9+2/OcYKMyyQp611bUCEeyiiQLK5qQ5JR
	nrdotUVczyiGhNUKHovE73WtzHDdQitnwlhEYjB+5SV1GZA1ZgAOhVKYISJy813AUL9f3etd4uV
	cxmAJqDB6OKdCsCUsK4swHmbqXJ+suGJFoFH0nuX5oYFWKXzh2X7KZ/edKdfD+tBVOu5JFm818p
	vcncKBQDpOC7gTRkKJUJGAEU7ezUEihUZp1j3hdxv+Of6zgwSjOi7Oz3ISe1yG1XFqCeoGzGRb1
	bdDCXQykjlSh0vGcpnp498vHDaoex/gezzCFYTVqEi2dNWvJ/cuJf9qgMZhbET1MKdUp8j+unPZ
	vYGzhKvzkTTzHliEgN7pRgKUa4LFdRSgRYpUJbm19vPmsq7NMx2HYTNBAjZFKA10472MU9fwfC/
	Ymd8/SoKiMUA/IRPnCGN0dFuGrCXZ2hDD4aPl0X5VMglW+d3Gw==
X-Received: by 2002:a05:600c:45c3:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc0ed3bff5mr38543825e9.33.1796812463885;
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
Received: from fedora ([213.233.3.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cfa356sm22195955e9.10.2026.12.09.02.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:34:23 -0800 (PST)
From: Lorenzo Colombini <lorenzo@exein.io>
To: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Richard Weinberger <richard@nod.at>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Colombini <lorenzo@exein.io>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: ftrace: fix frame pointer slot in return_to_handler for Thumb-2
Date: Wed,  9 Dec 2026 11:33:15 +0100
Message-ID: <20261209103315.792266-1-lorenzo@exein.io>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_023427_800218_E3A9AF6E 
X-CRM114-Status: GOOD (  14.90  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement
HAVE_FUNCTION_GRAPH_FREGS"), return_to_handler stores the stack pointer
at function exit in the ARM_fp slot of the pt_regs regardless of the
assembly dialect. Whenever the function returns, it gets the value back
with ftrace_regs_get_frame_pointer() which then calls
frame_pointer(regs), and on Thumb-2 kernels that macro reads ARM_r7,
because GCC uses r7 as the frame pointer in Thumb-2 code. The code puts
it in the FP register slot thus the return_to_handler reads whatever
uninitialized garbage is found in the R7 slot. Compiling the kernel with
the FTRACE_STARTUP_TEST and booting makes the tracer go through the
integrity checks for ftrace, one of which being
HAVE_FUNCTION_GRAPH_FP_TEST which detects the stale frame pointer and
returns into this panic():

  WARNING: kernel/trace/fgraph.c:747 at ftrace_return_to_handler+0x23a/0x378, CPU#0: swapper/0/1
  Bad frame pointer: expected f0825e38, received 0
    from func mutex_unlock return to c041edc1
  Call trace:
    warn_slowpath_fmt from ftrace_return_to_handler+0x23a/0x378
    ftrace_return_to_handler from return_to_handler+0x16/0x24
  ...
  Kernel panic - not syncing:

Store the value in the slot that frame_pointer() reads which is
CONFIG_THUMB2_KERNEL dependent. ARM (non-Thumb-2) kernels are not
affected, as frame_pointer() is ARM_fp there like before.

Reproduced on v7.4-rc5 with multi_v7_defconfig + THUMB2_KERNEL +
FUNCTION_GRAPH_TRACER + FTRACE_STARTUP_TEST, booted in QEMU (virt,
cortex-a15): the function_graph selftest panics as above without this
patch and passes with it.

Fixes: 9aa791c8d7bf ("ARM: 9457/1: ftrace: Implement HAVE_FUNCTION_GRAPH_FREGS")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Colombini <lorenzo@exein.io>
---
I hit this while working on DYNAMIC_FTRACE_WITH_ARGS support for
32-bit ARM (using -fpatchable-function-entry); that series will
follow separately.
---
 arch/arm/kernel/entry-ftrace.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm/kernel/entry-ftrace.S b/arch/arm/kernel/entry-ftrace.S
index e24ee559af81..90b9e8be033b 100644
--- a/arch/arm/kernel/entry-ftrace.S
+++ b/arch/arm/kernel/entry-ftrace.S
@@ -263,7 +263,11 @@ ENTRY(return_to_handler)
 	str	r1, [sp, #S_R1]
 	str	r2, [sp, #S_R2]
 	str	r3, [sp, #S_R3]
+#ifdef CONFIG_THUMB2_KERNEL
+	str	ip, [sp, #S_R7] @ frame pointer is r7 on Thumb-2
+#else
 	str	ip, [sp, #S_FP]
+#endif
 	mov	r0, sp
 	bl	ftrace_return_to_handler
 	mov	lr, r0				@ r0 has real ret addr
-- 
2.56.1


