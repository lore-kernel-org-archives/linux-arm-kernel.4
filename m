Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D816606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fc2rwPPJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Boy5jTYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=; b=Fc2rwPPJ6X47AM
	mz3+/wA8WHhPR78QUuXQS2KZOU0S7qZQz7iyfrskWVMjlEkcQffoEuZJUuE/WrOkuSe26zBUr7a+T
	aeJDhZX6/ZK7OhgySYXvpHux7VLC1FgnCdjEDhfbTGvbUYBxpsdZhwc1BftxloaRCRuDGn6CCvIBU
	6B5+52MugGM8rTz7eg2Xxhxb9joCAnn1BffS3GAAjIFP4D+14whmHU90wrgJ0S1RMydSPA35TJ7LN
	zxRJBQ6bhfE5tLl6NWdT13gWLFT18fLuksRfZ/ThokTs/d8lUauTpNw0vkWGVKP5f08zbOP2acHx+
	KA8QlMDi0ZywZvTIN4pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHn-00000002BuH-2J5K;
	Sat, 02 Jan 2027 07:12:19 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHk-00000002BtQ-32al
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:12:18 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso39964495e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873935; x=1799478735; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=Boy5jTYN9pvr7be5Du392C3ixKuxHUy1z9qTVe1SG5E//4YDKypg4f6IvcDfcTQMb1
         ObDGftBvyHoEUrgTDST6hGQ3LZQXMzYq6Kf29sLFw4gopeJoHkbnOO6HETJYXMgssi9H
         VIiD457uzoVe35m1F7S4D8APO7ThaWZ8HXXV5DQesLRfM7cDb+EG+8OQnR7hFGm1rhvF
         aek6vPc1KF7TsDzCpxxkOtEif8poTb/HEy5F9ueCZ8hUSeqftcc3itBOJ9U+EM/2OVg8
         S6t+iz7Sc8ZpPVKigg4+PIRJFCH04DBu4m6x+5Vi4iAoK7Q/RCIECyZlBCjnioJUYGLh
         29VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873935; x=1799478735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RjihZdbaVMKhDztLw0lJZU+ft3XjFxKGYBRzVY5jmMM=;
        b=fCS+V4JeMWjR8wBRj3YLsrfhCLG7JALmnaV8bpZd8c8p4pD+WtX1PDIUQyKgIlaH6l
         1N4ktVRY6gcjkw6tIcLTb+MGv5rDAdVGTAvf6ILhZMjJOk6kzfeMEMoQwtVGkz+dtHGf
         venuqarg2Fb3ImwtGbzD9Wasrcq2iWzjnzToLtwP1Tns/kxZF5gaNKOUOTWR/t2XSCFH
         PG4Uxc7ZvGxE9u2XjOrb2tmiCjn1d+Pa92j8UjtXRaMOmu4U+CDBWyH0Oknhf8vug0xz
         WKWRLw3HdKY9KtavtgI2PUUsoiUwNfTIncpS9l284NJeF1ArlrefOhYF+Pu9DCWe2vS6
         6I2w==
X-Gm-Message-State: AB4q+uEam1uwTKUZxNplurm6UjZ7wiHDudUSrDFtJYXnaTaQ8SWQCNlZ
	Q7tDF+52QEugWfwz5C1IANTd2ERVreiYYjTh59OlZnghUBRtVWpFP+LHKlSAj+/hC1E=
X-Gm-Gg: AZFdTZfW8t7oU2OqemmNlrqa8jRn0D6S46yZ1Za3nWfWbaA9t4IA2iPHjAy2IKMDvln
	pqdnTKBOH55KudS6NY86Smn2bFssGAY2Jb1xhk6pDVMVkRCpVMzvABCq7P5gQ64tEMbndxvriYK
	gXfR/3VamGpITGdHDEMvI+YmLde24rd58TW53nOEeczsGsgp52DiCeXh0hmVS0vtHaW8jvaK3t6
	w9mb4mpNkAW47lucQJROjekTn2CPyn/atGiLBc4jJWVPXLOCJcfIZQQSqU2NxpD9Deg/pfixOOn
	EjYnrdH64kA7ihQO8OmofwnMUSBth3Ism3Wj2DyFwQaFYRx8QQU+6nV5T2d+zK7kqKVKK9mCo67
	6gaQUTieshMbHnSfMju6tSdabtlXMKefo0BsB5Jg6/xCjVyG5zS3OWlH9GdIL3MGZRPvIOTvFSf
	HYQFPSMlrGOkij3Lnvmx+RAwUFN3sn0D2UY8+J8OCUEzJ+jaFdrLPMxkm4oCTN6AjrHE5RN6Z89
	4fMTXMM2N36UJ6tWj15W3BxpH51vdMgx39MuN8aDzFY/Dnm8dzLSf9UXVXhVTOkVOzDGTJk5lBW
	mhtF1xP/NtaML6d5JqCpWXF+4enq91GOpdRZJ1qlpHxIwRW3audodoOZzOa9EQnV+/eTa5BYJKQ
	WHWDgmTewyfoDxw==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr380434625e9.19.1798873934640;
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:14 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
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
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Sat,  2 Jan 2027 12:11:55 +0500
Message-ID: <20270102071158.347246-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231216_797020_5327A667 
X-CRM114-Status: GOOD (  16.27  )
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

kvm_counter_compute_delta() returns the time left before a guest
deadline in ns, and 0 means that the timer has expired:
kvm_hrtimer_expire() raises the interrupt, read_timer_ctl() sets
ISTATUS, and kvm_bg_timer_expire() wakes the vCPU.

cyclecounter_cyc2ns() multiplies the distance by mult in 64 bits. When
the deadline is further than 2^(64 - shift) ns away (about 37 minutes
with a 1GHz counter), such as an all-ones CVAL, the product wraps and
the result is the remaining time modulo that period. This is only ever
too short, and the callers cope by checking the deadline again and
rearming the timer. But it is 0 when the distance is a multiple of the
period, and the timer is then taken for expired. With a 1GHz counter
and an all-ones CVAL this happens for one counter tick every 2^41
ticks.

Do the conversion in 128 bits, so that it cannot wrap, and keep the
fractional ns carried in ns_frac as before. Limit the result to
S64_MAX, and make soft_timer_start() saturate when it adds the delay to
the current time: an all-ones CVAL is further away than a ktime_t can
hold. A result that did not wrap is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..942720e 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -198,7 +198,7 @@ static inline bool userspace_irqchip(struct kvm *kvm)
 
 static void soft_timer_start(struct hrtimer *hrt, u64 ns)
 {
-	hrtimer_start(hrt, ktime_add_ns(ktime_get(), ns),
+	hrtimer_start(hrt, ktime_add_safe(ktime_get(), ns_to_ktime(ns)),
 		      HRTIMER_MODE_ABS_HARD);
 }
 
@@ -239,19 +239,32 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+/* A copy of cyclecounter_cyc2ns() that cannot wrap, using 128bit math */
+static u128 cyclecounter_cyc2ns_u128(const struct cyclecounter *cc,
+				     u64 cycles, u64 mask, u64 *frac)
+{
+	u128 ns = cycles;
+
+	ns = (ns * cc->mult) + *frac;
+	*frac = ns & mask;
+	return ns >> cc->shift;
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
-		u64 ns;
+		u128 ns;
+
+		ns = cyclecounter_cyc2ns_u128(timecounter->cc,
+					      val - now,
+					      timecounter->mask,
+					      &timer_ctx->ns_frac);
 
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
+		/* Cap the delta to the largest ns range we handle */
+		return (u64)min_t(u128, ns, S64_MAX);
 	}
 
 	return 0;
-- 
2.43.0


