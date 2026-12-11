Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E75D606A699
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXMnMd2I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/ms+NgN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=; b=uXMnMd2IgC0dscs3MQ0bMjx0A4
	xgbik/QHvyAXFL2DtRl/PIDLuATa+9O622l7MU9IRNB4tqtc6/V61ryQiVWG6StliGH4PLFptKG8r
	M2M7zsWcl7MGC8J5tQw/pgjCC2tvrjGl9wr9wPaflZiYhaUaR/a9qZzMQZmk+hTOReN0hzreJIWai
	FshSQ/e4HucgxpD2ObfBhRblDYsDAPXre7iGHV9NCzsQeZwF/aEZ1ZP96zMi5nfvf9emQJIPuxg/1
	HK6FkcdPJJEugOjHgjyI6Nk5fTpNlp1twVze17b3nKht5ULYO2lzDee6RTGRpZXckJ82AIunfSWBm
	r7RZe4ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBH-0000000HRJs-18dG;
	Fri, 11 Dec 2026 06:32:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBF-0000000HRJL-1Llj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:32:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74E9A6010F;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970752;
	b=k4z87dJqSZF8jqNUeig2gmymuZeXFEAPcFpldggQ9XbOFilu1FD4tNuqQ7qyMjGW6eP+
	 W1Ql6EW4gmWw9vLYkSBcRUadSlxLsOP/q5BFsuHQXfyydyRqQQ/rr6N7aYwMjEXKydjJT
	 dKKb0e+W/2isrM4/sIbE+XmPotgLWgSSuCbIu9pzznkqy7qKkeiOXb6YSbfkShTgs9M+i
	 LaUrFDP4h8hZiL4Qg0kvE0Wm2iNddsmBlpVcUt0Kt9yT+gHJ1VoyM6aE1jr6bZLTNCbgv
	 MVlFdfr8DKsCIfOKDkkl7CM18LfTQxqFssM38h6XkQXGU8mnptUKPbfdVB5CmmPDSgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970752;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=;
	b=HjyKD3xuWC7dZX/ul6kSGMkzmZ52SsI0DEs8ZW6dCYoT/Z1Rl5teWRenCkg6ogf+Skd4
	 pCQvN6SeZ3Y4VWnh8V6zlKhZfwGq7s8dGqSPA+Vjso7+w6pKgy6pK2OtJP7bnOr4bLnem
	 Q+3gMKstD+wFIpGe0x6edXxHjPGK+AxxJj1FjcpsbKjDSPkUg+kunLKZs1LXnR9i5Yjcn
	 hN7F+i7GBCWean6MSTVpX8YcP2q+YrAKIHwwjEvj3k5lZQ+4hKHttnaeibiBM9kQ41YUE
	 RiH/r+QhmSnU18QMJ7sdrtru6rJDW+XbqI0rzle0nouLov5Iba0m2vlx8rBtGitQD6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 855A31F00A04;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970752;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z/ms+NgN8HE1zSyjNwI9AYyxQA0uVFr3N6X53HwACBNntkd10LuyRX7Dag/G0vOyA
	 CmCHejfbz1JjWPkRXtczHPfRfi79twDsNhUZ0AYMX1UegwtbtZfBqRxyvJh4W5gfdh
	 tfZb0vaWqImQXpRMMFTBohIL9oC3ApxNLmF3pEAkQLPAsNyT9SFX6sJkNzx8BID+RN
	 sHg2TQDKSpSXJiZjoQ/6k0AOUoUbo3xPsTeIEEsKoR5o5BheWdY5MxRKcrEPn8ggS9
	 eA/2yVDT+UUlVg6RWxsduvtOXcfTmI4/5YiiOlM67n+/xdwgJ8GnjpMa+4g18kxb0p
	 8pe5goUkDLDpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4D165256A;
	Fri, 11 Dec 2026 06:32:30 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Subject: [PATCH v4 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
Date: Fri, 11 Dec 2026 14:32:26 +0800
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPqYG2sC/42OzQ7CIBCEX6XhLIbSQosn38N44GexxJRaMETT9
 N2FJvZovO3szn4zC4oQHER0qhYUILnoJp9Fe6iQHqS/AXYma0QJ5TUlPb6nUYYRB4jgDU4U7xc
 NghlliLSUofz/CGDda2NfrlkrGQGrIL0eCjG1uGyKc3DxOYX3ViLR4v/miR95eSbYMM57ZUTHR
 X2e56OeRlTCUvM3pskYaxmzndV1R8SOWdf1A+fRqMsgAQAA
X-Change-ID: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=2599;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=2YHaT4Mi5YZRW//aDi+/Qy7glJp/o4ZvImCE1gaqZag=;
 b=EzDilHA7vzhnhLGvOxbLUUMWU9qR3BAMVLdeKkBe2QDbgAMT/W9KyDFGnfDTPe+9kBi+zoOwm
 S5HWc8rZc6OANtk8LkU4MANo35gdZjp+ECaZQZwIy0AsYXNnwRGn+I3
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: sesame_h@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This revision retains Marc Zyngier's Kconfig replacement for the two
RAS patches from v3, and adds a separate guest-only VDISR_EL2 discard
fix. Marc's authorship and original commit message are preserved in
patch 1.

Patch 2 discards deferred error state when FEAT_RAS is hidden from the
VM: it skips saving VDISR_EL2 on exit and explicitly writes zero on the
next entry. The condition is limited to guest contexts because nVHE
uses the same helpers for the host. The userspace register interface
and vSError injection are unchanged.

Patch 3 is the existing MTE_frac fix, unchanged, with Fuad Tabba's
Reviewed-by retained. The three patches address separate changes.

Changes in v4:
- Drop the v3 RAS trapping and host_has_ras() snapshot implementation.
- Carry Marc's Kconfig fix requiring ARM64_RAS_EXTN for KVM.
- Add a separate guest-only VDISR_EL2 discard fix; retain host handling.
- Keep the MTE_frac fix unchanged, as patch 3.
- v3: https://lore.kernel.org/r/20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com

Validation on Linux 7.4-rc5 (fe6ff8d5d675):
- CONFIG_KVM=y forces CONFIG_ARM64_RAS_EXTN=y; with CONFIG_KVM=n,
  CONFIG_ARM64_RAS_EXTN can remain disabled.
- Built arch/arm64/kvm/ with CONFIG_ARM64_MTE=y and =n, including
  the VHE system-register object and nVHE aggregate.
- Native tests using the source-extracted VDISR functions passed 2048
  configuration combinations and 12288 original/candidate comparisons,
  including a simulated two-VM alternation. This is a fake-register
  branch test, not a real KVM or hardware test.
- No full-kernel link, guest runtime, pKVM runtime, hardware SError,
  ONE_REG ioctl or migration testing was performed.

The VDISR work followed the review request to discard state for
guests that do not expose RAS while preserving host state; its branch
tests used source extraction and simulated register accesses.
AI assistance was used for analysis, implementation.

---
Marc Zyngier (1):
      KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support

Minhang Zhang (2):
      KVM: arm64: Discard guest deferred errors when RAS is hidden
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/Kconfig                     | 1 +
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 8 +++++++-
 arch/arm64/kvm/sys_regs.c                  | 3 ++-
 3 files changed, 10 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25

Best regards,
-- 
Minhang Zhang <sesame_h@qq.com>



