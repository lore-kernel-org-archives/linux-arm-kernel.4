Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D559C606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xr31r7Pb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJN7F5Mz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rxaqEmCF740nw8tYqfwkda09B0Hg3CkJlHyWXqF0fKI=; b=xr31r7PbEfzq1Pvb8WLQipOvFj
	J4xHWFN7xqn8ZCXFzkAUjH2rDTnf89LMIlNy3YjSZGDGnwcFelZycbqlzF6d+UCu5bmbiLQWnKrRV
	8n+zTDJsDpeH14jLtdu3B6U6JCG9DWzm5nwM0cHyyAnMQyZUsvQzWG26B8XxsGKN2qJTZNNx+zuiC
	EzRli7yMXluHOragiJTTXs5FKMtEItUj5isBknNUBsFg0uifFkmGeFGnIhWk218ugKDgLx8v8OG5H
	GYFJb6nrSeBGu6fLDS20EFc+oT5FEh3unfsEeodeWNscRXjj7cWHHWeF+b8xeFs5+QRmAFk7ctUhk
	peUY48Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8O-00000000Gaf-2zDM;
	Fri, 11 Dec 2026 09:41:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8H-00000000GQa-2OiE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:41:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3031446EC;
	Fri, 11 Dec 2026 09:41:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796982100;
	b=kZQ6zJD5rCo7rzrAlBnWkUQoVj1WeMZgF5H2G4nQ1dt9h1hN+vsve+Fw65x8S0PbPdsy
	 I5769CXl0JGKQcWcYzCF4rsJOkoaYVoAZbgLLUdRcH2KW3RMFk64F5Y+KZ5aZvYJNjyKb
	 rVTdEN/o6F1hvunEU2Ofv8gLz3TpalGk/1/LvYszKaAkXiozq9t1PTy3G3feplvCzYLOU
	 reBlHKN/RXyfDgam6CdGzxxgeghDq5rhd+yWsiSxmHOUAl2LBsQlZmUjfkoH60H1rJfxr
	 M1J0+F/htQNJkQZAmRbP9KviOZ+Lpz+nTnwP5dNS4EDPwKwhB2JPY55B16H8kJt3PpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rxaqEmCF740nw8tYqfwkda09B0Hg3CkJlHyWXqF0fKI=;
	b=AzE8Yk/c3piYOdzCk8k5DRVPIpA5IbH2sdAS1sNG0dT86gKFN+oRl5hWDoshT3QZr9hL
	 YsZ4qt6XjY1Q1AuQbJb08v3CzSn7g0BVwbKzqV6OcLZU+I9GKaJCoWtPnXHxPHFZVApe4
	 vFe9d2Rh20Qk3Rt/U6RFdJqGexEbIJua+rKzb/bBBVPlDTHh+mzooEWys5QKTY1B2Arv5
	 773Jnb5+U1PN7TFgE2SHr5EuZJXuWp71KVrtuJTiqStMbPgBncY8xAlEhQCD7KRSaSEpF
	 MmjjV+hHJz46ROGDHeFx3bvTTxqY6tYzqO9d6rpglo9nrYDkrtdb4hl2JUQHS29rKfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9037E1F00A1B;
	Fri, 11 Dec 2026 09:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982100;
	bh=rxaqEmCF740nw8tYqfwkda09B0Hg3CkJlHyWXqF0fKI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fJN7F5Mzkvrprwl87hohjPVnWF69ah2miYKJmNSW21Skc/pi+s14izjhTjHFB55tf
	 3BdJoXzqAHSxcfae73Zhazsw0hxucTQZtQ2Cp+qTIWMDNGO9OKCGMRVWEKtNSTcnGn
	 s1edAfLeMsunicYf/KGTSGekxrCjQjKjOZ7gvwIHfRgEuI3fvGr4cA0t13ENo6JzNH
	 Whcb1g7MIlIAcVO+Bt023gmd9oKCWxH+aJmH23q6Pphu3E2Ny07tvmSz6CdFzuBSBZ
	 IJ6t6elUp361YWXPFxe698Hc+4E9abUHQ0yj/03p/gnBuRPmKDJgzS7NuicEWr7jkb
	 1iEzoEWKezRLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A2FC5276B;
	Fri, 11 Dec 2026 09:41:37 +0000 (UTC)
From: Yuyi Hu via B4 Relay <devnull+guyues111.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 18:41:30 +0900
Subject: [PATCH 2/2] KVM: arm64: PMU: Include the saved counter value in
 the overflow period
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-pmu-overflow-period-v1-2-2e2438774a54@gmail.com>
References: <20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com>
In-Reply-To: <20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Andrew Jones <andrew.jones@linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Yuyi Hu <guyues111@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982096; l=2772;
 i=guyues111@gmail.com; s=20261211; h=from:subject:message-id;
 bh=xMWkB1o448bJryDbW6m3S4SOs6APy+C8jLOO1ClkrYM=;
 b=NzaCT1pJqvoWFdbSjp2v4DKhZN/TVpuugk9uf3yWisYyFz3fuJ/UgtZ72Fr68ClnDvmrFPzVS
 Lvyo2A6tlIXANZdqeoWvD9zrAzFEuzuKFgghsovHjOZqLdmcuhQxyGK
X-Developer-Key: i=guyues111@gmail.com; a=ed25519;
 pk=4g/cWI3zaAWPXmamefl6B0wJdTdO2BHjA700ehnOal8=
X-Endpoint-Received: by B4 Relay for guyues111@gmail.com/20261211 with
 auth_id=1836
X-Original-From: Yuyi Hu <guyues111@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: guyues111@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yuyi Hu <guyues111@gmail.com>

On overflow, kvm_pmu_perf_overflow() resets the sample period to the
number of events left until the guest counter overflows again, but
computes it from the perf event count alone. The guest counter is the
value saved in the counter register when the perf event was created
plus the event count, as in kvm_pmu_get_pmc_value(). The register
keeps that value while the event exists, since a guest write to the
counter releases the event and creates a new one.

Ignoring the saved value is only correct for a counter that started at
0. A counter that started at R takes its first overflow when it wraps,
with an event count of 2^32 - R. The next period is then R instead of
2^32, so the second overflow is reported when the counter reaches R
again, before it has wrapped, and a chained counter is incremented
early. From then on, overflows are reported each time the counter
passes R.

For example, a guest that starts a 32bit CPU_CYCLES counter at
0x80000000 and lets it run sees the second overflow when the counter
reads 0x80000000 again, 2^31 cycles before it wraps.

Add the saved register value to the event count. Read the register
directly: kvm_pmu_get_pmc_value() calls perf_event_read_value(), which
may sleep, and the overflow handler may run in NMI context.

Fixes: 8c3252c06516 ("KVM: arm64: pmu: Reset sample period on overflow handling")
Signed-off-by: Yuyi Hu <guyues111@gmail.com>
---
 arch/arm64/kvm/pmu-emul.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 1368fe42da10..4a7addb89e6f 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -542,15 +542,20 @@ static void kvm_pmu_perf_overflow(struct perf_event *perf_event,
 	struct arm_pmu *cpu_pmu = to_arm_pmu(perf_event->pmu);
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	int idx = pmc->idx;
-	u64 period;
+	u64 counter, period;
 
 	cpu_pmu->pmu.stop(perf_event, PERF_EF_UPDATE);
 
 	/*
-	 * Reset the sample period to the architectural limit,
-	 * i.e. the point where the counter overflows.
+	 * Reset the sample period to the architectural limit, i.e. the
+	 * point where the counter overflows again. The counter value is
+	 * the saved register value plus the perf event count, as in
+	 * kvm_pmu_get_pmc_value(). That helper cannot be used here: it
+	 * may sleep, and this may run in NMI context.
 	 */
-	period = compute_period(pmc, local64_read(&perf_event->count));
+	counter = __vcpu_sys_reg(vcpu, counter_index_to_reg(idx)) +
+		  local64_read(&perf_event->count);
+	period = compute_period(pmc, counter);
 
 	local64_set(&perf_event->hw.period_left, 0);
 	perf_event->attr.sample_period = period;

-- 
2.56.1



