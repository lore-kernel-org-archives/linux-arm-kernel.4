Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6222B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JnjSyRxY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2KPEcCi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=; b=JnjSyRxYnBWnwH
	1Hn/EQ73GWOM5UhVkFxvu1eZCZa/3XbX4x8Sic64speQFAuDUCGKNnkXoCkBkxIz/xjY4Uk+jqIz1
	1deCBOErVuMYHovkbXTF8mKCXbmJtMeStbNU8KiupaNw2pqzzeKpk2/AQSL1r8KCqY+HIwza4JBVV
	G26AuerZGoFissWzMN9w863cvrUhlcPMEGUu2ALoDPbGhFDnbxsBPIDpcsQeygKLYaYDe8768erQ9
	4q5g+/NW56ZDx9yolxIyho29aPf9jEp1MJu08Djnm10soPP/pNlYnFnhhTrAnfyBNqdO5z/xwwpDv
	fc0RP/5RPmlzohoqWYFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD49-00000006E7L-2TDv;
	Tue, 01 Dec 2026 01:53:57 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3L-00000006DS9-2X1v
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:09 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb606491faso58194965e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089985; x=1796694785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=N2KPEcCiVov1+L6fT8F2YWAg7FLiVv7ni5GoYu1VHVf38QUb3pKgcN3rV5cckjTGlE
         AMwM62niagq2dM80YRZT1UducJVo3nxP3RierNi3gS21bhHh/SUcaf1KbpMgGpHW+XNJ
         hc/kBn4xjxxpDGd78UY4qRePmUwbbBZ6t9imERmBO3WBgiVY3YuStWvMY/BB/MqKp0E+
         rgibCVhI+CQdSfOQFq35VIWoISkAOU6tOUIHX8uFmOUKSw3BVqDezed9M/NR899XPzSo
         Fz1Dhty1IOSYPHra26H/n0MSSwwL2YAMQgyGvdSEsKIGw/Q6Qxura9H32xkCAfLaGt9A
         8WxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089985; x=1796694785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=K6cQD7a8EiG5tWzIVugcuJJF/+a317IlLvIvODCjmWKViNT04zs2XHQBQ3yju+yW8G
         tdUvlb8obJkdCH0Uf5remE3x0TPPHGY11N2bUPwGY8ym7hEELiEv3kwEjjWZ3ifsscSb
         zukH3Qe2SSKpnkYx3KRMr5dewbwLqxthO1ta2hNKPQy/xi+ogxVauAlveorY3qjL4dO9
         PXkkf3KnROG0LPE+wAKjMK0WXrbKWuupA3z9DG0//2/TvwszYHQOR0LU/V+dSsC+x3PA
         vzvFOCIwD+adpRVxNqVI/vqACHH5jSmBdmTQG0eSEbp2+nqgBJHIx2mEiLtClOoU9paQ
         kBsA==
X-Gm-Message-State: APuU4Z9fzj7e6qrt+eCY0+5zwrxUgsgnYJ59LwFZRSNKGWxeO1A2YiS2
	sjAgXqUiuJTH1ozqq3RGe4g23zSuJccB2N+j2bGbfkIjCL8VF8fD83aUtMbrbuX0dtz/dRVf
X-Gm-Gg: AZFdTZe8qc2an8UBPxJARMhOY8vE0UBIoUQeSfbWeOsbtHJko1xyTqv6zdj89yNgGj6
	rpm3uIrVmrkAJRgtJWNWV9bHfAavFg2GtXzLeL8cgkE8n2mlfwSL6NZvhGXN+okyMP1Tcuh8FN+
	L190Idp/mNZeQ846gk9tQECfBoJZq55cAA1qLu9Qkf9G71x74rMex5Ol0ENJdYwzrGdcr6dI4Tc
	Wvn3UiNSjCwwExTE+lzSUX+h4jQxojhwrTYjZ+0j/A8Re9B9oSJJthMyc/zy4q7XlL+kq518KkT
	/oC89zFanrN6SDB57ZOQ5TYQLTfnWReZ3uI4H0BSQu2AZlWoJ9HQZ5SEdGjk7/0uQMj9TBYaO2v
	GzB7nHyH339kSzXMsUqb3WzP58/GtikjXCcLk5SAnYbzuahpCMUvvqrhd36600BL1MDnA0ecsN7
	pEvDrlaAyQlbKHaVU80TUWITvspVWP3VnWkUjhrrQZtWzcEhkZ54+Yc4Qc6LgWQ7pUu3ASK6xZc
	QeR45qBnJnmXyB6IdathI9p6YKNA1L3FEg3aLyOUM5wdsjf6ZGxjbD10iKsZl/6nO/ECY1L8VQ3
	nA+vJiGDm7BNOdTyO+wTYDc4m2Px+PZyn+DAGQ==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr663445765e9.27.1796089984732;
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 11/43] perf/core: Handle a boot-time PAGE_SIZE in format attrs and mlock
Date: Tue,  1 Dec 2026 01:51:43 +0000
Message-ID: <20261201015240.1017259-12-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175307_680368_A9BC3FFE 
X-CRM114-Status: GOOD (  15.19  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant.

In the PMU_FORMAT_ATTR() show function, compare sizeof(_format) against
PAGE_SIZE_MIN in BUILD_BUG_ON(). The format string does not depend on
the page size, so checking it fits the smallest page is sufficient.

Define sysctl_perf_event_mlock, whose default is derived from PAGE_SIZE,
with DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR() so that it is initialised at
boot for boot-time page size builds.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 6e83c7d00396aa8d86ae2a50b6f7ce156c01d7cc)
---
 include/linux/perf_event.h | 2 +-
 kernel/events/core.c       | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..e09498c9379e 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -2098,7 +2098,7 @@ _name##_show(struct device *dev,					\
 			       struct device_attribute *attr,		\
 			       char *page)				\
 {									\
-	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE);			\
+	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE_MIN);			\
 	return sprintf(page, _format "\n");				\
 }									\
 
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..41c372980e0c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -496,7 +496,8 @@ static __always_inline bool is_guest_mediated_pmu_loaded(void)
 int sysctl_perf_event_paranoid __read_mostly = 2;
 
 /* Minimum for 512 kiB + 1 user control page. 'free' kiB per user. */
-static int sysctl_perf_event_mlock __read_mostly = 512 + (PAGE_SIZE / 1024);
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR(int, sysctl_perf_event_mlock, __read_mostly,
+					512 + (PAGE_SIZE / 1024));
 
 /*
  * max perf event sample rate

