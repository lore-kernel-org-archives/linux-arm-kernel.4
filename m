Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD59606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JgyM6Cc1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D6R6SPuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=; b=JgyM6Cc10wbiM75x+Dbu+ZUgCG
	9d0i69Rma9qrU/svc4KmMSzuJyhgg6TQz2exUDmE6dkyydx7klTvKtK7H0bxfyKPwhB+PL+IM4RDe
	xuAzGzKpau2Qxq2yo0lnGjkBMRE36pEK2n7HTMLdOJv0TUfYEpjT/Q5T/n5SvYrZ3oByP2QoKUZjU
	qX31msR4BcmbD9BP/k1OWlQ5+lEdGPT+aWKdLaSTObDniIQmRdS5kRjClbj+usNkJw+/++LtT5GY3
	/9AbBdKLvN4+g+ryD/9CmTBqYvJ+DtcYli8pFd28Ha90evghMF871j8XkAf2dF46B2HtQWbNKhWCy
	gr9LT74A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Nl-00000001ovm-3ldC;
	Fri, 11 Dec 2026 19:34:17 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Ni-00000001ouy-2a7b
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:34:16 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c55c62103d8so105499066b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017652; x=1797622452; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=D6R6SPuDLb6FA+FDmTyWdecSnHsqKJ8bqK7x9OG7hNbeTvzu1L7TdN3JoGGPUC4emF
         whaMe7Ey7q1kFDSTfhUAcVihMZ2102kcqu3n1Z1H6c4rKY+7myLIl10RZOm2gX+z8X95
         nvta+0Xjza0iks5jnuuAOpODA7/iVwIRM9e0cI2CXg1LiUGd4aU/igYsJhtGPF1ztZj8
         vMRpO2ZNUsGf4HbTD/OkcklY4zYlWyTS6VguML8ign7uVfRUvq5kw0a8Fqip13MwJYug
         uTJd9I7eNJlxCLaWw2ldsZ2G8Y8zrTlQmxl8N2TEmDAq51fLFQqf180DAMugl3sqXcZg
         2I8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017652; x=1797622452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbBH24Mi3oBOQde3ueanuouRpDDIfFAJUw3XQQUPbA0=;
        b=iSIqkJUxXKDkBiBKhCJKTJUuuEPPBnP/YHLqhmryxAjt1AIu7dTSrvaMxRPQaZeYCs
         tlIiIMpV+sRibeHp01htsgCHHFM24szJrvcGgAZ3EtGY1HwUlmcgndTmB45DkKUtpfL6
         zBSVSkm3t63OPbEg6hqyFrPYkiM+wxTx8l96/HrfTbBuzI3FpfhzWfua8LHGNnejnc3Z
         cOLaHhszjLws5wkT2zNcOvRaWm7T28zRrloQooAoZ1kXpk2EzvFchoOVsEVnAkcDNAkr
         69lr9kxc4pPkmICu8C3i8kNR4ULG+6pjaHAktJZ99MW483uz9h2aatp7pmSF39B/7maV
         J4Cw==
X-Forwarded-Encrypted: i=1; AL+hErEM1FZNN1833JGncrkF8qpKG4s8zEt7vhmrrdo8PFuy13NwS3JmGk0wk8N4x1La1FycBT4ioy0L5+V/P9MBm9fi@lists.infradead.org
X-Gm-Message-State: AB4q+uGZ6rWunctQKmbQgHg7peZtAO3tCNkBYPBaQJdHdbGR1SfI7Rv2
	x88Dm96cBbHGUMw99avgkVW/dSxuAwWKs4dwZJLgwL7OKHuS2UfbnqqbWuP3O4SCGqnX27mI222
	g8A==
X-Received: from edgi7-n2.prod.google.com ([2002:a05:6402:a587:20b0:6bc:d7bd:b545])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2420:b0:6b8:a2d3:afe
 with SMTP id 4fb4d7f45d1cf-6c16db2d43amr2297805a12.40.1797017651935; Fri, 11
 Dec 2026 11:34:11 -0800 (PST)
Date: Fri, 11 Dec 2026 20:33:53 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACBQHGsC/32MSwqDMBQAryJZN5AXNdpcpbjI52mziKZJKgXx7
 g1a6KLQ5QzMbCRhdJiIrDYScXXJLXMBuFTE3NU8IXW2MOGMCwB+pT4jDap4a+i0KiqM7bTpR+w
 BSKlCxNG9juNtODni41nG+ZTfr6x+ryo4OvK+VS00Iygr1+P6t1lCdp5qIUTdaaYb3n0qrRJSs 3jvsqwYcGy0YYB1TYZ9fwMHsbNf+wAAAA==
X-Change-Id: 20261129-mte-page-dc-gva-6cd7bc8fe811
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-page-dc-gva-v1-1-bd3ae7e5274d@google.com>
Subject: [PATCH] arm64: Use DC GVA in mte_tag_pages()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_113414_683217_40E22F4F 
X-CRM114-Status: GOOD (  14.83  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On LITTLE CPUs, such as the Cortex-A510/A520, STGM doesn't seem to be as
capable of taking advantage of the DSU as DC GVA. Other cores found in
the Google Tensors G3 through G6, seem to treat STGM and DC GVA in very
similar ways so the throughput is roughly similar.

With a micro-benchmark of single-page tag clearing on Cortex-A5xx, I
measure a speedup (function return time, no DSB) in mte_tag_page() of
~2.5-2.8x when caches are warm and, when cold, 1.35x on A510 (G3), ~7.1x
on A520 (G4) and ~35x on A520 (G5). The massive gains come from the fact
that the G5:A520 makes STGM miss on L1 access while DC GVA skips to L2.

However, for related reasons, DC GVA on those cores is much more
impacted by barriers than STGM. As (m)THP relies heavily on smp_wmb(),
this change alone could have a negative impact on (m)THP faults. But
since other changes are simultaneously removing those barriers, moving
to DC GVA becomes a clear long-term win. And as the potential regression
would only be temporary and only localised to those LITTLE cores, it
should not be a big concern if we don't land them exactly at the same
time.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Based on my MTE page-tagging API generalization [1] and optimization
series [2].

[1]: https://lore.kernel.org/r/20261201-mte-page-api-v1-0-5e38d19462ea@goog=
le.com
[2]: https://lore.kernel.org/r/20261201-mte-page-optim-v1-0-322b9e4096c7@go=
ogle.com
---
 arch/arm64/include/asm/mte-tagging.h |  9 +++++++--
 arch/arm64/lib/mte.S                 | 11 +++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index eb93e4c44db6..ab4966c5c130 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -14,12 +14,17 @@
 #ifdef CONFIG_ARM64_MTE
=20
 void __mte_tag_pages(void *p, unsigned long n, u64 t);
+void __mte_tag_pages_dc(void *p, unsigned long n);
 static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
 					  u8 tag)
 {
-	u64 tags =3D 0x1111111111111111ULL * tag;
+	if (alternative_has_cap_likely(ARM64_HAS_DC_ZVA)) {
+		__mte_tag_pages_dc(mte_tagged(addr, tag), npages);
+	} else {
+		u64 tags =3D 0x1111111111111111ULL * tag;
=20
-	__mte_tag_pages(addr, npages, tags);
+		__mte_tag_pages(addr, npages, tags);
+	}
 }
=20
 void __mte_tag_clear_pages(void *p, unsigned long n, u64 t);
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 962a8f4eb63c..87cb0a584d32 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -82,6 +82,17 @@ SYM_FUNC_START(__mte_tag_clear_pages)
 	blk_ops	stzgm, x2, x0, x1, x5, x6
 SYM_FUNC_END(__mte_tag_clear_pages)
=20
+/*
+ * Tag a page-aligned region (requires DCZID_EL0.DZP=3D0).
+ *	x0 - region start (pre-tagged)
+ *	x1 - number of pages
+ */
+	.p2align L1_CACHE_SHIFT
+SYM_FUNC_START(__mte_tag_pages_dc)
+	dczid_bs x5, x6
+	blk_ops	dc, gva, x0, x1, x5, x6
+SYM_FUNC_END(__mte_tag_pages_dc)
+
 /*
  * Tag a page-aligned region and clear its data (requires DCZID_EL0.DZP=3D=
0).
  *	x0 - region start (pre-tagged)

---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-dc-gva-6cd7bc8fe811
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-change-id: 20261129-mte-page-optim-b66637b0b427:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-patch-id: 429ddcdee40c7bbd954664faf66c72fb6a7071bb
prerequisite-patch-id: d0607f6db21f1a290461d2440f515f7c28df9a9e
prerequisite-patch-id: 58470186d0c9609700a5ff0ef8ef397be802551b
prerequisite-patch-id: 9d25231eff140870244e266e5bf1e88e05f297d5
prerequisite-patch-id: 3f8f449fe1a08fba695871ac6e501a24e3dc3a32

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


