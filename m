Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCC0BvLV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgjdPi1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=; b=zCC0BvLVAgJdKl
	7wmOiDxSYalwOJgBj5/zDnqGDGbFdEMi3YzFMMi+SvMOgT6olfof5NZHXJ+1xaGcd26/SuN0aXMJS
	+MOJX/8R6mK777vVYTmZjaI3WjuEbCrmOL7Gnjhq5BdK3G9W6vv8PEug+8dNHmgjPwCViwzJeDnnJ
	Fgosh6OPICdf4NOD/oyJCUbyFhthEu7vlpo0Tuj24mKZYewUAyesqbN3FgzjmsQs+9YYouGGFeUap
	oFXrn+yuU5JPjcsy0MR0oAzEazFeSuWjCmHTL8rWnUtlNmi3mg+bzGav/96g7MTjd/7VvJQDowkbT
	61R8INyWyJLxlkL1YqNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipl3-00000005K0O-0x80;
	Wed, 30 Dec 2026 09:14:09 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipkz-00000005JzE-28TA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:14:06 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so45512545e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622043; x=1799226843; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=FgjdPi1tUwzJKYC0sLjEGObgHvtznKiL8pzmdpeixAtctB9CV3TWydAF8nuZBc5XZ7
         fzVAk+f1IAXGo77cEcZeXCmq2B6RW9tSdC13EN6qpMSTD53UZBmfZXD4SnygwU+OPry1
         RWD/zdDDmuZDw8Kt6ZTHwgR+B1bH0iTDp9g1rPdrrESgxpW+ncRbxS0FVoqNu6DcmVJI
         l2mbhUAHqAyaXAX50pXEsLdZqS6INIQu6RG0AN5YEDIJ8LjOid/yQqPbXF2Wu2K2WDHE
         Jk8sJP33JlR6VQw/Y+3swtdGdbSuj1SInhity8+EEUsctLYIpB5vmiLeGpjlLV5rZCeB
         rDMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622043; x=1799226843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=C3ccMX2Jx9E987ubV0aIMojw87V1F03fPYKRuP/TjQ2/V60iqsXR/bTz/q5zTqPN8Y
         4xeJaDC/ChHyJYMf+9YvXuqa2p5INK6GIzgHL4XUDfqy7qxmcR5kTMIumx4dLbhrmSG8
         iot+efmc6UvJlRuVtyLdArPWVTW6F4UGAMiaQ4MSdm2I6AbgPRegwoNj7diz8joLBqt5
         Gb1XrltLahL3fxlWlW02hXzaI8fLNeOnna7UnLLvl4upO3GmSQdMjl1lIQWRutG9rtiR
         nuNJIbzuqY2MKJ7YjqYIGIZg1l10Zg6dJnMpCiaSaQQoRqDhYZWM2iEdO4uJK1HBsHSl
         0HVA==
X-Gm-Message-State: AB4q+uFTwpttd/0fGkVDSxo8bhgZVYKKZwQUZd3TUlQJC1PqPCopy3oA
	Qeb1dqXQz1JsV+wAv4hYPH6Bkxws1ovIrb9W4hngHXXK5CrwIU9tWE1Qc9QX8Vw8rv6CJA==
X-Gm-Gg: AZFdTZfYub9IBIEXRgAEp63ZwB0JJC/1IpQrBMujJ92otRBjD75RYCUiqKqyxmJotXh
	bfhwIJzUe8cJK17o3unl+STe/ydT1iNqoj0GPh9qsQmTxbUxu+3xnd8FnUmc8ejDaAtVZNjzjxX
	3AaXuXYZZ2/wnf+aJ4wcK0jqLkhQwlQesUgQ6AfGl2w1z+uHf3aRMS4Jy/oLT2f/UkVQgrv4yd0
	z1QNdCRZ+jMn74vaJw8WorW3dC0/CfstoX52kzWe3ya9oZon6m+jPxtPpJlUxH6jItvYsCTOR2K
	M60QVpdjJR/PomTDCw2Zkq8Fvo+zNUGJiPdSHpsiZnmCeWMcMeuYc9GhvlDdVV33FQ2mL0NB+Nn
	Utvfxe5YvQ+TgsY8NpLW+wXFL9nWejKp6zMkLgoI2EWi8fUJCa34wb9Fc0f+hyokZurvwdFJS0w
	RKV1JfgHuZc4jtmrdri0k5+/yZOdf6wP4BB4CC3Z17XCbkJRuUHPTHeYPaNs7d7QcL0JRUrwKsw
	cwL9ajFXkNzGID83gndmOWgwp3vk/NzLEVcOtax92lbfN9mTmc8o71QlWTHD48DB39GYsRCsSba
	+VqE80HOAsjT5vgfl13bewp3i5l3/nQWRig6HXPEoEsd/5M51Y8IK+ll0wBIfWCfJa1drOUIZGn
	kZ1VUkP4KkGPYy1hJoH73K3+V7UVMkcTywMs=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr380768115e9.15.1798622043467;
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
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
Subject: [PATCH v3 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Wed, 30 Dec 2026 14:13:44 +0500
Message-ID: <20261230091347.346701-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_011405_571745_7581988E 
X-CRM114-Status: GOOD (  18.09  )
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

Without a wrap, a distance of 2^32 cycles or more cannot convert to 0
ns, so a 0 for such a distance is a wrap. Return the longest delay
cyc2ns() can express instead. The timer then fires early, as it already
does for any other far away deadline, and the callers check again. Every
other result, and the fractional ns carried in ns_frac, is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..f18c0f1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -245,12 +245,27 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
+		u64 cycles = val - now;
 		u64 ns;
 
 		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
+					 cycles,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
+
+		/*
+		 * 0 means "expired", but cyc2ns() can also return 0 for a
+		 * timer that is far from its deadline: it multiplies in 64
+		 * bits, and the product wraps for a very distant deadline.
+		 *
+		 * A distance of 2^32 cycles or more cannot convert to 0 ns
+		 * otherwise, so 0 here is a wrap. Return the longest delay
+		 * cyc2ns() can express instead. It is shorter than needed,
+		 * but the callers check again when it expires.
+		 */
+		if (ns == 0 && (cycles >> 32))
+			ns = U64_MAX >> timecounter->cc->shift;
+
 		return ns;
 	}
 
-- 
2.43.0


