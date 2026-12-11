Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADD6606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AboSAhqn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcMfzafX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=; b=AboSAhqnynFngVJGv6zqoukMGI
	RJnjNvrZKpArFEEqjSxUtP28/10jQCSpyF9ddZ9IvN93ACTWbD6hCdJFK7ekyEkSn8edAEm2EZ6Lz
	EPXeFWYiyEheq14c8AK+8TmFSXjQiiNKpvgkNgKc76mV2H0tKrVnpvqkFzYvLvsqxCAmLiatnvfoH
	siuIuo5DqLpb912OwL1xsuH65OB8Nor7bIrCuqktndU0irfqq3p665Tl/xNxY8F9RsV1F5VNttwch
	jektZM7zmbkmx2gReI3HJB2Ih7vrfA7HZlZ2qe7pOMoxFWq+gKac7osdCuShEy2xblqEQOidnDB+n
	YMSxL7LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOv-0000000Gv8p-1b5M;
	Fri, 11 Dec 2026 00:22:17 +0000
Received: from mail-ot1-x346.google.com ([2607:f8b0:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboOt-0000000Gv7o-0O4L
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:22:16 +0000
Received: by mail-ot1-x346.google.com with SMTP id 46e09a7af769-86452e0ce56so590622a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796948533; x=1797553333; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=mcMfzafXwTypjsTWDHcYpjQaMUK28Z28cNjS49UuIqPiWEIzoCicezZYUrE5WybFX1
         gjnnRtJmyKwGxE2dbA2YpYu9iVBm7U+TKYZmygnq8PRw49HlWFk30DKWcW8C9vqzBirs
         3dHlkFUxXkBAWxXwXIFh2znEDO6HivLRw1MBOj2Yv4HTIKNPPTkmuE1N+XYm35whpHHP
         B+ayV0NI1EM7Hx+OBAw7JUJ7DsVnrEmFcb7KHwNca0u6rnuntZXTQlClzGdvazTsQp3B
         HbRSnRZ39u/vvkFKb4r4U92nABb39XsbrZdaaItJtYdEXK58qJTv4m4eslvZ1ukWYuDi
         0dfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948533; x=1797553333;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=14aK0KYVbjtkKdEPKuEZ4jMm5dA5w7faorMFHNHJo9a5+ZKoPhCvculAMnRW2bEetf
         M1nWYCmeR3CCf6urBlX0JXs3hjr9+3f77MJxFQe/4GcS0vWbje1jbMy8VnpxSD8d1vyK
         0fg3JF+VPHlriOLaGV2Acdf9HQgWN+T2Vpmz4k7MOZC+NWpK8YmzhnjCVpKsn5gAdzrI
         JAIDTqycmfg7H/gwO/PJBjve4HO9fUEU2xEpm3GQmYNUY+CL4QNjrEbenh9eBfnCunwB
         PTT0gly1ODTiJmh8fXeHSg6h4wWD/1PBUnaYSw0lBDXIUoUutjxIesInK0xK682+YqIm
         48KQ==
X-Forwarded-Encrypted: i=1; AL+hErERqplZQgfuV34gpB5UEuTjnHPUW5lOYF9Qe5/yZujAuPi+bg3cRL4RHC9s1dt+ncbXRVgRoHqjzdsMZQVsM7k6@lists.infradead.org
X-Gm-Message-State: APuU4Z+hcmIsTH3O/ArvYXyjrJHbPxLDR2hJXRyItq2+1D8CzgQDISV2
	d0sXJCxIwhcqAPDwyiBg6ZdqMu+m+3vCYb3Pb0Z0lC6LjntqUIAomz4HDf0DSCwvzZPq5mokv0b
	YGkFvrr1TOwvSpbhr17+vRQ==
X-Received: from oocq9.prod.google.com ([2002:a05:6820:80c9:b0:71b:1b35:a5a8])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:824:b0:71a:fbc6:6a9b with SMTP id 006d021491bc7-71c4cf81339mr631050eaf.64.1796948532976;
 Thu, 10 Dec 2026 16:22:12 -0800 (PST)
Date: Thu, 10 Dec 2026 16:21:50 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211002150.826553-1-nilayvaish@google.com>
Subject: [PATCH] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_162215_134966_28AE6C3F 
X-CRM114-Status: GOOD (  13.56  )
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

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
every page of a tagged hugetlb folio fall through to page_mte_tagged(),
which tests the per-page flag. That is false for every tail page, so
only the tags of the head page are saved and the tags of the rest of the
folio are lost across hibernation. page_mte_tagged() also warns when it
is called on a hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by hibernating to disk and resuming with
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and 511 of the 512 pages come back without their tags; after it all 512
keep their tags and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/hibernate.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
index 8c39863d2d63..763ea1497ec1 100644
--- a/arch/arm64/kernel/hibernate.c
+++ b/arch/arm64/kernel/hibernate.c
@@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
 				continue;
 			folio = page_folio(page);
 
-			if (folio_test_hugetlb(folio) &&
-			    !folio_test_hugetlb_mte_tagged(folio))
-				continue;
-
-			if (!page_mte_tagged(page))
+			if (folio_test_hugetlb(folio)) {
+				if (!folio_test_hugetlb_mte_tagged(folio))
+					continue;
+			} else if (!page_mte_tagged(page)) {
 				continue;
+			}
 
 			ret = save_tags(page, pfn);
 			if (ret) {

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


