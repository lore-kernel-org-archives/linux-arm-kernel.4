Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C83606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IHydujRt;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QRrlBc9w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ji1o1VoS4yP15YNTN7lnkLB0BEQARlG0qM16rpzVvTA=; b=IHydujRtP5Uq8lQ5m7DSIYFwlu
	TqN+bzxZQ+8q0mjZ42eSnwymCYnWbtGwFC+BYB5h3BSMAu8lEgrQ3vtqdg2bk/1fMyIo3m+cb0ONb
	ubqTc7daMyCR511UVkpQ4hqdEcz9tVJ0Et/KYyTLsRKxWiFyjzFnDrmuw4Ax4s9inf7w4RMPgwEoC
	OXHtpkUvjnRxbCEjQDHBsyrsgKpuAlwaRnPk0kl/A+mslK8HWpXekFdn2/9+CJUKfeQ934V3fBwUn
	2W/9QtxoaHD0xVCIamdqqvbQLDdAXxE9WvqruzTl61+Yr5FymYMM8A8nBqSxpXAwB59SnIFEqY2Ce
	4uyteXwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF5U-000000096sa-2AQz;
	Mon, 14 Dec 2026 23:04:08 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF5O-000000096pD-41dI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:04:07 +0000
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id DEAC220B716A;
	Mon, 14 Dec 2026 15:03:54 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DEAC220B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797289435;
	bh=Ji1o1VoS4yP15YNTN7lnkLB0BEQARlG0qM16rpzVvTA=;
	h=From:Subject:Date:To:Cc:From;
	b=QRrlBc9wVyRSxz/tFnH71GjRWxJKwwRuVr0awwjAvtoKfZUs6nXJ1Fbc9fajtoGcP
	 cG9La3aXmLPClvoeuAKqyjE6WBqSNb1gSRNQWxbmagm1iXjbTr0GSFKZi2VWUDDK7J
	 IKUc6pjnaSYrZ9KQJNCNi6kfnl5sYkCTQEjWXkHA=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Subject: [PATCH 0/2] arm64: hyperv: Handle hypercall timeouts in CCA Realms
Date: Mon, 14 Dec 2026 23:03:12 +0000
Message-Id: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALB1IGsC/y2NQW7DIBBFr2KxLhYMwaZWVfUeURYYz9RUxqSAo
 0RR7l4Sd/mk/9+7s4zJY2ZDc2cJLz77uFaQbw1zs12/kfupMgMBnQQp+HzhKXs+386YnF0WXnz
 AuBUukZwhqw/vPbB6Pyckf32pj6ed8zb+oCtP3/8i4e9Wm2WfsYA521dzaD72pDgI0EZ1rTJaK
 wlc8pBsmWP6Wvy6XdvgXYo5UmldDJ9P72gz8grBl6EBkIbA2E5rQDKkrNSaFIl+7PUEVqKSJLq
 JnR6PPyDRF+AOAQAA
X-Change-ID: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797289440; l=1354;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=AY3luTpxMlIzujZRyhRjYhcbTEwcotv07b6KJ2vHuhc=;
 b=37In3kgsnHmstj4ACAFvnz04ErSd1RMqjREQ4EaIjr/ndE/MvWXmrCAzc13r9rc1UoQuTtyAt
 z+A+LNQxhi8DoaydtwScJ829RwiFI/Ru4TCKJh0YSfXuC+4IGd5XcVC
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150403_026572_826ADAA4 
X-CRM114-Status: UNSURE (   6.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

On a CoCo VM, Hyper-V cannot transparently restart a long-running
hypercall, so it returns HV_STATUS_TIMEOUT and the guest must reissue
the hypercall. Mukesh's series [1] handled this for SEV-SNP and TDX
guests without a paravisor. This series handles the same scenario for
Arm CCA Realms, building off Mukesh's series.

Patch 1 consolidates every Realm hypercall through a single helper, and
patch 2 implements the timeout handling.

This patch was tested by booting a Realm on Cobalt 200. However, I did
not do anything to force a hypercall timeout.

[1] https://lore.kernel.org/linux-hyperv/20261204025836.3855312-1-mrathor@linux.microsoft.com/

---
Kameron Carr (2):
      arm64: hyperv: Use a single helper for all hypercalls in CCA Realms
      arm64: hyperv: Handle hypercall timeouts in CCA Realms

 arch/arm64/hyperv/hv_core.c | 61 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 15 deletions(-)
---
base-commit: 2218f28a6552ef8f3a155f3f07b75d2a1e31f06d
change-id: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
prerequisite-message-id: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
prerequisite-patch-id: 8cfcb23f4e7560bea0e98b6ee6b32c4e62a46cea
prerequisite-patch-id: 3acbf47bb139104070b89d0db3e33124cf5252f2
prerequisite-patch-id: 0f8bcedc2907a48c928e5dca78b2100eb9c96694


