Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69354606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yoh4Pryw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IUeTLgDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=; b=Yoh4PrywVRci6U+bWPj0VcqfB6
	CY9OCzDNuacXozIS+RqDXQQlSd4p1Z1A+AkJIFnxRfoXnK5L4QrE5PTCeUsTq2wrOlPgpILmkOLG/
	TopXNguAuaRsO7y9wOcOp0Xn93ME3/017deJfQfDehjzTlJfkTd7ePs+8sooKvAWrAnfAeN++lLAU
	HffZ0JmYEOt9BHoumiG3i5pNe14R3C3tYGf2JycsNG92SDvaqvTw0lAEWnbVrBgpYHRMJk9i5etKQ
	liFAZZdE2Ezd8y8NSZw/IFJGY/g3V2U0wsG/wEpKyiW9QRUHBk/M0tYGUz1PJqRpqNE0Kb5oaE9c9
	TnCCjzEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMT-00000008T11-2gXS;
	Tue, 01 Dec 2026 15:01:41 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPMQ-00000008SzM-2K1U
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:01:40 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c41dae9db9dso292028566b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137295; x=1796742095; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=;
        b=IUeTLgDW0lnvOVwfgFh8Sy9ciA6XVpc1Bn/O1daFNgu/sy7RGfu9oD21fEqzn80fxt
         FZ4WV9EW4yknm09uEtvE/no9ztbdYj+nlti1B1PyBWZ13vzBWNIP7FUDVgo4JLRzfzSc
         radrw3OyBHSAE48C+tkXPoTM1g+8uWOWhslQboEFwRtezvbknHFCLL+SgHe3cl24qSLk
         vp5W+dOrLJaghx2Y/pGojAsjBkEYsH6tibWT6KURIr3gk67rJQ8X0n/hPxHwg51GFG3y
         mh9LWkQQQc1TTOzbsbO4lBtD9047DDAq/DYItEsVtacUeNwctqmAQ/c/rCfvmEWqw3w+
         4wug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137295; x=1796742095;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=;
        b=a6KFlB6lenAes54zL3VhpAtzx3e+PX9/P3L2bsoM0Au2xz8uMTUBYzdxbqTF810igZ
         lVp3Enb643Opc5hUMW5t8mpcVILWlvZADbi3m3/rfxuf2I1ERnKhe1oKVFnNCZPFn5Yv
         +R3/UPMfLwoPqtHCGFU5r/9HCj4zpnGzXPdeS9hUrYFdOW15zQhoZOnJ138xaJyVlQJd
         s1YZatn0nWOMf1u4UpXX/kWOosjcBWLnIGw5k2Ht6kqFb9n6yc+yghz9XdVPfIgPtyfo
         bf2kbOCcNJhho0HfkUiBCIzHimPgmo8/cdHRhQHZhp+dw7kPu6Gm+sKbT5NQkqhNquqD
         mXCA==
X-Forwarded-Encrypted: i=1; AL+hErHbI7kK0esKarAWUyV/kZYz0ZoYse+f+t1OKrkfmcyx+hmFB9PCsz1eXRlYw3u/djfbkvb6M9XtobOaAt5TtG2l@lists.infradead.org
X-Gm-Message-State: APuU4Z/2VRjaUKmKkIYaSDEN7hcXJjWvWgym9iLxtSUBFg5EQGCm+xvT
	a+crmzgd2WYyoV8z0B5xC2aFSuff7bXmRSO1RVw3gWy5JA3IoJti3aizZdurbU8A9VhSWlfwud4
	Cjg==
X-Received: from edc24.prod.google.com ([2002:a05:6402:4618:b0:6ba:7bd5:1cba])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:13d6:b0:6ba:857e:ae65
 with SMTP id 4fb4d7f45d1cf-6ba857eb48dmr23473756a12.24.1796137278913; Tue, 01
 Dec 2026 07:01:18 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:53 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-2-322b9e4096c7@google.com>
Subject: [PATCH 2/5] arm64: Use STZGM in __mte_tag_clear_page()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070139_166308_3894C560 
X-CRM114-Status: GOOD (  12.23  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prefer STZGM over STZ2G when DC GZVA isn't available (DCZID_EL0.DZP=3D1).

This speeds up mte_clear_page() by ~1.7-2.0x on Cortex-A7xx and C1-Pro
and ~1.85-1.95x on Cortex-X3/X4 with warm caches. With cold caches,
STZGM stalls seem to be slightly worse (~0.90-0.96x) on these.

The big gains are with the C1-Ultra: ~8.15x (!!) with warm caches and
~4-5x (!) when cold, probably because it now enters streaming mode.

Unfortunately, there is a non-negligible regression on Cortex-A5xx of
~0.68-0.75x (warm) and ~0.85-1.03x (cold) but this seems to be worth the
gains on the larger cores.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 4 ++--
 arch/arm64/lib/mte.S                 | 6 ++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f491682ba418..9c8b39d2dd97 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -24,13 +24,13 @@ static __always_inline void mte_tag_pages(void *addr, u=
nsigned long npages,
 	} while (--npages);
 }
=20
-void __mte_tag_clear_page(void *p);
+void __mte_tag_clear_page(void *p, u64 t);
 static __always_inline void mte_tag_clear_pages(void *addr,
 						unsigned long npages, u8 tag)
 {
 	addr =3D mte_tagged(addr, tag);
 	do {
-		__mte_tag_clear_page(addr);
+		__mte_tag_clear_page(addr, tag);
 		addr +=3D PAGE_SIZE;
 	} while (--npages);
 }
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 1b1b76472f62..0b753db99114 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -67,15 +67,13 @@ SYM_FUNC_END(__mte_tag_page)
 /*
  * Tag a page and clear its data.
  *	x0 - page address (pre-tagged)
+ *	x1 - tag
  */
 SYM_FUNC_START(__mte_tag_clear_page)
 	dczid_bs x5, x6, x7, 1f
 	blk_ops	dc, gzva, x0, x5
 1:
-	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	1b
-	ret
+	blk_ops	stzgm, x1, x0, x5
 SYM_FUNC_END(__mte_tag_clear_page)
=20
 /*

--=20
2.56.1.839.g22a8290db9-goog


