Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B80606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJOtqWAA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mzM8mWG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=; b=eJOtqWAAByS7FyB98sn3T3JOdw
	H26cIbSOQuhkIfRH/F3oX5pD9bI8AK8VgsLtfbt8OwhtGxH3hUeCRISs6y9LaBSsRMCXC2wZMUqrp
	8mtBR6vqw+NoGXVKyNGEMAKTGkwJni4JSmjWJPWGTb5rgkDm+OAWEu6EmKHh3Doy03t/Msdmz5V2A
	TXZ8XWTuWFCB+9Qf1/3u2GtKbIxRcv0EGIfnqvtm1p5hx/q4taPBtZYXPyIyrjpuh6A0FAeqOwmlk
	lu+vD2WYFlRF9lYhj+jmdrXvW31aVzXxP+LFM/EEU9devp1AAdVJkmu5Vx5TOxNVNdPTMNumw/K+g
	DRQI2sRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H9-00000001dl4-3k15;
	Fri, 11 Dec 2026 18:23:23 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gb-00000001d4b-1Wqx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:22:50 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-571bc0b66d7so1604518b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=mzM8mWG2KY5I1ZByGv8hWdZE+bFxvBcsMk4M0GUe0HqS/8/ME0tl063IZ9NMH/4dsU
         rJKjQX6RXNWMa1JkYnAPuL99glZMI6OsWCyNZhevpd73WF8w+iYTUkoGsVpXC6+lSg/d
         cyEgRgDJj4SUDODDnmP/ShC6Bn+++iqczPajzSdMKlaCA+nJtdn0JPS5dDbO1uBqGhQ1
         ccJkUGKQfq7RpX1tReLuxUH/WniHrhvCy/pN+6v9WCJPrKg55pyWQheFTi/edcatzTWR
         7ZBtkTDfMGMD7EixKFUfdM3dXik+rK/4BlRnmZFgH1IJXXSu9nYkKBJ5HM/suDnLd7OG
         BUtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=Y4li+5JrErdiRlLqm1d38+W989hHtZOFTug5juZ7DwjmAmmuopLIrwp9bodpjJNFq2
         T2KZcFoxopqguVVjYaKPm/4AUTLkncn2slaZCkJlI9lkmupLlQ5Uq7csHKy8UbRFM+x3
         +e0qj1jtYjQrApWCV2SPR8pUv2utD8Xqsq71xX6A0l3cwx9uPSFkpz+B3WN1c3dC/63/
         57nG6G+3WG2r5sWr6fSUIuEv/s6a1FP0/qQRAwvljNnG2Y/svtIOyVsaO3xkZpgSbuSS
         HT1lIpJU/Au4MMJVkZ27GAiQ4IwaEBAKUH7QxUvs9Bnn6KxUvVTFfsZ/wqIXK8yDufXS
         GZww==
X-Forwarded-Encrypted: i=1; AL+hErFtvfcmtVhmjConCcFxk0DIWeahSaqDh1B9xfu3h6qqow76nQsVYDvPDWdp+kQfmSGY16AoYCTCQFerItF6/0W1@lists.infradead.org
X-Gm-Message-State: APuU4Z9PbQMXbGASGfE+F3uTntHYfTX7rc3hbAdsgSZvj5ohrFtfIsQE
	lNCJRcGn7WhGDOROZ7XQPeJ1XUgxD0I8s7qLaxY2+4hIt3KV5BIFXSasyla+3XHFkaiSoEpHcz+
	ZN915wz3OvgfSDyjgg/apEDXMpg==
X-Received: from jafz12.prod.google.com ([2002:a05:6638:6ccc:b0:624:74eb:fc5e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3ea:b0:57e:dbc0:270b with SMTP id 5614622812f47-57fc638cf36mr3539141b6e.59.1797013367547;
 Fri, 11 Dec 2026 10:22:47 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:15 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-9-coltonlewis@google.com>
Subject: [PATCH v11 08/31] perf: arm_pmuv3: Check cntr_mask before using pmccntr
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102249_410359_A6265C2F 
X-CRM114-Status: GOOD (  13.59  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the PMU is partitioned, PMCCNTR_EL0 is reserved for the guest and
removed from cpuc->cntr_mask. Move the PMCCNTR_EL0 availability checks
(cpuc->cntr_mask and cpuc->used_mask) into armv8pmu_can_use_pmccntr()
and un-nest the 64-bit user-access fallback check in
armv8pmu_get_event_idx() so host CPU_CYCLES events fall back to
general-purpose event counters when PMCCNTR_EL0 is unavailable.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 973d4abcb3a6e..9ce915754b0a5 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1013,6 +1013,10 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (cpu_pmu->avoid_pmccntr)
 		return false;
 
+	if (!test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->cntr_mask) ||
+	    test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
+		return false;
+
 	return true;
 }
 
@@ -1025,14 +1029,15 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
-		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
-			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
+		set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask);
+		return ARMV8_PMU_CYCLE_IDX;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
-- 
2.56.1.987.g2ec0ab4260-goog


