Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41894606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtRZS38d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbQCSjIA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=; b=YtRZS38dGESNlv
	ZUNnWXBVu0a/Dv+MfJ3L0pWWY+a/V3mR1ienaweMJZrnICTKWecsZy4dSpwhWwvJTpWnl4t72nApB
	CsYL2wnxTIiDDZdUx1vHkHny/AfJCNIzJbp/PwgfDjwthHpeB4+cDiCyuzKHR8ja6u50MbuR7AMeQ
	93OQLFLvU54P82P/ABaqs9KgfB20pQJTBT7PDfA20K5i/4ZVOw3rd4nWlQaEQfmsakBXWbkwUSvAv
	ke9H9F2t4unEhkwX53nF93aU3S7aKvclR2d2DqsOCokSgjyIPI2jiTfhIYmZTQtJSZ+JfO8fzMJip
	Ut9fA1kYALQxOPJbD37g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mh-00000001jRM-48Kt;
	Mon, 28 Dec 2026 07:04:43 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4me-00000001jOk-24YD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:04:41 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45865355e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441478; x=1799046278; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=SbQCSjIAm4Rr61+ZlJXuwxB2ON1yNLFodfLzaih62Je2yD2AqVzt3FShd+govCOLQM
         /nKzRHvmf6yPoRcnz1SY5SFSv2LFnDn9BLv7XUPRJ3xmIAch8bMmoY8OVM3fHqGADwmF
         nSvPN/XkrJ1ylJJTgyzIeO6IGvF3M7wYLnEHVcPoQYN+3oHsP8RoFhGI/RF3CC0WEtiN
         CxBBeXBKVeE2LzHQ3PeUuSaic6xNc+ZbwAG4mJvbDKTdlya4OZMtLUoXd7QUoJ0QrjgE
         ZSvyoldN8pr1FViZN/duIhC6nFPpByOeaEA86tgaNZTtHJVbxG++uEe+HdUvamqcwLef
         7s7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441478; x=1799046278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=0Bzeb8mtBrsdQ1rs9Q6ZS3vUKgjua6D13AFBIXLNrjosy2jTOIC1V44SujlMKuhw1L
         CaNveZsP1KcUsMeI4oBT2Fupzh88GCpPCQcHtwmzZHpxGtyWsvUYAPl70b3SrkQw/Br+
         k7Qp27+wekGrlMAhXrOhSe+5v1pnBr3WX9uuDTG5tYmLweyvxHrwOknB8CT9LFPGfCPG
         XChF4TqpQTppWzk8NGYtM61kw+Nl+S034qDF5puHTgEtKhFoaosqzc6kXXBiCnwt6ZX+
         hyi5zYCvjHE9zxWQa5y6epF/f2uxkJMZyokB686uK0WRMJSf3qvo95bY7mh3kF4+O0al
         5eTA==
X-Forwarded-Encrypted: i=1; AL+hErGWiYLzjdjU/fvMhyA2udPF5qlrXra5GSDnFML+0djD0eL0xB/8rZvjEQLN7ZLfpSWmdpuJG6lPPdUZzEyJNXNt@lists.infradead.org
X-Gm-Message-State: AB4q+uHhvJ7ti6kYZou3WvrkQWWFEs9kPccibIqjJna8UEp9y/95NXS1
	DGR2ky7E6KX3Uo1Bpb1Z7p3tUQRRqzzjEonTWa+WvUNZdPvETuFDFBHB
X-Gm-Gg: AZFdTZfvEybGmeG6mEjaIp0oR3oZvn7r9PdLUdwvZmYsjx0RLUyYIiIKO8W+v34cQFr
	7EdoWi/vTLqzpriKjuXblCR3tSMJo9cGnUOTBiyLa8x/M09C1cCCu27lmgrPRIjW6cM2oUMxsfW
	Rz1lZWRvcdeXUGiVRGt/mM3sGW9SKHBkdciV3GXC029iMoUZRK+3ZcDjfCv6xgceSQBQFwtXnHC
	ZRPsaef0SYVBgcHsO1GbWTE9XC7NKcYSkd+YUS7wK8T6kT9ckznhh4GFwH4lqbQXQfqBfyzlinS
	DWoFR36OPWtJKQ3vkEnBEXZbcnsGRRVeXLqEPaoVUlm8S1TFk6HV21GB0tc//fGhI4nERDpHZ97
	2O6CnLB6JIj2rF5s8UqZLIVkmVAFuDKoaL3ikoj1eSXoYdDrS9EXfKQ6t4Ey09Gp/LkAf+mNp7Q
	4dCJtfjGb3sCE/t0xGrkkMxGGvJVyXBPmH8HPweRlOn2c+SIAKziXdJItV69yruM/6BpSX/AXul
	hEQjRDqbO+v1IVAxIVOYMwHl/7Pi1EtbOoV/V+sTDCc7XmL5qQJloRJHSbGp8/FwoN5NrhJd1Pu
	ov/3uytqWfu7l+W5u35qLXOnmO6Ysc4hWBnJT95WB+bndLyffGh6Pu8eke2+DmZc+iMnKJ2dmal
	c1ca58klA6AxJog==
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id 5b1f17b1804b1-4bdcf8dab20mr222017485e9.26.1798441478402;
        Sun, 27 Dec 2026 23:04:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:36 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Mon, 28 Dec 2026 12:04:12 +0500
Message-ID: <f60ab2d6a468d10204b439ff84b0dd77f9079914.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230440_689622_DB631B74 
X-CRM114-Status: GOOD (  16.70  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64-bit multiplication can wrap for a far-away deadline, such as an
all-ones CVAL. This can produce a short timeout or zero for an unexpired
timer. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result so that it is nonzero for an unexpired timer and can
be added to the current time. Preserve the existing conversion for
ordinary deadlines.

Fixes: 53e724067a4e ("ARM: KVM: arch_timers: Add guest timer core support")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..da5546f 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -28,6 +28,7 @@ static unsigned int host_vtimer_irq;
 static unsigned int host_ptimer_irq;
 static u32 host_vtimer_irq_flags;
 static u32 host_ptimer_irq_flags;
+static u64 cyc2ns_max_cycles;
 
 static DEFINE_STATIC_KEY_FALSE(has_gic_active_state);
 DEFINE_STATIC_KEY_FALSE(broken_cntvoff_key);
@@ -239,20 +240,40 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static u64 kvm_counter_cycles_to_ns(struct arch_timer_context *timer_ctx,
+				    u64 cycles, const struct timecounter *tc,
+				    u64 max_cycles)
+{
+	const struct cyclecounter *cc = tc->cc;
+	u64 ns;
+
+	if (cycles <= max_cycles) {
+		ns = cyclecounter_cyc2ns(cc, cycles, tc->mask,
+					 &timer_ctx->ns_frac);
+	} else {
+		u64 ns_per_cycle = (cc->mult + BIT_ULL(cc->shift) - 1) >> cc->shift;
+
+		/*
+		 * A far away deadline, for which cyc2ns() would overflow. Do
+		 * the multiplication wide instead, once the cycles have been
+		 * limited so that the result fits in 64 bits.
+		 */
+		cycles = min(cycles, div64_u64(U64_MAX, ns_per_cycle));
+		ns = mul_u64_u32_shr(cycles, cc->mult, cc->shift);
+	}
+
+	/* An unexpired timer must not look expired, nor overflow a ktime_t */
+	return clamp_t(u64, ns, 1, KTIME_MAX / 2);
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
-	if (now < val) {
-		u64 ns;
-
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
-	}
+	if (now < val)
+		return kvm_counter_cycles_to_ns(timer_ctx, val - now,
+						timecounter, cyc2ns_max_cycles);
 
 	return 0;
 }
@@ -1454,6 +1475,10 @@ int __init kvm_timer_hyp_init(bool has_gic)
 		return -ENODEV;
 	}
 
+	/* The most cycles that cyc2ns() converts without overflowing */
+	cyc2ns_max_cycles = div_u64(U64_MAX - timecounter->mask,
+				    timecounter->cc->mult);
+
 	err = kvm_irq_init(info);
 	if (err)
 		return err;
-- 
2.43.0


