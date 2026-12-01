Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AE0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eyFqtGx/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krY+VMka
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=; b=eyFqtGx//+qwBE
	HzMK9cb5rWhCqsz7fLhHqOTLa0RCquh+j2bxSSE2fpeXaWwKcsGvl7cKckkYoUesuyo/tkjJTLUG7
	DkCz0mwJJ+5cArYR+EKLAR3/k6eLkG4G1eVR+n08gj5ZS62UluHoFLBO6lp1nYu5BsFdcDwUNcQOp
	VGeGJuMQaSLi3h3eOAtxdSEo+lkifqtm+tE/5IJlF7cozXisg6p888En4XwUmnteXm6xYeh13275D
	mfzaIHAU/5xbDTamzhndzLdoCViohk2BMdCUzUdMr/IyAmAhcxE/QHdlUVobbZrCc54qg6xyHqKrm
	TYwHqxRMo6LlZEK4CTuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4A-00000006E88-0ISd;
	Tue, 01 Dec 2026 01:53:58 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3G-00000006DIk-2Ro8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:04 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so82067855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089979; x=1796694779; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=;
        b=krY+VMkaZlp+hmwzNJ7UQddkprsrH9JZj0udVKOr4maNd9/uZXqksW/I6ZfuUMlTIx
         9Lr8WTAh6r6Tc0LE1vf0RIN8VvE30kaPikCsMt2HHNuwEpW1Ao2e5J40941npQTra3b0
         cl50KLZTvqLQ/O0eJ2FxSeZrxcotybg9fuMbYuSznlrzx8kuZw72C8kgeoVsEQV4psnF
         My24wvbr6gOgTITD3Kh8ZqIVfN7cY6pLOmUK/h4q/5Hx6CRrYHmr377V4GgjG5AOWr1B
         JRova6xwR6gG+NwWWAB3bTkjxPszaYflg+gQddHsaNeMIwmCsls3T/w4o8MCJUCi8j5A
         ZnWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089979; x=1796694779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=;
        b=RbrdzeM1M/MJXu2MyVR81eSl1jboG3EFeIXBagEzEMFfSJbTJ0+rM2lKqf1DhJDV/R
         UQUMnJf5mUpRyVdCj9ikWErPHytRyUF2txuSBYvcZuWdEecWmhxrrUgXNXsFb7UBW7gN
         V1O9KDiN1pPw+kYk34XRsZx3j21wrh6vhjDPmb3lLYPqnjfRgMVhliqF8isYdJEfwy98
         bkbAzrpOm+CExt5WzSTV51+0yDX5nCtRxN3XnaXL0mcrkQcNCqH+P1gmrzIkkB1JRz2x
         IRqj2ZD98pRVeyfnelIpiVe03uh3QoIl/KvvHT5lIXPnzQBUa6UNM8joj8J/igDzrNnP
         uW+w==
X-Gm-Message-State: APuU4Z/QtLnocbM+tioZxLIYUJE2ETyX+OJ4tqKb85UBeDcAgU/FmdUt
	tyVLTnjd5BXqtl9tIY988eBpXDfJ/ntQjOi49qSEHdLRbfYG+H074vTWKzhp9qIl0zMlf3ro
X-Gm-Gg: AZFdTZfSdqFWObAXTF/Q9bSBZVSSrYCGdm6fznwTk6ufzhAhnz0slCiIvEj7AaBa/H/
	fRrLhb+iSYlfXixiatNTKC3xASWNEXJ7tmN/FTj7wqA0rI/CR2U0Dvp3iUJUDMA0xAx/LHehC/N
	ZXKRiXsPRkcun+V3BW+wuH048zYlQ291s7EIWr1xBmIP1qd7df4B3Ygw2aeouv86OyVPOrFyR9R
	4tgIALrSMNWMDXAwljO/66/F4tTdBEMVSNFWTauoZoMxp3UjjHBCBzSMOZFcCPGSe2FDKczTJOf
	pZUEYHVIEK/UgVRpnJ1y4Tw5gvgKVMEKwqiryjjZBMo304Q0UizdlLf4ghl4TOX0sTsUTUgds5i
	QtveSL99okHMfEnLqrdDYpRfEb/ug8pPYwU4F0yJvbofoNJcpWWzB0Tx9ob5XPqZhMy6LKChvVE
	MM33ljaWsnsK+AQ+yPTXdYLrFk0Mg/jpuEZQpveVnDZu9WoOKXMlcTlqOKa+wfG/a/ZzlpOHgiS
	tVMjSZKVest+pRlhx7pfcSILrKxglVCjpT59e79+Yu04Ekj7IYtceXRImajcTuVJHBzZgODbdgs
	F5QJiji904gJSmmeSMoTMRAUV7tuvxGcMvDpswc=
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bb8881ae90mr727629845e9.32.1796089979107;
        Mon, 30 Nov 2026 17:52:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v2 08/43] cgroup: Use DEFINE_GLOBAL_PAGE_SIZE_VAR for the kernfs_ops tables
Date: Tue,  1 Dec 2026 01:51:40 +0000
Message-ID: <20261201015240.1017259-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175302_667814_F31D2EAE 
X-CRM114-Status: GOOD (  12.91  )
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

cgroup_kf_single_ops and cgroup_kf_ops initialise .atomic_write_len with
PAGE_SIZE. With boot-time page size selection that is not a compile-time
constant, so it cannot be used in a static initialiser.

Define both tables with DEFINE_GLOBAL_PAGE_SIZE_VAR() so that, for
boot-time page size builds, they are filled in at boot once the page
size is known.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 565a75cff5df277dedade0680ed7a3810a4d7d44)
---
 kernel/cgroup/cgroup.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e72db99..0421e88179b7 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4495,16 +4495,16 @@ static int cgroup_seqfile_show(struct seq_file *m, void *arg)
 	return 0;
 }
 
-static struct kernfs_ops cgroup_kf_single_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct kernfs_ops, cgroup_kf_single_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.open			= cgroup_file_open,
 	.release		= cgroup_file_release,
 	.write			= cgroup_file_write,
 	.poll			= cgroup_file_poll,
 	.seq_show		= cgroup_seqfile_show,
-};
+});
 
-static struct kernfs_ops cgroup_kf_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct kernfs_ops, cgroup_kf_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.open			= cgroup_file_open,
 	.release		= cgroup_file_release,
@@ -4514,7 +4514,7 @@ static struct kernfs_ops cgroup_kf_ops = {
 	.seq_next		= cgroup_seqfile_next,
 	.seq_stop		= cgroup_seqfile_stop,
 	.seq_show		= cgroup_seqfile_show,
-};
+});
 
 static void cgroup_file_notify_timer(struct timer_list *timer)
 {

