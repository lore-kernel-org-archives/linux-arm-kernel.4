Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D09D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxbTLhdh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lIrHhHt9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huoLTy0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=; b=kxbTLhdhr9P1mR
	Gs2WzyFSI0iJYZwmLWqu3w1XCzerXgLCkIHH1Z19l+M997c+bm45bKVnenyGQE1s+7YrtrCnxXKKZ
	aYn2ytPemTp82LBdVBGzpUCthqbFjPCbMhiT1klnHCCuZFpbm5+pW+pUrv9Ytt/Kf+kFm98ISV3SU
	iBSVJNAsHSa1wTFE2jzKUks69x2hP4c+xRdncFELUZlVbOhLFlY/DIUm3+00YA78uVLuPyzDxD9mW
	YHVLzH/pU801EKPArsJCFis+NhAsjMLssZmPVxPof0juU0j19p8qNe3Nk5hsD4FQn406i9FyfrMIL
	fCDKt3Xw83lm6KkKKiaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD5i-00000006GJ9-3HpE;
	Tue, 01 Dec 2026 01:55:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4D-00000006ECF-1hVL
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 01:54:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=; b=lIrHhHt9yjmLB5EQlMliWLldvB
	EzW0VvMmpLN0WtufKypQ3MpLJqquf7pduonwPXvI6g0WT7F4oYYw2b9bRKthDQdP+5YqkFmTm7RFi
	V8so7L7xcyk5LqkB2SpkhPgYDTD974QMUTaayIG2gPODg9Q+x13S98jYgtdEYUwgOA1YU7O9AwHnQ
	ZIEmtaPqNTKEjRCrr3uDvHn4FGUR1EOuYPEEWyZ125/41FeV1xdahE8fVEr/tTYfXodH2Bw14A6rc
	6N/oV8Ka9HuFlEGglyu0Xs1m1WlJcR14snYMOHh2plOLHJNPNzXOp2mLeQnlW/95pb1H6Sl3GUY2k
	lGbQUbiA==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD49-0000000AWrV-29lV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:59 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so101948025e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090035; x=1796694835; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=huoLTy0ubRgsAjFv9OsCkI9dJy50seV0dlGKlOMLYdhc253P0wc6Xyo0q75o+Nv27V
         Zh7gfRS6TqsLyFJ1Huu0c9/ePyRqI4ZslEm8m+UvT9/6yYjHTnaw1iBbwd0TYdh6ST8K
         FDUHd7X08SRfAm4mxesZR7Tb52SMVMeAep9F20xZkLdmpfmwvy4PJByfm/PgmGBtHtnv
         BP6ft6C58rxfXtgifA9q5f522OucE9SKKOzXknFr5IUGIOO7r9WvNtoD8zYwIRAliioP
         ieLUi2QdwD1HO2OkOZFaFRKd/YC1lyVwzbySQrPwipTvBAyGmlM4PMzaN/Jx0SGz64BV
         8e8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090035; x=1796694835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53Dv0HVCJXFUtTKG2OvsUqMC2pj6rJz3Jl7aEHZEzO4=;
        b=PLCuc8l1oJ8YMkox5vZBdgCjk5yutNvWMcdqt1oYi3wmyXrQPTWW2Zk+JTa45QDPUx
         p0Xqe3g1OsreO+MDAE1SwfsfzcRQPHUhu27k8X1oX0J885dr5+tW61nx7J2mCtCFHRtW
         wZYlzaO+cBxlbpytYr2xA0sZnUhKyd3v4S6P3H7VgsW+GygPh8vtD0W3um5QWZPH+1sE
         d6kfmnrzvVZtAhKXUABjIhU9IIYGFw600EzscltJtXi0xeajpkDwE7JITH7Pplg2cbmj
         CC6uTniCkx0WLbdN5QYDJ35OgNMA7kSOylWKTCT2Xjwh7C66dp7FYo2wVFZ9nuO32dO4
         HCHw==
X-Gm-Message-State: APuU4Z/PpdUBj4fsOHGinnbMSJVD3KkYskKqvGKPhDSxG44q98irL614
	TTS0/qtDtlL1JX3kviZVA0d+kSi/B1ymxKQbAqa6Dx9V9zESRwfiKdWmtraFhUmf4ILL7TQ2
X-Gm-Gg: AZFdTZe+bukaXQ7zFSmj+FXEDRaubyc0y5HYKH/4APyNYnHEaJkvZbgUog2NbMslVIg
	leV9cY0POT6mGiU4JBT1dbZ1sZb1bxCASx/uFYJfNihX84tNfHhcU0y3MMlOp1rBmXwZU/BvgI9
	FgbEG1IrLrVyV1VRjZHgqkDPb3PllmrOjXeZMeHfwkK7G2qLn9NbdRPiwBBo5zf4/zUpcIUOKHU
	2j5F7Y00/5OWlI45THzWSQhAb/AZTHrzFkCIH0rtmmhi44BoJozo3F6EqxjfX0pu4wKmfB7PyKk
	Q3bKLM+byU7HMdhTtCx2lUmijA865ebP+fR5x9J6XMhcVx4PnLzoaMV7eKCTXMqBIyGwdnu0nw5
	Eke4esqjrfkGmkAqGZEmOqJW8fNXp0cL8j+0OvhgzOnNYENvCnN/YgDRYUm3B35pTWTvnSMmNEW
	8215L/XlRBqRUGJRJShLErK4tMZKwQN+WO4wow22RIcFOocctCRIu5U2OTBOPG0dimkizF82tzH
	xV3bVBtmeJgOPy1c0tSBS7x7y8mOsRweDXg+/Z2PN89tyrW9aQft0DW9ssI6+9EHdpPIAyz4sKe
	VDQmlaeMt4ZNVJA0YB8sYsy7yqzwyY6MB3CewA==
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr709797675e9.15.1796090035518;
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [RFC PATCH v2 42/43] tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page
Date: Tue,  1 Dec 2026 01:52:14 +0000
Message-ID: <20261201015240.1017259-43-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015357_894564_817910AF 
X-CRM114-Status: GOOD (  16.01  )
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

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON() or as an array size or
alignment.

In trace_uprobe.c, MAX_UCB_BUFFER_SIZE is PAGE_SIZE, so the build check
against MAX_PROBE_EVENT_SIZE now uses PAGE_SIZE_MIN directly. In
undefsyms_base.c, size and align the static page[] with PAGE_SIZE_MAX;
the memset() keeps using the run-time PAGE_SIZE.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit f68b4569af533a62d3da83ffb3141256868d1c70)
---
 kernel/trace/trace_uprobe.c   | 2 +-
 kernel/trace/undefsyms_base.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
index fb7991543db7..d7ae99294bd0 100644
--- a/kernel/trace/trace_uprobe.c
+++ b/kernel/trace/trace_uprobe.c
@@ -1019,7 +1019,7 @@ static struct uprobe_cpu_buffer *prepare_uprobe_buffer(struct trace_uprobe *tu,
 	ucb = uprobe_buffer_get();
 	ucb->dsize = tu->tp.size + dsize;
 
-	BUILD_BUG_ON(MAX_UCB_BUFFER_SIZE < MAX_PROBE_EVENT_SIZE);
+	BUILD_BUG_ON(PAGE_SIZE_MIN < MAX_PROBE_EVENT_SIZE);
 	if (WARN_ON_ONCE(ucb->dsize > MAX_UCB_BUFFER_SIZE)) {
 		ucb->dsize = MAX_UCB_BUFFER_SIZE;
 		dsize = MAX_UCB_BUFFER_SIZE - tu->tp.size;
diff --git a/kernel/trace/undefsyms_base.c b/kernel/trace/undefsyms_base.c
index 37310baf706b..01b4f1913d61 100644
--- a/kernel/trace/undefsyms_base.c
+++ b/kernel/trace/undefsyms_base.c
@@ -14,13 +14,14 @@
 
 void undefsyms_base(void *p, int n);
 
-static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+static char page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
 
 void undefsyms_base(void *p, int n)
 {
 	char buffer[256] = { 0 };
 	u32 u = 0;
 
+	/* PAGE_SIZE may be a variable, which the hypervisor provides */
 	memset((char * volatile)page, 8, PAGE_SIZE);
 	memset((char * volatile)buffer, 8, sizeof(buffer));
 	memcpy((void * volatile)p, buffer, sizeof(buffer));

