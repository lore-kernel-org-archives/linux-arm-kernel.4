Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA35606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGYyoFTT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjMw8M0W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=; b=rGYyoFTTVQxd/x
	qoZ3L86f5ku6YxxdiFjPdTrNqXeL/Rw98hxgCAbb6CmRcRz8huzBEwvNDw+HeGiOQQRWvpKNEhIhl
	Cx6wTH2H1eokbFNxMEZ6pObtn+c+FEcYi/r7afg+MSi/LhiUna4scj5XZZnwf9wdW0MmTSTNjUg2M
	9Qi+e4q4BhWupuEqZRnm2W0W00Rv2z/BNT58LpClTLxCmb0aIjsBQIlRg1Mh/PHjroZ3XirxWtyF5
	m8QgvR6yR+0Wn19jDjoq3SHXxBFJkoJFLhaqmDBp7ZnKD0NNClSgZlnYnBs18Rnoa7JQzlzMedlNH
	eEowP/WcSJyyaGq/ZRVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeu6-0000000FR6Q-3fdM;
	Thu, 10 Dec 2026 14:13:50 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeu1-0000000FR45-1mog
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:13:46 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17102795e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912023; x=1797516823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=;
        b=ZjMw8M0WQOPEbHHV8bV6ApdKEUhJRY64+CqlSuC9DTLp3s/jJdsz+kKJD7Ca6/1GaB
         s0uENQwxR4vLMzb+7NpG52qWOf2ZZ5K0dYgz/9TJ4EwvPEfaiTaZPb2sUACo9a4frUA/
         u+RWxOOg/kvhGQuT+U26EUwTK4cnPuA/J5iPFfsRf3CmdHWWZyjf2kalZow3NFjF640d
         eZC4FfEuJiMER3dwXdpbN4vZYKd2wjC6R2jLEO8wKviblScnHa1/So+H8TgPQmlgP2Vj
         u6T+gqVQGVFFISNspA41abM2ArXLW+zm+r3fsLR+R9xGlCmnDQp3AamFv821V5AWylRI
         mUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912023; x=1797516823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bK7xkSa00HKEuQMJrqx1ZziwOfw7nLj8A1Sf4XXM5bg=;
        b=1HKSLxupouT+BA5p6dDt/H9PSw2xhRGmb8pLGKQQfgwxAdQw9RTsT8KolwYPvAbVLO
         iLOB/oYryFwef4lznFtctjF1E8dWm1Cod8pOQcqtOgazZIqT9y9lbSuHTM1FEkQm0noZ
         r8yEbimEkq1wn9vTIjAMzmDmmwY/vYgCg8L/F2nC+OgFeFKjZRpySyOZNT5PQ1xkPk0w
         Luhhgopr4NDsRGuJ20dn7JY1aNxxEtQzXeqbUyQAMetQbMljlfEm3F9TbRgvz9vbOPRW
         hHq9Miw13e/QCzbkanXpIXhJi4r45Z5c4z0lAtuWwpitkBTb+V9ifRtShKbkfo/Hi1yO
         JWQg==
X-Forwarded-Encrypted: i=1; AL+hErEDBg6UalQBSdL2ljBwXncbiGrwmvvVv7n/LTXcdt7OdD2YT7y/iWe2W4aRUzoljNm/FKDLcR75b3rTouJEQgJr@lists.infradead.org
X-Gm-Message-State: APuU4Z+XzXZrj6qm+q37ofpF3rKZE2RlLXbGVqevm4GR6tEbrhgZ0577
	Pz/7O3FRoVRfuBQfRLIvb3/yU5+GuHVFwxC3W9udBPwjEJQr/Va9AmbL
X-Gm-Gg: AZFdTZfaxtl66Is75r7u1YPVy/0M2etRgJ2Ci8lDJ5+FHRKk+bFyiJkMiqrqYjaF0cK
	ol2Dk0+grkr9vr/RGyja5Oc+FtuKEDkuXlKDTIDDAGluiNujU2IgmY+RUUCDhfNuZTAvgeqSPIm
	6SWV8OhyTvNtOU8aahacUa3Xng0P0RCLDiyhtNWe2hxnR+5XZJryvSyGHY9BYKTtKDc3IjkBusv
	hh8oXz42jf6MMHkpOa0su7eBdxFS/MYh2AOtc8//Yi2pKKBnuS0l/m6c3Pq5fVL3nbjF1j8u+kK
	0gVO+/VMFn9T/fAvlKL0gWZ9ueiPy8fnx/geYi6Dl1uX7Rr7Lbm0o1NQyDPQV2/LaGqTozMrQhj
	Bhs+DOugN6CvJVa92RJeGoLtXufPfzRo6kMnFY3bjHcOw3EmMFrAGZd+6APo9lQLVfYj69wZz2O
	jeD+sR8n0KMMR4gXjvSirnC17+zQIIFR8q5vyLUJ0PwygtGuaSyQgwkilfu82keKexMwFOBcLNa
	MfrmuOfbQ7ATunf6wC5koE0f+ff1HFh73FFgWguHwszK+Y5JSkwa3amTnx/CgEZ4OFwW+WQS/7X
	WfLf+KGHLyDqGapeILPQTy9+T4TPsI/46Kfz1SzD7EB/iKFly30xITGz4wqVhOojybrcR5PVQkC
	t5o2bVhFRKaD4JUmONeCnu8ceARy8
X-Received: by 2002:a05:600c:1d1e:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bc0ed52b44mr115592495e9.24.1796912023341;
        Thu, 10 Dec 2026 06:13:43 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:42 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Thu, 10 Dec 2026 19:13:24 +0500
Message-ID: <aca93ec2b0fcfd0370186fab93da311e45f87076.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061345_909280_FE7B6050 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64bit multiplication wraps for a far away deadline, e.g. a guest that
programs CVAL to UINT64_MAX. The result can then be anything,
including 0, which makes an unexpired timer fire early or read back as
expired. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result: it is never 0 for an unexpired timer, and never too
large to be added to the current time. Deadlines that cyc2ns() could
already handle are converted as before, and a far away one is waited
for with a single soft timer.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..da5546fb71f7 100644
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


