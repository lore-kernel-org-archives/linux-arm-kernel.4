Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44B0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=03siqOY3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QDdzSVnl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwFBW7IA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=; b=03siqOY33KQmTM
	3kcBCpDmf7Zd8vs3Xz+utV0XYZ9DybZMwDWccN12EKa1dLpWdvZWNyKsujp4oKwezA26j0wMkJsfr
	U9f/Inr4actIT6fMEdNP3G0dDZfN1mMPbFxoBgZ1v/Hy6J/LjUMAidSNodwlyJCI7bXjNHK5JKNEr
	k1K5XEK8eyi2ROwWAF4qB6xvWwYHY6B4ABove1WADhwHFMAFxqx2D7U2tCLR56FGY36Piu6BysbNV
	jhYI1KL+glogeil8i7F7sVEgnz1U1PRM/8vBnu4G/gEm8aLxrlpgy2V+Z/wNfD6wuRmcIZca2Dgvz
	CuZHV1Onmx3OwGEHiV9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5b-00000006GFT-3tfK;
	Tue, 01 Dec 2026 01:55:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4B-00000006E8c-1TF6
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 01:53:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=; b=QDdzSVnlHFkagvl5ik6VV6j/+n
	oq3JcvOuVjE6J1/BeZgRSqw9oKmIJqnseu5P4NegjuLvQK/A4UAzHLyhBYr7JcJYnTWD/Hk8Vxcus
	/phSaoyBWNBnNdD4mFYelQPL/qfb/gs7s+F2prVsSr9GHWCgjjVGm7GqydTwwYo62PeJptlT7WYa7
	VdFWppqpHEgc4jkoDwneqU73kQW+egdvRwG7IZ0TxNhs5IwQM7gaLISp4WupfnGM0HjyYvDbuuLDq
	U/JuURclGjcT0kxBOT59qyeROWBOpmyD/wE3LbRvx8N/h4qD7scJnhQ7vOHw/V94NnGoLqI6aUAI5
	z3mlI6FQ==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD47-0000000AWqX-25Wj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:57 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-49d05d51553so76978535e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090033; x=1796694833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=;
        b=rwFBW7IAOwHH3c4hBssuZj0XHLwe+qefLh5x2S4utVTe8jxrZAW7hVyZjQaLicgQHa
         +nOdRCh0FqlL5PXQHDm9CHUF035VZUqxRl3hBYeMBu9WZiGRJTYAdy/8U/Bf7wlrOkpc
         hu104z1Np5tk7xKvijqMWkFRyelY5I+whuYEiChBNGzpkjXzrtA1/TkXB7Xc/jHtwCJk
         nMhkOzOC+QfsJuzx4/RdlXwOXItM1GX85OSdBxSwqWHvCM1Ln99Zd3Skc1CKSNph7ucU
         l+xWaYtpTvmkhNGrFoE9jekoJ3mAMKiQL8BEoGtY129N9q/iHLpNMPu8TQvYAIO9uFmO
         oWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090033; x=1796694833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qHC834fL4PwkvRMmGlM9nuJiFAPatOvqkIRbRD+E5GY=;
        b=eN6Pe6BetIDqD/zyvwCKtvtZvOhBPt2ejM+4EBesxVQWideJPA16jNgxquO+SOukkU
         E+qFFjOZe7tgo1QXarSHaQnuAVCISzKNuIBAU723Z7pevae0r5WWtFyqIrsZAjtW4PA4
         lhSidg1uXaLavh3ATUMSTEKPTOP4WaaFsNf9xgcKJH02mfAtMywtVVszX3X1MjFqNSXl
         UGHNgrycXXlA5rh7wL3ckKevtJ6fs07tNz5iK8FrDjTG+vcU988TjvOt5ul2XVoEwkxJ
         eToDCOMORQqnZhETKateK7GefcY3dRGvSEUu7RMMAbgBX1jn6viXPZYACkvLLchqtFrm
         sDGA==
X-Gm-Message-State: APuU4Z+xghrMkU4ytG9B8A3k1sns+/20ZtPNhX5BGMrauMd06KQOBZ3s
	B1gQ5pdN5FiDUWA6JCTCv+BMomg5jCIUctwPPU1e4amS2Bynbly4G7EeaVD4X0eKyGI6HSAK
X-Gm-Gg: AZFdTZd4O5KVxsLm2KlzG/ls4+nLcRucfC1wt9ICwkYwJahL53Xfrn+dJemi33ct9sQ
	oBebJNnyZbQEqzwlYyLYy9Tz3KhVvDzKfe3AP+zvDp2krNNzE2fsgrAqHSGRSNnew6WiATRRKh1
	gqbpLVggbLUWqCyxnDo1J3U48HBx1VHCnd5atLOAjaV79JIdjfBRloARaV/Ilzd+Ylabn70GuhZ
	miqpKsjutwuG3Iq6qYAVHw7xC7ZYxu2M5aoS82JDfTO5UISmA2kW1OFbfnonwTt/5u27fEYpWV3
	cFxKf0ws4ntK+uPr4EZcNxWeU0qZl4NpaEp8tiV7HQ5khQexXx6DYILxDr08Siu8n6I8rVhY5UA
	Px4s+CrDXzd1bpC3+JuwYSMe1TM0i4O+bL5gqrnQIc0dhyIEmiPAYDeqzgkxVlPFaO+cMatGoxq
	Q31M07vBTNwLr+Bw008YZWsYRCIHdcXLCXymL/vvXxW4aJuLVvtRHp+hFrECJMmuoDdBIBTnmcQ
	aGo+4Yr5wWI6z38ywZPkS7mYTVNHf3SW5ThcoJPG67gYvKihaDCutoD997es/2pFC93rLKOj16R
	CcHqAKun8r70Fmo02lkBxaHZt05Q0PLzQor8lA==
X-Received: by 2002:a05:600c:5303:b0:4a2:fe11:9a8a with SMTP id 5b1f17b1804b1-4bb88786cfamr688768295e9.0.1796090033560;
        Mon, 30 Nov 2026 17:53:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:53 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 41/43] exit: Use THREAD_SIZE_MAX for lowest_to_date
Date: Tue,  1 Dec 2026 01:52:13 +0000
Message-ID: <20261201015240.1017259-42-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015355_906008_668609DD 
X-CRM114-Status: GOOD (  14.99  )
X-Spam-Score: 0.1 (/)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection THREAD_SIZE may depend on the
page size and is not a compile-time constant, so it cannot initialise
the static lowest_to_date in check_stack_usage().

Use THREAD_SIZE_MAX, which is an upper bound on the stack size and so a
valid initial value for the lowest free stack seen so far.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e4b475ad2b5c70b4fa666356ca309ed3ec0528ed)
---
 kernel/exit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index a8453363d1fd..4a7d792f69ed 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -847,7 +847,7 @@ static inline void kstack_histogram(unsigned long used_stack)
 static void check_stack_usage(void)
 {
 	static DEFINE_SPINLOCK(low_water_lock);
-	static int lowest_to_date = THREAD_SIZE;
+	static int lowest_to_date = THREAD_SIZE_MAX;
 	unsigned long free;
 
 	free = stack_not_used(current);

