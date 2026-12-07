Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E968606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0qxJzXPD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fC/YZDCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=; b=0qxJzXPDj+nvUl0KdM/GO2EiGS
	br60RHW/Xw5bbZgm1tRCnd45mnXhtOAluNdk5+zv6dZ3nzAKjJbvFAiYso49E/yJXlqc9HejDD0yC
	7Q75kAXSbFrWs7CoXUQ/lPIXyDkYeYbC/gfkBXTB5YHAhtvVLcOMYbqml8t+ToIzSlSQmVwXR3bQf
	EQM9PQz+Azdpi7DRkHA5CJuNEisTpnwPwqFQ853TS8NTQwxycjlbs9zKnkQXPnHA9oCjRZv/tzZA0
	gL+1/rTgDjJfzdDJQnA6zjdAWiw6WD8Xpv772bP69Nf+TcVuOHFfzsEhy77uBhyKk+tahLtBf8ezP
	w+o8drQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2D-00000004VPv-3s4k;
	Mon, 07 Dec 2026 03:05:01 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP2A-00000004VPH-35bh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:04:59 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso18569485ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612697; x=1797217497; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=;
        b=fC/YZDCfSDJvA0MoMbHswvyUH5uFOvVcOKla7TOs34u4bPF1KPoBnsKhL/0/EPrq+P
         uypej6LsG2pq/QF87OrqDkYLMH56pDHAGL/sP6x3+bkyB0E2AboLMXkV+ftlsWut4Hp5
         0xq3ufqsMBN31KsZViEop839uy7nHDarnWOtqnsPi/xZohEoN3Xm/giN/56+fwAYOTWJ
         RM51xPW0fWbPdeqObpTZT5GNH+0qS/AG1wlgjO1lD6nKpy/g7S+aOIlAyDznoCIG3UJ8
         q6NQDr+ap1ukUNy4Hl/l4abIU5OttAuXP8uTvGvVGiDYnR996Y9oRFxEEpzLJWd7bGrf
         FEjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612697; x=1797217497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MZE0PGJI/DGYiIGdDX0A85wjMQ55OZIteaobomtjs18=;
        b=nOJl9Cz+fvDztY07j+BnnOikd7hd5UDGDfH18/87PPq+3Ve1CL/WGZJBD9diq3l2Iq
         RNsPaIUYNh+oKHAvTEufFHJeSVONtW3Fe/7A0M4yX3KLbnZNEb3ahN7WLq86lz2jjgJV
         +C1wClLcLTyNkDbIKr/YOL4uK3kdIR9j4HBDaaSOunjPivVYRew629ja10t0nkRg2bTg
         PON6ZTqX0JcFSAVGbEzpx8Ujw8Au6CMAwmfb2QirZF5p+BKpUKAzTHvLEDuQL1VuCYS4
         whzey6Ptbsb3v1hQ38dR2hKNKwy5WH40iy+SmZanjzm2OzjHtSilbERYsxvBTwfH/Jj+
         p7tA==
X-Forwarded-Encrypted: i=1; AL+hErFkxeFDBD8e/KE9fHZkgFVGoDybWLvXhkWmC5k2B/tUvtKtlehngaO2fI5tLdYWvOE5Wql98yQ0zxIx1TVaDWr9@lists.infradead.org
X-Gm-Message-State: AB4q+uF8k4pxr9kDWbvkZGury1mw9Ox+jfOwBV4igaB+vDhrMcI0Kpx6
	j5Wbobtc+zWmMDF4F0/Qp0xh4Xri21PdfufdcMrqhkSfWFebBMe2rsKK
X-Gm-Gg: AZFdTZcmqFfB+R16mj42ktNjrpUpDku0VKazqV4ccMoulKN1vClFxhS7rhnxi6v6vJJ
	BT9NCbqJobzWNIIOK7RKwu3VQetdVb02SFpaFI5K/KNEclHChiFRVZt3Ziw72QJv2PMPqD8vTru
	GCEdkg368vty4QqaOE12Ghbjf6S7YLkMEGMXzsHPQZsW6cVyicXUnS75CYMj+15b/eUUuyk9+/E
	bSzevkbNO1X4UKoGYCJW8qyE8q3YhEos7FSrJGa+g/NyUMI9FElmhBqg2b2sloreoM5/jsReIy5
	rSaIT8VM5BiIoX+UBL7drOQgXTVMLtzg7tAIoNfu9ja+R4U6a3B0rOrwJQsgRKQbWM6FN5pOhbL
	NVtiG/uG5pmxgkA6H4atPxOrVyYVlUcjhONywhKsiv7QdZO0kzq1Gv+u/+D2ChjBKX5A529TXuD
	SiAYT9Rwn1m4y4c3CwajGLhL9l4U7acHb5GunPNinAHJYoCyqp2xbKfZtQfzoTO1VYQ7CiBgBxd
	EC6Azj06GIzztWncdjvUQLnc+Zz/9U3sclWLLPxMsFmZEsA8LIrV6IkxBIdxDqAh3vttxfXYA2M
	mJqMHm/l+9UsEUbV6e2atWH793H4EgR8IQgHq4rFrAK6XyWvWMc+OiSmnK+UYXxZraHAZENBq5h
	3v/uIQAlaH0VZExCQMvRxTPgbf2ee9nq1t2mRWPApMOQ8BP9YvRqQL2hwZa08CW4iMkj0+utmRg
	==
X-Received: by 2002:a17:903:388e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f1ba281417mr64051855ad.16.1796612696885;
        Sun, 06 Dec 2026 19:04:56 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm40766255ad.52.2026.12.06.19.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:04:56 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 0/7] bpf: Make calls of subprogs cheaper on x86 and arm64
Date: Mon,  7 Dec 2026 03:04:47 +0000
Message-ID: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190458_802767_69F8A182 
X-CRM114-Status: GOOD (  11.20  )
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

From: Alexei Starovoitov <ast@kernel.org>

Programs are split into more and more small functions, and most of their
data is in arena. JITs still treat each function as if the kernel could
call it at any time: CFI hash, ENDBR, room for tail calls, a load of the
arena base and a full frame.

Most subprogs are only called by their own program. The kernel never has a
pointer to them. Use that:

  1  x86, arm64: load the arena base once per invocation
  2  x86:        short prologue
  3  x86:        'call foo; exit' is a jump
  6  arm64:      short frame

The other patches make the code between the calls shorter:

  4  x86:        return thunk for ITS only where it's needed
  5  x86:        one insn for two, like lea for mov + add

24 calls, in ns:

                                  before   after
  Icelake, in tail position          102      34
  Icelake, not in tail position      104      47
  Neoverse V2                         34      21

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (7):
  bpf: Load the arena base once per invocation
  bpf, x86: Emit short prologue for subprogs
  bpf, x86: Turn calls in tail position into jumps
  bpf, x86: Use return thunk for ITS only where it's needed
  bpf, x86: Combine pairs of insns
  bpf, arm64: Emit short frames for subprogs
  selftests/bpf: Test JITed calls of subprogs

 arch/arm64/include/asm/insn.h                 |   2 +
 arch/arm64/lib/insn.c                         |  12 +-
 arch/arm64/net/bpf_jit.h                      |   3 +
 arch/arm64/net/bpf_jit_comp.c                 | 195 +++++++++--
 arch/x86/net/bpf_jit_comp.c                   | 307 ++++++++++++++++--
 include/linux/bpf.h                           |   2 +
 include/linux/filter.h                        |  25 +-
 kernel/bpf/core.c                             |   2 +-
 kernel/bpf/fixups.c                           |   5 +
 .../selftests/bpf/prog_tests/verifier.c       |  35 +-
 .../selftests/bpf/progs/verifier_jit_inline.c |   4 +-
 .../bpf/progs/verifier_jit_subprog.c          | 184 +++++++++++
 .../bpf/progs/verifier_private_stack.c        |   2 +-
 13 files changed, 730 insertions(+), 48 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jit_subprog.c


base-commit: f7b94a6f83119a5f09b236234fc5be1ac9a63255

