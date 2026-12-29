Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1C1606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3FYOHcBZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMx5HbXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=; b=3FYOHcBZyjSwbh
	dlQ3BJ2qS4OobFrQOpbrkkKGNqAl9eAqmzsRvy8LJh3DcG/w3PkyN0DH+hVnvi3Q6INcoCxOE3sc/
	4zAGTScwqop02E98/RU07e7OxgDA+ar6pm/B/prK1WO9ltcblgPnUseDohMUeUMaRqEHiW7E/yVxD
	aLJ70x9NEjTMM9qiZQP0oHeJ/upvUBe9X33e/vHU7LhBNHFbMHtS0Azsx4H6NgbktlWJZWzUniuX3
	0ZVKMFUI/OySi6/H3ls2EEdVqK50zXG1u2gwQVutfkQ5K8EYjwOJQSreXnnXWx4LgDyTyxpDoXVJq
	vfBdCO2BPCs37GpQ5SqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVIe-00000003q9d-1JxV;
	Tue, 29 Dec 2026 11:23:28 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVIb-00000003q84-29fn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:23:28 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3702702f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543403; x=1799148203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=kMx5HbXSH+2DCHNXigFE+8n/fPt2N+3ChQAb1txsiCA/TteCABLfsCniMAjFds7CVi
         ZlDF7Cf0m+Iae0oBUseYVqBaI/wV2iQvBoexSSMmS3wz8Ss7c1nerzyvCqSmSYPk28QR
         8/e/uZva1QCwIdV60OzN+G9yiaOkpeGMMQWsEt1tEL326isJlsiBLz05jWI/TW+EOuTf
         E3R0ee0TkKUUk+gt+pn8DwWKWvadJVUopA1OtR/wZ5f9qfQzJ9s5CayD0ZPJiWbAIeWf
         sWCcvEQHELmajhT/jf87M9Kc3+0c+FRE6mRoH8yl+fzFHrOrNXbOihiHsyGBQxZ1sV4w
         Y1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543403; x=1799148203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=ruajbrbYkQOnu0g+mN6xvC7/e7Dm7Uk9yexqMXe1+e+lNWYNIyxJc9EzNBVnMvBwmA
         3hYRsniHBz/zNaNCKK8JP78eoOCwkzzNnpos8ynIiqnI89EOUW/tVmc1V4erBaB6yhoh
         /m1NRJwjp+c+7qDpsdZTcbbNnSn+9NAvGA4hQnJrwIJOCflIMUZOoqu6LqlerM69QB4h
         /xLyNadi6ZHp58i0b83pTBj20epqXQ+O1143Hej6Dfv63+pisSEmW3p2EvUhIa8ayKSv
         M5qaGJOj3SGNfmMfyf8jgjqTPFrrA49vx+gbaYbZf2TL9jnMLlc0rhYI8NNs65uhFpHF
         I9Zg==
X-Forwarded-Encrypted: i=1; AL+hErG4ng2mbBdSO2EBYpOliJP5iGH77A11tGMN39RsWYvArw774oTuocNKj6kz6jcRV27ZdCZMXAJP1Yik18Lwhv09@lists.infradead.org
X-Gm-Message-State: AB4q+uHArmSuuHgOaXoh3n+G0V9XXX4H3WNBDwwoDXrjQ3cZKmXfLbCQ
	mjkNq+ifEk8788Z/bN47qnh5UWGFgJ0jSlQfNPiCXeVPjIWFgIVc99Iu
X-Gm-Gg: AZFdTZeicC7dtk+OA5eSIx/7fhxNlwyIwgNj4Nr+fZPRJrfy4KHv2ca7YaKPKdeGCJ7
	qCtWAyJEn2XYL7pOa5RVglUFaxRzFP/HqrpW6Iwb/Kfs370FjnlOlLbVRF22N3J9sYqspPQj1j0
	tfSV5NvYrzvrWMFXQTogkBH78dm12gHOcALFI7Q37IYXZLmu73rUaQtgBxnyo2ElY+UThxsBQM0
	iJeBf4TzrWcHhPqISQQUwTKaniWmGIMsOsKligv8Ls6FhNxn+2vroUEyoZYMHey99VnMsEu28eJ
	2nfPxqLViCWWcIKkKJsPlNQMplTSNjo8aOrmC9XSMbMX/wDbfzEuUFGssaSqHEHSDVJa+o8aFd8
	PwfDrXg1rdEaFKI1Huv+aACrm2Xk2QlBQdxjqn4TItYGrUZLFr28R4LwKicKXp1kPNpyq4Zbc0B
	Opl86qUlHYH0KlqA6YLuHtwiTHzXaVtzXyLiwnclM9ogF31trTvmmpTFSaTQr6nBZnS1SWRZgJ6
	WNIQtB3RbOZuAEs1iq9zzm30vlNj5hopzxUqukCovFK91a2gE4sv5cd839p3nGr+fs0+raMbU7X
	xv0oEl8VR8hY63LmIrIDZiXHpIUvaJniGPjLFcaoH8u0iaSaYzGWd0dxB1b52cBom+XqSrf0njm
	yuWgNhT6x17JgRg==
X-Received: by 2002:a05:6000:25c7:b0:4f1:61be:3931 with SMTP id ffacd0b85a97d-4f161be53cbmr14729184f8f.34.1798543403074;
        Tue, 29 Dec 2026 03:23:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm11330416f8f.22.2026.12.29.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Joey Gouly <joey.gouly@arm.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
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
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 16:23:14 +0500
Message-ID: <20261229112314.369596-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87jyksmpdf.wl-maz@kernel.org>
References: <87jyksmpdf.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032325_601391_887C5680 
X-CRM114-Status: GOOD (  19.88  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> What do "early" and "late" mean here?

Relative to the deadline of the guest timer. The host hrtimer is armed
for the ns returned by kvm_counter_compute_delta(). If that is shorter
than the time really left, the hrtimer expires before the guest's
deadline: early. If it is longer, the deadline is missed: late. A
wrapped result can only be shorter than the real one, so the hrtimer
can be early but never late, and kvm_hrtimer_expire() and
kvm_bg_timer_expire() already deal with early by checking the deadline
again and rearming the timer.

> The wrap period of the 1GHz counter is in *years*, as per the
> architecture. How do you end-up with a 31 bit counter?

Sorry, here I did not mean the counter. The 36.7 minutes is the wrap
of the 64-bit product: (cycles * mult) in cyclecounter_cyc2ns(), not
the counter.

At 1GHz, clocks_calc_mult_shift() gives mult = 2^23 and shift = 23,
so cyc2ns() computes (cycles * 2^23) >> 23. The product reaches 2^64
at cycles = 2^41, which is 2^41 ns at 1ns per cycle (~36.7 minutes).
Any deadline further away than that wraps, not only an all-ones CVAL.

> Not sure I get what you mean here. A timer that is sometimes wrong is
> always wrong, so if you think anything needs fixing, please say so.

The bug is that kvm_counter_compute_delta() can return 0 for a timer
that has not expired, because the 64-bit product in cyc2ns() wraps for
a deadline more than ~36.7 minutes away (at 1GHz). 0 is taken for
"expired" by:

- kvm_hrtimer_expire(), which then calls
  kvm_timer_update_irq(vcpu, true, ctx) without looking at
  kvm_timer_pending();
- read_timer_ctl(), which then sets ISTATUS, so the guest sees
  ISTATUS=1 on an unexpired timer;
- kvm_bg_timer_expire() and WFIT, which only wake the vCPU (harmless).

At 1GHz, with an all-ones CVAL, the result is 0 when the counter is
2^41 - 1 (and every 2^41 ticks after that), i.e. for one tick every 36.7
minutes. Any evaluation that lands on it gets it wrong. That is about 1
in 2^41 for an evaluation at a random time. I dismissed it previously,
based on these odds of occurrence.

But the hrtimer recheck is not at a random time. The hrtimer is armed
for the wrapped value, so it fires when a multiple of 2^41 ticks is
left, which is exactly where the result is 0. For example, with
2 * 2^41 + 1000 ticks left, cyc2ns() returns 1000; after 1000 ns there
are 2 * 2^41 ticks left, and the recheck gives 0.

What decides it is the distance left at the recheck, 2 * 2^41 + delta.
A late hrtimer (delta < 0, the usual case) gives just under a period.
The result is 0 only if delta is less than one tick after that point.
That is rare, but much likelier than 1 in 2^41.

This can be fixed with the smallest change that restores the contract
of the function (0 only for an expired timer), such as by the following
diff:

@@ -251,7 +251,13 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 					 val - now,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
-		return ns;
+
+		/*
+		 * 0 means expired. The conversion wraps for a far away
+		 * deadline, which only makes the result too short: the
+		 * callers check again. It must not make it 0.
+		 */
+		return max_t(u64, ns, 1);
 	}
 
 	return 0;

Regards,
Haseeb

