Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A35606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 23:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dYLM3v/7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RskLD8LV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=; b=dYLM3v/7pv+CYCDZBCfD5V8ZIk
	OQUDDxxZbTbhcd/6Fv6cKTryvAuBq0MTVJJA6dwjDjkm0Lc7HBd1Sk8LeCJVCwH0lyy0Dmm9rrBfu
	hdMeySdQ+8jhD9rdkZp7ydodL20Lwl8aV20RVuz8hfKKG0duiJa7rBH/lkg3Egn2iv7IWxtLnlYP3
	6exgvMbZBdAJUpF4n7z0nqqQJL0kPVu52OfAAf2SmB87KHlA191JUt1Niy6of3t30pjlogjGmj/dw
	5jp+0pE2/aHwgpDfipjs7mtxCnQGQYZwG145QIfV1MgvQiwwRM9wRgck2fnuwZpaDXvLAgYZg3Qxj
	lA1RgsQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E3-0000000AXZa-0j7r;
	Tue, 08 Dec 2026 23:03:59 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb4E0-0000000AXYp-1i63
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 23:03:57 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4ab8b4887d4so154255b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 15:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771034; x=1797375834; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=RskLD8LVjUHCj2W2eH+H3TLCXXCh2SGBLhFjKMnE8y/MJV0RPb5gKqdshe8LQR/xLh
         K6BfD47ZywWmFoZwzbU0nZJOx9cVZ9rTL5vIvMVitmYRQIfsmU2yBVvTjish5HkrwfFd
         dZmf5v2Wn3qN5x14VQITzSfJhw4byUZQDbxs3RpPtNS5UG6PfF4ocNDGKK6yvL2TuE5p
         LHfeYtel+xP013Z1Lla5mLekhfzhzTz22ltIsdOV077oPulxMmfzlebxPTiHlM7x1HST
         cu6c1ThsZ9whfdir2QwZgClIbwezWpB/AvuogoJzf8s/MMSG2LASrZ9GTURtU9hsBgn2
         CITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771034; x=1797375834;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=YFcrq4oHsYtdVPPHttApiZAwgtqwmr23WQb2SrHPXm7sSo+L0MaT9iQVgSmtVeLUM1
         fLDB2Bob3PCoCxtQ6H6GCybnCaQ86Ep8lWqUPW+lAbI0T2R8zP6NfaizDMy8q9idQE2k
         dRgDNCLaPvjmhHoofiq0L1V2G4A7PIu2Qwnv++keBY2uLQjTZfezXdSzQ+skfJ4Qp+zH
         kxsWPAa32D2Gk8Fum5QbtNIn4NqTq7dcPWI+OTncSrsA/PUI5Ys2r0+R2OCnIZCkBGaS
         sDkn+12PJbL+B5TDYr+kalhBmWo4ZdNe+xboOKlXA9G7poEHWC1pdqqPTvUxKfhAwU3H
         L3ew==
X-Forwarded-Encrypted: i=1; AL+hErGByfYyL1Cl3kMRCLMud2JASO1362hZCOwFb+KKWrI1fSmtVI1sNJLXdi4nfnHEcfwGTys0u6BVKw5QM6bowPlg@lists.infradead.org
X-Gm-Message-State: APuU4Z8v8DwaaY95B41Sqqc6TaoaNzImK+oZu8bkXk5BlHkMbgt+cQn5
	o4ztb8+e2iV3lh8gBqEPNwklGP8YM6CFydkdNzlNtwredlPM96ZsPh3IjV4WIuEt39MIUmBIx4F
	/iX36eKrv4m6iWpaEfEi/ha5F3w==
X-Received: from jabel20.prod.google.com ([2002:a05:6638:4d94:b0:621:f7de:54e6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1585:b0:567:f784:f939 with SMTP id 5614622812f47-57f93f6401cmr612127b6e.51.1796771034262;
 Tue, 08 Dec 2026 15:03:54 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:51 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-1-coltonlewis@google.com>
Subject: [PATCH v4 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_150356_452114_C0615499 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When kvm_pgtable_stage2_unmap_tracked() is called with a size smaller
than a tracked block mapping (such as from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block),
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table while kvm_remove_guest_s2_mappings() leaves its stale
tracking entry behind in guest_s2_mappings.

Patch 1 checks nested_start in the shadow page table with
kvm_pgtable_get_leaf() on partial overlaps in
kvm_remove_guest_s2_mappings() and removes the tracking entry once no
valid PTE or child table remains at its tracked granule size. This
applies cleanly on top of kvmarm/fixes (including commit 8980b5ce5824
("KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size") [1]).

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v3:
- Patch 1: Pick up Reviewed-by from Wei-Lin Chang.
- Patch 2: Query only mapping->nested.start instead of the full range
  [nested.start, nested.last] in guest_s2_mapping_exists() to skip
  entries that start later (Wei-Lin Chang).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
Link to v3: https://lore.kernel.org/r/20261202001335.2306714-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog


