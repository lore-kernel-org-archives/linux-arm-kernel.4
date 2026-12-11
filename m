Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2218E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Crdzfuz4;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JROPObwF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=; b=Crdzfuz4HizUhzqy2gti4m5xGk
	bHJRH8qgIrdfgCFZN/TyySr9Tt4NR6+6sF7rJJnv/B9zERWdZttSUOXkR7jeXDV/2Ejm0ujV22qEW
	NSBiy9dWclPUXPkE/EojldvugyE32YRASaPJviq+DSWe9bvk1itYI0zcvNKRFYYelrkonQ67LajvX
	0m6g1PcXbfaBH1SJjMNEZ8FdFjdKALmaKKxV3Sd6nUyoxuCi7gi7+4DDFp7yN3e+UcVvO+/jPcIje
	j2fJ7AgCm/8W4TCWCF58SScUzDbl7/svE56FQWtAb2fMayPCGOFdLOZWGSBqZf2YRyhBdh9jRLjrS
	iTBiSetA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7AC-00000001uzm-0FuA;
	Fri, 11 Dec 2026 20:24:20 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7A7-00000001uxs-0C02
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:24:16 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c554260764aso115743466b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 12:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020652; x=1797625452; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=JROPObwFRhd/y0xyQR+tAxdJlWROM0InPXQ1/SHa4RE3iF9YV29hwlwCqxKQ5XiG1W
         H6kVPvzeoK4i/M6FzMWhD3ULv9gfGjLnwifuI4Jl33BnIQi7dJmBhzsS+ITN49MiaLdC
         EJ/h+BfuMhL+gmmoZMv1OsQe9pCZRI5UgWktUljzMm4ksF5x/QW16HqdVJyztH38mkUh
         eAuNepf+Mjlubz7iQ2QqYa+Tgz0W58SsnkW6B6J5hFhOjnGVZoNfbYfd9dGRB4BvDHD6
         7WO4fdQWJM4lnkWbS8F6BSlZ9mYD789VqVkz8NCGY/x6noxN78DirOug/7hlaeO7j3ic
         jcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020652; x=1797625452;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nopRXL1cZnG/r9sIWSnajXn1Ak78Ur07u8k3CaK0bCI=;
        b=qw1JMFTioDMcZc1KudyK226V3HIZtKDNuIQ66AFoVpifWesru/PgsSk0hrYlr0G4Rq
         0UXZtrLxPPR1Nf9inIZfnia1bI5mwyyeJWjjX1ywGE49mQ8Zt4ZelqQWzwDu9cJv9p+K
         9UBXddwnHwIJZMgy/nru7mUvDrks46vaV6Is6DRKp2Azfbomn+bj7IFrwTkCa+krpY4P
         SeqI0vMV5WeDI81/BfU7MYTNZO2zoJyOll0pOMfDpOQ+I2eO4kwxVkOzKzfz/MlmMwFr
         VYDU5YjNpIdNupir9O43P5QTmuKZrG3vBzp4d3T4eidZpPvexSOebDcWrT636O+dMDXw
         +0qg==
X-Forwarded-Encrypted: i=1; AL+hErGHHj0UoTJd4bqbgHSxTn/HddYsl7n/9nkwwH4s/n9C6WUrB3cJmNBBTsoPSLyX+y4hsQj4c/NVjfnhJxP8OQJA@lists.infradead.org
X-Gm-Message-State: APuU4Z8OgW8A07QdRjoygNnFQkwApWE2xMEwLHQQMj4qOwscsxWVRU+u
	SmzZgbetO5OztB52CNPgZ2blxKBsYMo6r4QmCyeYdwmNquVO5hU0SvPV1y0e8auTqv7jKUcADTH
	e/Q==
X-Received: from ejrn22.prod.google.com ([2002:a17:906:6896:b0:c55:6451:a0bd])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9f8b:b0:c52:5dca:6417
 with SMTP id a640c23a62f3a-c55d113e270mr274228866b.23.1797020651901; Fri, 11
 Dec 2026 12:24:11 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:47 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-2-96b812f08912@google.com>
Subject: [PATCH 2/2] arm64: Batch tagging in tag_clear_highpages()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_122415_091380_BFF47EEC 
X-CRM114-Status: GOOD (  10.41  )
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

tag_clear_highpages() currently iterates page-by-page, locking each
page, tagging, and immediately marking it tagged with an smp_wmb().
These per-page barriers and repeated sweep interruptions affect
performance noticeably.

Since tag_clear_highpages() operates on newly allocated pages that are
not yet shared, batch the operations by locking all pages first,
tagging them in one single pass (better use of write-streaming mode),
and marking them all tagged with one single barrier.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index 73320c11de64..ae17b9e52d46 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1069,13 +1069,15 @@ bool tag_clear_highpages(struct page *page, int num=
pages, bool clear_pages)
 		return clear_pages;
=20
 	/* Newly allocated pages, shouldn't have been tagged yet */
-	for (int i =3D 0; i < numpages; i++, page++) {
-		WARN_ON_ONCE(!try_page_mte_tagging(page));
-		if (clear_pages)
-			mte_clear_highpage(page);
-		else
-			mte_tag_highpage(page, 0);
-		set_page_mte_tagged(page);
-	}
+	for (int i =3D 0; i < numpages; i++)
+		WARN_ON_ONCE(!try_page_mte_tagging(page + i));
+
+	if (clear_pages)
+		mte_clear_highpages(page, numpages);
+	else
+		mte_tag_highpages(page, numpages, 0);
+
+	mte_finalize_pages(page, numpages);
+
 	return false;
 }

--=20
2.56.1.987.g2ec0ab4260-goog


