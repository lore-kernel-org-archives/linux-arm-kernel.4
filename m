Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C959606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NieGSR+p;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOYebSO8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=; b=NieGSR+pKdSyQFtHNFy+stGSpb
	Iw563AiLZ4yRgDZb3Fal405gUMl474u3sJuvwZYUauWQhbfJi6yu4L73wL+NDSquo6Yqpi95ZjmM4
	8uMCkEnYViSdVbbrK/5B3a6x1dms6GqjvUdc6tdbfTnUKkJKjBycUeCsVrpeiXN463kP/fxKUwrdA
	P5go9PdTABI29WvU6VNzPH4RWTiOqIQxgSe15XjUc7VNYB0oM28kPBk5v5MGQm5XYviCgx7ZL9Nf7
	bwugVDWs1BGutCKCKwNPkkmXg8Vtj1dJLviAWWjTl2oXsvDiyahXMK2iuVpcAf0IWNI3qL7F+6Uw/
	9eOUcRaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXye-00000009iSQ-1Dao;
	Wed, 02 Dec 2026 00:13:40 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXyb-00000009iQq-1AYu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:13:38 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4c7f887ac6bso20815379b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170416; x=1796775216; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=MOYebSO8tVhJEA/SxSJ5a6kZfh4leJ8XEodfIp7AnTamJ+O4gQXY0Ha8PMUyX+ctGn
         V8xrh3HRlPIx66GJagjS43hls+jk80T3Z/ldWIc36xYLgJjPv37/E9LvrEwaT5swMes6
         e9ES93ig3yP4OYCowbpo2rLaSP2eAInU4uUoJlEPhs48hT8ggYws0jRnd7mUvpIRi5iW
         sHMPz5IuBr0zpxlf42TUK3Re9LQ5uP4WsLPW/8mfcsSN7el2FKphfdlYPn3aSEWX47og
         uADg4KQbiv8hNIam9R5OuYXZfykjVsTbCzOu7Ahi+oCtGIR6pMpboLLzSCuRVrWiGam2
         KlWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170416; x=1796775216;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=RfdEUoYAS+QSt4+0w2pB4C31kIngUegF0vIFSbRxhW0gGn/r07U+hf2K4PPfuz+n+q
         J+lbCIoLl4f3JZHnitj1LMZ8Xcjq5/5us+UH2ocwalIOPATKf1WQ3pN2rl63UJ2ARm8r
         MIo+OuNn4ax6xfyGbb+qgLVTmI4tBsuj/G6xV7qAh2ClPkPZ9bGl+JumQWNwutYior7T
         mb/Py19orUb/kUO8Pwz0fQRUf5oqq9pMK1BVPA6wv7FP9nLTApto65A+TenDvzUYH6Ws
         SzsFTU/8snnB5MSVmZNBjehFE6HdYxKop7RNfO+03jGjuNVU+DLGJy5AJRieQjWzyZjI
         kvRQ==
X-Forwarded-Encrypted: i=1; AL+hErGlYQ2tnHD0sYLTvi9NvRq7+FbTG1PAM323280b9jyZDb+PAe+N3OHeQMAffHt4rG9T79yVysfV48p6gvbgVIB2@lists.infradead.org
X-Gm-Message-State: APuU4Z+ulHDeh2zbpCwGyOiD64SEaoYoYonfHDpV3jMTuc9VCdyVHOw2
	KubMU5jJV/rFpev6l2eM3Es0S6dK3IYe6LtitZPT/BbYNTX+J073b4JuRtLTM9F6dZvvqGmc+5K
	M9v0m9eP/hz0sfr0Ezfy5yh9SYw==
X-Received: from ilben14-n1.prod.google.com ([2002:a05:6e02:510e:10b0:516:ba98:55b6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:319b:b0:4f5:eaac:5173 with SMTP id 5614622812f47-57a0b84fa3dmr35022035b6e.57.1796170415520;
 Tue, 01 Dec 2026 16:13:35 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:33 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-1-coltonlewis@google.com>
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161337_317333_1AF4409C 
X-CRM114-Status: GOOD (  10.25  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
valid PTE or child table remains at its tracked granule size, leaving
compute_tlb_inval_range() untouched so this series is independent of
Marc's sub-page TTL fix [1].

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog


