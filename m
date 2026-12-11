Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7258F606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUb4XOkX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5artgCk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pN5kufF2/e0EiedPKEhis/Lwvp8UK62Cyg+osFlRoNo=; b=dUb4XOkXUdBCJXbuNfEZFOjXFo
	STty0wvZ+05y1pmoHiiOVdx8b85rdDXKigcArE99nvMrnRhYz9HTxo8mmZWZSg/mty5r5oIRRGKVv
	v0GSM+oKQ6ksz+XVm9b6fYf7hAfrMGGbziOh0Q3E0+rk63dIbU3rg0TrQO1W8kOYfN7ZXPbqto+ZN
	jvNAButp8YMGAHxc0zxgbYwGn5V+FtUysGokk5LIt9uUkhNx6EUsKcTOn3z7xR4LDp05EZ82WsTIF
	i/c5Bf8yyfosU25KSZW6ZQ2i64lX0ADno6uDXOolw2FI+xvXTuyTsdOorYL4RjLdun10IMy9F48Hj
	20DCItMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8O-00000000Gaz-3YHi;
	Fri, 11 Dec 2026 09:41:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx8I-00000000GRT-0eUV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:41:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BE5562774;
	Fri, 11 Dec 2026 09:41:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796982101;
	b=0pO9WsazLeC/mwYmFsarMx+AjtX40Qlgl8QSoJ4/3OINHQ8ZAEuZjndZ+fLytxu5Ej+s
	 moL23OqLmQxONwAQWDy9yn4n16RdeT0UMc6hYnONjIFFNEQVFmrMtaerjZwFEeQTbeubV
	 AdoT4Y6fYRP4xXZ1R5z7UJlroj7RBREzkkMVWi8E6xwjEQhRZMZ4qLvIqKn0bgvVEVV0+
	 8FDxCEPA4VwU5Z3NjJfEPfzRIKAEuiO6SZslvDGJWcYhnB80NelBwg4JfuULg6UmiUo/u
	 K0vHO04c+P4nqt/GdFFZA69wJBCE5t9JxjN8MnUfFOvMY7Q3a3mdtS8X/DRMDPYZ1XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pN5kufF2/e0EiedPKEhis/Lwvp8UK62Cyg+osFlRoNo=;
	b=lh2nPFDjceCGDCmK/l0a2ISXTXtyAbjZgdDLA2UMpZiCSynCemgrFjeVXMsrWl6wapsN
	 3aHQqJxTvY3tWfnU6Ntu3TnyaWL7clYZRJmvrtOOn7jPhX47Bb4SSC+9xkl8cl3bT/ZVx
	 vwjxn0wDk0MaJkvcJkJEzw6MwnqlV+eUTc4CEzxOn/6lk2wG7Hgo5Bsrv6gDYWnR1Pkw0
	 QQwSr0pC9hg7o0/3THmQngHGJG0rHz9vI4FamIhrRi0UOTK8D06mf0OdJ8h6Pg477Tipu
	 X7DqjLt3HNN2u2T5NlpDeDYtG4WldZBlgQhnYvxMFgLH/ZQCO/gHGEICo8K/tuTnKtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 662681F00A1C;
	Fri, 11 Dec 2026 09:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982101;
	bh=pN5kufF2/e0EiedPKEhis/Lwvp8UK62Cyg+osFlRoNo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T5artgCkPr5U42UiURgQ39SHVfsm80lEG88D0IclRHgKIQ9AalYezaEFm32W7Prb+
	 GSBjYjsyDcNO5djEF5uuPP0poYLfsJflw7QzwZ8hH/wlEG+lAYytZozS2yJWbD6BDc
	 wDnfj7kicLEubd42mQMKSj9L4ba/oAz+t2ylIgbM7nKHcKc977o0Mrtqm8/xdKZxsU
	 RVO+LQ5tdUOK6LAn6LnTUUFad7dCkvqGlFs9LnoBs54trcWyRsXTa/5ZkiTIJZcLgw
	 WnFMSCpsypzgjnnlqNf9G9WRxEi/qHbnY6q3loDopzBdEfIgQXg+XQ2vGhKt8R8zaA
	 52xeWSXjc/V8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF6E852768;
	Fri, 11 Dec 2026 09:41:36 +0000 (UTC)
From: Yuyi Hu via B4 Relay <devnull+guyues111.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 18:41:29 +0900
Subject: [PATCH 1/2] KVM: arm64: PMU: Never use a zero sample period for
 32bit overflow
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-pmu-overflow-period-v1-1-2e2438774a54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982096; l=2092;
 i=guyues111@gmail.com; s=20261211; h=from:subject:message-id;
 bh=aTBJ00p5aS2H6NlTt1PnCXQIsS7Zo3VCLrgg4W3koMU=;
 b=RmE6eyIHFEHBgaNV/rx3KIwSwlExLcr6dPHcYToIq2jIHwzs6/XKjD3TRTizjT35CDJaDiU2p
 JaFkolQcYS6APVTpOzCDYYkM3g/2aoHz+bNNRBIGXshzZtOSu5xwfg4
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

compute_period() returns the number of events left until the guest
counter overflows. When the low 32 bits of a counter with 32bit
overflow are 0, for example when the guest starts the counter at 0,
that is the full 32bit range, but the masked negation gives 0.

A sample period of 0 makes the perf event a counting event:
is_sampling_event() is false, so __perf_event_overflow() returns
before calling the overflow handler. The guest never sees the counter
overflow: PMOVSSET_EL0 is not set, no interrupt is raised and a
chained counter is not incremented.

Use a period of 2^32 instead. perf splits a period larger than the
hardware counter into several hardware overflows and only calls the
overflow handler once the whole period has elapsed.

64bit overflow has the same problem, but its full range does not fit
in the period, and it takes 2^64 events to get there.

Fixes: b02386eb7dac ("arm64: KVM: Add PMU overflow interrupt routing")
Signed-off-by: Yuyi Hu <guyues111@gmail.com>
---
 arch/arm64/kvm/pmu-emul.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index e2b28dbc0451..1368fe42da10 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -514,9 +514,19 @@ static u64 compute_period(struct kvm_pmc *pmc, u64 counter)
 	u64 val;
 
 	if (kvm_pmc_is_64bit(pmc) && kvm_pmc_has_64bit_overflow(pmc))
-		val = (-counter) & GENMASK(63, 0);
-	else
-		val = (-counter) & GENMASK(31, 0);
+		return (-counter) & GENMASK(63, 0);
+
+	/*
+	 * A counter whose low 32 bits are 0 overflows after the full
+	 * 32bit range. Do not return 0, which would turn the perf event
+	 * into a counting event whose overflows are never reported. perf
+	 * splits a period larger than the hardware counter into several
+	 * hardware overflows. This cannot be done for 64bit overflow,
+	 * whose full range does not fit in the period.
+	 */
+	val = (-counter) & GENMASK(31, 0);
+	if (!val)
+		val = BIT_ULL(32);
 
 	return val;
 }

-- 
2.56.1



