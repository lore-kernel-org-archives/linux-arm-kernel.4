Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C174606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hV/ItlzY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDrFB4uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=; b=hV/ItlzYZQrsP5
	HsKPhcudflXr61a5YhpyB8qLFXXlijplks//nKOpVajgCFKpGODBcIEfCumwi2SGwR4ReyObBqG1d
	UT+slTUE+8mQSm92Co5Xkv8fv+MTOR+Bv5E9mEBrGOUqgECwx6Zxznfj7oZxHkJyfmY03FBU+zyoE
	h05kN1sk7WhhXWiGcXtcUWQjLdhb/XxG2ETP2uLkSQF6Z7e0GhRHaAJtQu+mmpn4hrDDp7fyzHQIM
	OEE0flBHME+Jgf1Ca8gKI4vSojVsKWmIG8deVzkLbpHa4QXqOA7ixZb9miLtwshGCwU3uMI8/gPoJ
	2WpU43raEZv/+SrhRddw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4V-00000006Et7-22bm;
	Tue, 01 Dec 2026 01:54:19 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3w-00000006DzZ-20SL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:56 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6429535e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090022; x=1796694822; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=uDrFB4uqgVS1JJkgLC46GeYvfnNRSgcuX+g+PYIdNbCIIs69H3MeGaH8BiLDNtUm5f
         VyoWHbXYHU22EiYWra/pwxuzMQw+qR1ftr2CmlqcN5QtGQWnasPMQXcJp54JfkpGw32m
         rsuDPSEXuGpZSX91nX6iJFoQy4Aq/1YwO1UHpN++DpYGAnJisIpWm712HfFsVxtNoh0L
         xibE7zQqL1E3Fp1uveAO+jkMdyVnfVvC52h205KCnYFvMt74Yjgun8oS4Zn6pP1TMQ2A
         HWAoYHtRck7INQf0YxrFxSs78zIp68O2ssRULGqlEvOf/GqssZp3EpkBkE3TorbfJTYy
         cNBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090022; x=1796694822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=Pl2Hvubw7Om8yLinax285PtcwT7NdEL8Ot2vjtt2w/1sHdH4zMEI1RYydy5l5VvqvP
         B4gQXApaROkts3/0XoWjODUC1J/p+9q47z47yuZgS0cg2jtMuqWobZ2D6FfySOuXrwsy
         cjqMHnWJq1lQq6AYr4V4xPuK90/uzTqDkiWMV6c1BnTKe5EddF5xYTwGtg7CuEeJmgRE
         Uf5S3BnX5kMPuMwKIOl6LLneGRU1zyAfc49lcG8dV3Eg8VGMBtxAd9SS6RpC2WqoQBY5
         Swgzy+fz4N4BRb6GdcHbd5EC5t6VBchKSfH43ISCMSTElS4jawJC4njHiCKU8WQrV3vK
         ZJUw==
X-Gm-Message-State: APuU4Z9wmSqzH8ojpzc2oZJMtpC3sfZGNhdJTni9Hsvyfs78jWfbhAl2
	jbvfZRlk9/LULhjqXABFB40GBHks2iif0jh6rg2UuF/ONnAxW3jF7d1QYtxG5s/rNMj6eB7h
X-Gm-Gg: AZFdTZfclLubz1ksFz8+888M59NVR4JA5EEh5iz4md6vAcKQyal+uCTRRZstcfIpDPY
	9u/6/+639Dsj+EKYcGJP0hakQH7wXo8xheY3Sm26p6ptG3qViEL7hBhwZnKi3KPoOH/2G7uQ/MO
	F2i2FxC7ENXaDKPXiwL9c875qyPjIJaT2PMi/oGY2RqnvtB6ptdGRGSw3rScETU+s3Kg5705eYp
	TPC9f6qOq2af7JuW5T8c+LZnN/kRhbDtazd2FIbIqugFl4zeeXUyLhzG8DhecqJ9bC6MtlY4nNF
	2PwEAg2iM9I2dnjP8rMzBCRYV2E/w9F/+hP+vOqa9Vsv009ijU3UohlShRsbW2ku5OQLPhSVlfE
	En5jo2ELol2v9RPOjhsYO0lcXeOcXozC5MRmjc6dENXz5AWRr5Hv3K+2gLefps8x31cXwP1aTnt
	RM+V66PFz1GUMWWwsPV7zu3Rdw30vb0SNOS/5VMuM8/S+DVGnjivfqocJShkBG+xl378Z1kNzgP
	2hOzRszt/eEEP9K+8e7WqiOuaim0A/9M+UbZWR5lz2+h67gkiUJrppD4YsQuVWOtom/YQWm2H/v
	avdvL5VTKEDFBXeZQj2zr0KuGLhR5kAU81jrcg==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr673119605e9.12.1796090022530;
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub access pattern at boot
Date: Tue,  1 Dec 2026 01:52:06 +0000
Message-ID: <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175344_565129_59FB3608 
X-CRM114-Status: GOOD (  14.16  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

damon_lru_sort_stub_pattern sets min_sz_region to PAGE_SIZE in a static
initialiser. PAGE_SIZE is not a constant expression with arm64
boot-time page size selection.

Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
plain initialiser for a fixed page size and otherwise fills it in once
the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit fed214a06106c320f2e46950b5b6672966952196)
---
 mm/damon/lru_sort.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
index 64e086985eb5..37215e9b956c 100644
--- a/mm/damon/lru_sort.c
+++ b/mm/damon/lru_sort.c
@@ -170,7 +170,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_lru_sort_cold_stat,
 		lru_sort_tried_cold_regions, lru_sorted_cold_regions,
 		cold_quota_exceeds);
 
-static struct damos_access_pattern damon_lru_sort_stub_pattern = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct damos_access_pattern, damon_lru_sort_stub_pattern, {
 	/* Find regions having PAGE_SIZE or larger size */
 	.min_sz_region = PAGE_SIZE,
 	.max_sz_region = ULONG_MAX,
@@ -180,7 +180,7 @@ static struct damos_access_pattern damon_lru_sort_stub_pattern = {
 	/* no matter its age */
 	.min_age_region = 0,
 	.max_age_region = UINT_MAX,
-};
+});
 
 static struct damon_ctx *ctx;
 static struct damon_target *target;

